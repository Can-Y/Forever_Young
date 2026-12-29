`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-3.0-only
// SNES_MiSTer ef6aec3 and AX7020 compatibility changes; see NOTICE.md
module sn24_cx_cx4cache_Bcandidate
  (input  clock,
   input  [7:0] data,
   input  [8:0] rdaddress,
   input  [8:0] wraddress,
   input  wren,
   output [7:0] q);
  wire [7:0] n3741; // mem_rd
  assign q = n3741; //(module output)
  /*# port/rtl/cx4_ram_candidate.vhd:13:7 */
  (* ram_style="distributed" *) reg [7:0] m[511:0] ; // memory
  initial begin
    m[511] = 8'b00000000;
    m[510] = 8'b00000000;
    m[509] = 8'b00000000;
    m[508] = 8'b00000000;
    m[507] = 8'b00000000;
    m[506] = 8'b00000000;
    m[505] = 8'b00000000;
    m[504] = 8'b00000000;
    m[503] = 8'b00000000;
    m[502] = 8'b00000000;
    m[501] = 8'b00000000;
    m[500] = 8'b00000000;
    m[499] = 8'b00000000;
    m[498] = 8'b00000000;
    m[497] = 8'b00000000;
    m[496] = 8'b00000000;
    m[495] = 8'b00000000;
    m[494] = 8'b00000000;
    m[493] = 8'b00000000;
    m[492] = 8'b00000000;
    m[491] = 8'b00000000;
    m[490] = 8'b00000000;
    m[489] = 8'b00000000;
    m[488] = 8'b00000000;
    m[487] = 8'b00000000;
    m[486] = 8'b00000000;
    m[485] = 8'b00000000;
    m[484] = 8'b00000000;
    m[483] = 8'b00000000;
    m[482] = 8'b00000000;
    m[481] = 8'b00000000;
    m[480] = 8'b00000000;
    m[479] = 8'b00000000;
    m[478] = 8'b00000000;
    m[477] = 8'b00000000;
    m[476] = 8'b00000000;
    m[475] = 8'b00000000;
    m[474] = 8'b00000000;
    m[473] = 8'b00000000;
    m[472] = 8'b00000000;
    m[471] = 8'b00000000;
    m[470] = 8'b00000000;
    m[469] = 8'b00000000;
    m[468] = 8'b00000000;
    m[467] = 8'b00000000;
    m[466] = 8'b00000000;
    m[465] = 8'b00000000;
    m[464] = 8'b00000000;
    m[463] = 8'b00000000;
    m[462] = 8'b00000000;
    m[461] = 8'b00000000;
    m[460] = 8'b00000000;
    m[459] = 8'b00000000;
    m[458] = 8'b00000000;
    m[457] = 8'b00000000;
    m[456] = 8'b00000000;
    m[455] = 8'b00000000;
    m[454] = 8'b00000000;
    m[453] = 8'b00000000;
    m[452] = 8'b00000000;
    m[451] = 8'b00000000;
    m[450] = 8'b00000000;
    m[449] = 8'b00000000;
    m[448] = 8'b00000000;
    m[447] = 8'b00000000;
    m[446] = 8'b00000000;
    m[445] = 8'b00000000;
    m[444] = 8'b00000000;
    m[443] = 8'b00000000;
    m[442] = 8'b00000000;
    m[441] = 8'b00000000;
    m[440] = 8'b00000000;
    m[439] = 8'b00000000;
    m[438] = 8'b00000000;
    m[437] = 8'b00000000;
    m[436] = 8'b00000000;
    m[435] = 8'b00000000;
    m[434] = 8'b00000000;
    m[433] = 8'b00000000;
    m[432] = 8'b00000000;
    m[431] = 8'b00000000;
    m[430] = 8'b00000000;
    m[429] = 8'b00000000;
    m[428] = 8'b00000000;
    m[427] = 8'b00000000;
    m[426] = 8'b00000000;
    m[425] = 8'b00000000;
    m[424] = 8'b00000000;
    m[423] = 8'b00000000;
    m[422] = 8'b00000000;
    m[421] = 8'b00000000;
    m[420] = 8'b00000000;
    m[419] = 8'b00000000;
    m[418] = 8'b00000000;
    m[417] = 8'b00000000;
    m[416] = 8'b00000000;
    m[415] = 8'b00000000;
    m[414] = 8'b00000000;
    m[413] = 8'b00000000;
    m[412] = 8'b00000000;
    m[411] = 8'b00000000;
    m[410] = 8'b00000000;
    m[409] = 8'b00000000;
    m[408] = 8'b00000000;
    m[407] = 8'b00000000;
    m[406] = 8'b00000000;
    m[405] = 8'b00000000;
    m[404] = 8'b00000000;
    m[403] = 8'b00000000;
    m[402] = 8'b00000000;
    m[401] = 8'b00000000;
    m[400] = 8'b00000000;
    m[399] = 8'b00000000;
    m[398] = 8'b00000000;
    m[397] = 8'b00000000;
    m[396] = 8'b00000000;
    m[395] = 8'b00000000;
    m[394] = 8'b00000000;
    m[393] = 8'b00000000;
    m[392] = 8'b00000000;
    m[391] = 8'b00000000;
    m[390] = 8'b00000000;
    m[389] = 8'b00000000;
    m[388] = 8'b00000000;
    m[387] = 8'b00000000;
    m[386] = 8'b00000000;
    m[385] = 8'b00000000;
    m[384] = 8'b00000000;
    m[383] = 8'b00000000;
    m[382] = 8'b00000000;
    m[381] = 8'b00000000;
    m[380] = 8'b00000000;
    m[379] = 8'b00000000;
    m[378] = 8'b00000000;
    m[377] = 8'b00000000;
    m[376] = 8'b00000000;
    m[375] = 8'b00000000;
    m[374] = 8'b00000000;
    m[373] = 8'b00000000;
    m[372] = 8'b00000000;
    m[371] = 8'b00000000;
    m[370] = 8'b00000000;
    m[369] = 8'b00000000;
    m[368] = 8'b00000000;
    m[367] = 8'b00000000;
    m[366] = 8'b00000000;
    m[365] = 8'b00000000;
    m[364] = 8'b00000000;
    m[363] = 8'b00000000;
    m[362] = 8'b00000000;
    m[361] = 8'b00000000;
    m[360] = 8'b00000000;
    m[359] = 8'b00000000;
    m[358] = 8'b00000000;
    m[357] = 8'b00000000;
    m[356] = 8'b00000000;
    m[355] = 8'b00000000;
    m[354] = 8'b00000000;
    m[353] = 8'b00000000;
    m[352] = 8'b00000000;
    m[351] = 8'b00000000;
    m[350] = 8'b00000000;
    m[349] = 8'b00000000;
    m[348] = 8'b00000000;
    m[347] = 8'b00000000;
    m[346] = 8'b00000000;
    m[345] = 8'b00000000;
    m[344] = 8'b00000000;
    m[343] = 8'b00000000;
    m[342] = 8'b00000000;
    m[341] = 8'b00000000;
    m[340] = 8'b00000000;
    m[339] = 8'b00000000;
    m[338] = 8'b00000000;
    m[337] = 8'b00000000;
    m[336] = 8'b00000000;
    m[335] = 8'b00000000;
    m[334] = 8'b00000000;
    m[333] = 8'b00000000;
    m[332] = 8'b00000000;
    m[331] = 8'b00000000;
    m[330] = 8'b00000000;
    m[329] = 8'b00000000;
    m[328] = 8'b00000000;
    m[327] = 8'b00000000;
    m[326] = 8'b00000000;
    m[325] = 8'b00000000;
    m[324] = 8'b00000000;
    m[323] = 8'b00000000;
    m[322] = 8'b00000000;
    m[321] = 8'b00000000;
    m[320] = 8'b00000000;
    m[319] = 8'b00000000;
    m[318] = 8'b00000000;
    m[317] = 8'b00000000;
    m[316] = 8'b00000000;
    m[315] = 8'b00000000;
    m[314] = 8'b00000000;
    m[313] = 8'b00000000;
    m[312] = 8'b00000000;
    m[311] = 8'b00000000;
    m[310] = 8'b00000000;
    m[309] = 8'b00000000;
    m[308] = 8'b00000000;
    m[307] = 8'b00000000;
    m[306] = 8'b00000000;
    m[305] = 8'b00000000;
    m[304] = 8'b00000000;
    m[303] = 8'b00000000;
    m[302] = 8'b00000000;
    m[301] = 8'b00000000;
    m[300] = 8'b00000000;
    m[299] = 8'b00000000;
    m[298] = 8'b00000000;
    m[297] = 8'b00000000;
    m[296] = 8'b00000000;
    m[295] = 8'b00000000;
    m[294] = 8'b00000000;
    m[293] = 8'b00000000;
    m[292] = 8'b00000000;
    m[291] = 8'b00000000;
    m[290] = 8'b00000000;
    m[289] = 8'b00000000;
    m[288] = 8'b00000000;
    m[287] = 8'b00000000;
    m[286] = 8'b00000000;
    m[285] = 8'b00000000;
    m[284] = 8'b00000000;
    m[283] = 8'b00000000;
    m[282] = 8'b00000000;
    m[281] = 8'b00000000;
    m[280] = 8'b00000000;
    m[279] = 8'b00000000;
    m[278] = 8'b00000000;
    m[277] = 8'b00000000;
    m[276] = 8'b00000000;
    m[275] = 8'b00000000;
    m[274] = 8'b00000000;
    m[273] = 8'b00000000;
    m[272] = 8'b00000000;
    m[271] = 8'b00000000;
    m[270] = 8'b00000000;
    m[269] = 8'b00000000;
    m[268] = 8'b00000000;
    m[267] = 8'b00000000;
    m[266] = 8'b00000000;
    m[265] = 8'b00000000;
    m[264] = 8'b00000000;
    m[263] = 8'b00000000;
    m[262] = 8'b00000000;
    m[261] = 8'b00000000;
    m[260] = 8'b00000000;
    m[259] = 8'b00000000;
    m[258] = 8'b00000000;
    m[257] = 8'b00000000;
    m[256] = 8'b00000000;
    m[255] = 8'b00000000;
    m[254] = 8'b00000000;
    m[253] = 8'b00000000;
    m[252] = 8'b00000000;
    m[251] = 8'b00000000;
    m[250] = 8'b00000000;
    m[249] = 8'b00000000;
    m[248] = 8'b00000000;
    m[247] = 8'b00000000;
    m[246] = 8'b00000000;
    m[245] = 8'b00000000;
    m[244] = 8'b00000000;
    m[243] = 8'b00000000;
    m[242] = 8'b00000000;
    m[241] = 8'b00000000;
    m[240] = 8'b00000000;
    m[239] = 8'b00000000;
    m[238] = 8'b00000000;
    m[237] = 8'b00000000;
    m[236] = 8'b00000000;
    m[235] = 8'b00000000;
    m[234] = 8'b00000000;
    m[233] = 8'b00000000;
    m[232] = 8'b00000000;
    m[231] = 8'b00000000;
    m[230] = 8'b00000000;
    m[229] = 8'b00000000;
    m[228] = 8'b00000000;
    m[227] = 8'b00000000;
    m[226] = 8'b00000000;
    m[225] = 8'b00000000;
    m[224] = 8'b00000000;
    m[223] = 8'b00000000;
    m[222] = 8'b00000000;
    m[221] = 8'b00000000;
    m[220] = 8'b00000000;
    m[219] = 8'b00000000;
    m[218] = 8'b00000000;
    m[217] = 8'b00000000;
    m[216] = 8'b00000000;
    m[215] = 8'b00000000;
    m[214] = 8'b00000000;
    m[213] = 8'b00000000;
    m[212] = 8'b00000000;
    m[211] = 8'b00000000;
    m[210] = 8'b00000000;
    m[209] = 8'b00000000;
    m[208] = 8'b00000000;
    m[207] = 8'b00000000;
    m[206] = 8'b00000000;
    m[205] = 8'b00000000;
    m[204] = 8'b00000000;
    m[203] = 8'b00000000;
    m[202] = 8'b00000000;
    m[201] = 8'b00000000;
    m[200] = 8'b00000000;
    m[199] = 8'b00000000;
    m[198] = 8'b00000000;
    m[197] = 8'b00000000;
    m[196] = 8'b00000000;
    m[195] = 8'b00000000;
    m[194] = 8'b00000000;
    m[193] = 8'b00000000;
    m[192] = 8'b00000000;
    m[191] = 8'b00000000;
    m[190] = 8'b00000000;
    m[189] = 8'b00000000;
    m[188] = 8'b00000000;
    m[187] = 8'b00000000;
    m[186] = 8'b00000000;
    m[185] = 8'b00000000;
    m[184] = 8'b00000000;
    m[183] = 8'b00000000;
    m[182] = 8'b00000000;
    m[181] = 8'b00000000;
    m[180] = 8'b00000000;
    m[179] = 8'b00000000;
    m[178] = 8'b00000000;
    m[177] = 8'b00000000;
    m[176] = 8'b00000000;
    m[175] = 8'b00000000;
    m[174] = 8'b00000000;
    m[173] = 8'b00000000;
    m[172] = 8'b00000000;
    m[171] = 8'b00000000;
    m[170] = 8'b00000000;
    m[169] = 8'b00000000;
    m[168] = 8'b00000000;
    m[167] = 8'b00000000;
    m[166] = 8'b00000000;
    m[165] = 8'b00000000;
    m[164] = 8'b00000000;
    m[163] = 8'b00000000;
    m[162] = 8'b00000000;
    m[161] = 8'b00000000;
    m[160] = 8'b00000000;
    m[159] = 8'b00000000;
    m[158] = 8'b00000000;
    m[157] = 8'b00000000;
    m[156] = 8'b00000000;
    m[155] = 8'b00000000;
    m[154] = 8'b00000000;
    m[153] = 8'b00000000;
    m[152] = 8'b00000000;
    m[151] = 8'b00000000;
    m[150] = 8'b00000000;
    m[149] = 8'b00000000;
    m[148] = 8'b00000000;
    m[147] = 8'b00000000;
    m[146] = 8'b00000000;
    m[145] = 8'b00000000;
    m[144] = 8'b00000000;
    m[143] = 8'b00000000;
    m[142] = 8'b00000000;
    m[141] = 8'b00000000;
    m[140] = 8'b00000000;
    m[139] = 8'b00000000;
    m[138] = 8'b00000000;
    m[137] = 8'b00000000;
    m[136] = 8'b00000000;
    m[135] = 8'b00000000;
    m[134] = 8'b00000000;
    m[133] = 8'b00000000;
    m[132] = 8'b00000000;
    m[131] = 8'b00000000;
    m[130] = 8'b00000000;
    m[129] = 8'b00000000;
    m[128] = 8'b00000000;
    m[127] = 8'b00000000;
    m[126] = 8'b00000000;
    m[125] = 8'b00000000;
    m[124] = 8'b00000000;
    m[123] = 8'b00000000;
    m[122] = 8'b00000000;
    m[121] = 8'b00000000;
    m[120] = 8'b00000000;
    m[119] = 8'b00000000;
    m[118] = 8'b00000000;
    m[117] = 8'b00000000;
    m[116] = 8'b00000000;
    m[115] = 8'b00000000;
    m[114] = 8'b00000000;
    m[113] = 8'b00000000;
    m[112] = 8'b00000000;
    m[111] = 8'b00000000;
    m[110] = 8'b00000000;
    m[109] = 8'b00000000;
    m[108] = 8'b00000000;
    m[107] = 8'b00000000;
    m[106] = 8'b00000000;
    m[105] = 8'b00000000;
    m[104] = 8'b00000000;
    m[103] = 8'b00000000;
    m[102] = 8'b00000000;
    m[101] = 8'b00000000;
    m[100] = 8'b00000000;
    m[99] = 8'b00000000;
    m[98] = 8'b00000000;
    m[97] = 8'b00000000;
    m[96] = 8'b00000000;
    m[95] = 8'b00000000;
    m[94] = 8'b00000000;
    m[93] = 8'b00000000;
    m[92] = 8'b00000000;
    m[91] = 8'b00000000;
    m[90] = 8'b00000000;
    m[89] = 8'b00000000;
    m[88] = 8'b00000000;
    m[87] = 8'b00000000;
    m[86] = 8'b00000000;
    m[85] = 8'b00000000;
    m[84] = 8'b00000000;
    m[83] = 8'b00000000;
    m[82] = 8'b00000000;
    m[81] = 8'b00000000;
    m[80] = 8'b00000000;
    m[79] = 8'b00000000;
    m[78] = 8'b00000000;
    m[77] = 8'b00000000;
    m[76] = 8'b00000000;
    m[75] = 8'b00000000;
    m[74] = 8'b00000000;
    m[73] = 8'b00000000;
    m[72] = 8'b00000000;
    m[71] = 8'b00000000;
    m[70] = 8'b00000000;
    m[69] = 8'b00000000;
    m[68] = 8'b00000000;
    m[67] = 8'b00000000;
    m[66] = 8'b00000000;
    m[65] = 8'b00000000;
    m[64] = 8'b00000000;
    m[63] = 8'b00000000;
    m[62] = 8'b00000000;
    m[61] = 8'b00000000;
    m[60] = 8'b00000000;
    m[59] = 8'b00000000;
    m[58] = 8'b00000000;
    m[57] = 8'b00000000;
    m[56] = 8'b00000000;
    m[55] = 8'b00000000;
    m[54] = 8'b00000000;
    m[53] = 8'b00000000;
    m[52] = 8'b00000000;
    m[51] = 8'b00000000;
    m[50] = 8'b00000000;
    m[49] = 8'b00000000;
    m[48] = 8'b00000000;
    m[47] = 8'b00000000;
    m[46] = 8'b00000000;
    m[45] = 8'b00000000;
    m[44] = 8'b00000000;
    m[43] = 8'b00000000;
    m[42] = 8'b00000000;
    m[41] = 8'b00000000;
    m[40] = 8'b00000000;
    m[39] = 8'b00000000;
    m[38] = 8'b00000000;
    m[37] = 8'b00000000;
    m[36] = 8'b00000000;
    m[35] = 8'b00000000;
    m[34] = 8'b00000000;
    m[33] = 8'b00000000;
    m[32] = 8'b00000000;
    m[31] = 8'b00000000;
    m[30] = 8'b00000000;
    m[29] = 8'b00000000;
    m[28] = 8'b00000000;
    m[27] = 8'b00000000;
    m[26] = 8'b00000000;
    m[25] = 8'b00000000;
    m[24] = 8'b00000000;
    m[23] = 8'b00000000;
    m[22] = 8'b00000000;
    m[21] = 8'b00000000;
    m[20] = 8'b00000000;
    m[19] = 8'b00000000;
    m[18] = 8'b00000000;
    m[17] = 8'b00000000;
    m[16] = 8'b00000000;
    m[15] = 8'b00000000;
    m[14] = 8'b00000000;
    m[13] = 8'b00000000;
    m[12] = 8'b00000000;
    m[11] = 8'b00000000;
    m[10] = 8'b00000000;
    m[9] = 8'b00000000;
    m[8] = 8'b00000000;
    m[7] = 8'b00000000;
    m[6] = 8'b00000000;
    m[5] = 8'b00000000;
    m[4] = 8'b00000000;
    m[3] = 8'b00000000;
    m[2] = 8'b00000000;
    m[1] = 8'b00000000;
    m[0] = 8'b00000000;
    end
  assign n3741 = m[rdaddress];
  always @(posedge clock)
    if (wren)
      m[wraddress] <= data;
  /*# port/rtl/cx4_ram_candidate.vhd:13:7 */
  /*# port/rtl/cx4_ram_candidate.vhd:12:69 */
endmodule

module sn24_cx_dpram_difclk_Bcandidate_12_8_12_8
  (input  clock0,
   input  clock1,
   input  [11:0] address_a,
   input  [7:0] data_a,
   input  enable_a,
   input  wren_a,
   output [7:0] q_a,
   input  cs_a,
   input  [11:0] address_b,
   input  [7:0] data_b,
   input  enable_b,
   input  wren_b,
   output [7:0] q_b,
   input  cs_b);
  wire [7:0] qa;
  wire [7:0] qb;
  wire wea;
  wire web;
  wire n3703;
  wire n3704;
  wire [7:0] n3705;
  wire [7:0] n3707;
  wire \ram.sbiterra ;
  wire \ram.dbiterra ;
  wire \ram.sbiterrb ;
  wire \ram.dbiterrb ;
  localparam n3709 = 1'b0;
  localparam n3710 = 1'b0;
  localparam n3711 = 1'b1;
  localparam n3712 = 1'b0;
  localparam n3713 = 1'b0;
  localparam n3715 = 1'b0;
  localparam n3716 = 1'b1;
  localparam n3717 = 1'b0;
  localparam n3718 = 1'b0;
  assign q_a = n3705; //(module output)
  assign q_b = n3707; //(module output)
  /*# port/rtl/cx4_ram_candidate.vhd:27:9 */
  assign wea = n3703; // (signal)
  /*# port/rtl/cx4_ram_candidate.vhd:27:13 */
  assign web = n3704; // (signal)
  /*# port/rtl/cx4_ram_candidate.vhd:30:17 */
  assign n3703 = wren_a & cs_a;
  /*# port/rtl/cx4_ram_candidate.vhd:30:41 */
  assign n3704 = wren_b & cs_b;
  /*# port/rtl/cx4_ram_candidate.vhd:31:10 */
  assign n3705 = cs_a ? qa : 8'b11111111;
  /*# port/rtl/cx4_ram_candidate.vhd:31:51 */
  assign n3707 = cs_b ? qb : 8'b11111111;
  /*# port/rtl/cx4_ram_candidate.vhd:32:2 */
  sn24_tdp #(12,8,12,8) ram (
    .clka(clock0),
    .ena(enable_a),
    .wea(wea),
    .addra(address_a),
    .dina(data_a),
    .douta(qa),
    .clkb(clock1),
    .enb(enable_b),
    .web(web),
    .addrb(address_b),
    .dinb(data_b),
    .doutb(qb));
endmodule

module sn24_cx_cx4_Brtl
  (output rom_mode_status,
   input  clk,
   input  ce,
   input  rst_n,
   input  enable,
   input  [23:0] addr,
   input  [7:0] di,
   output [7:0] \do ,
   input  rd_n,
   input  wr_n,
   input  sysclkf_ce,
   input  sysclkr_ce,
   output irq_n,
   output [23:0] bus_a,
   input  [7:0] bus_di,
   output [7:0] bus_do,
   output bus_oe_n,
   output bus_we_n,
   output rom_ce1_n,
   output rom_ce2_n,
   output sram_ce_n,
   output bus_rd_n,
   input  mapper,
   input  ss_busy,
   input  ss_wr,
   output [7:0] ss_do,
   input  [9:0] ss_cache_a,
   input  ss_cache_sel,
   input  ss_cache_wr,
   input  [7:0] ss_cache_di,
   output [7:0] ss_cache_do,
   output ss_idle);
  wire [23:0] a;
  wire [3:0] flags;
  wire [7:0] pc;
  wire bank;
  wire [71:0] stack_ram;
  wire [2:0] sp;
  wire [383:0] gpr;
  wire [23:0] macl;
  wire [23:0] mach;
  wire [23:0] mar;
  wire [7:0] mbr;
  wire [23:0] romb;
  wire [23:0] ramb;
  wire [11:0] dpr;
  wire [14:0] p;
  wire [23:0] dma_src;
  wire [23:0] dma_dst;
  wire [15:0] dma_len;
  wire [23:0] rom_base;
  wire [14:0] rom_page;
  wire [255:0] vec_mem;
  wire page_sel;
  wire [1:0] page_lock;
  wire [2:0] ws1;
  wire [2:0] ws2;
  wire rom_mode;
  wire suspend;
  wire irq_en;
  wire [15:0] ir;
  wire [4:0] inst;
  wire [23:0] rdb;
  wire [23:0] alur;
  wire aluc;
  wire [23:0] sh_a;
  wire [23:0] mula;
  wire [23:0] mulb;
  wire cond;
  wire en;
  wire cpu_run;
  wire cache_run;
  wire dma_run;
  wire cpu_en;
  wire mmio_wr;
  wire ramio_wr;
  wire mmio_sel;
  wire ramio_sel;
  wire rom_sel;
  wire sram_sel;
  wire ram_sel;
  wire busy;
  wire irq;
  wire irq_flag;
  wire [2:0] cache_wait_cnt;
  wire [2:0] dma_wait_cnt;
  wire [8:0] cache_addr;
  wire cache_bank;
  wire [31:0] cache_page;
  wire [23:0] cache_bus_addr;
  wire [23:0] snes_addr;
  wire [23:0] dma_dst_addr;
  wire [23:0] dma_src_addr;
  wire [7:0] dma_dat;
  wire dma_state;
  wire [15:0] dma_cnt;
  wire rom_access;
  wire sram_access;
  wire sram_wr;
  wire [2:0] bus_access_cnt;
  wire [23:0] ext_bus_addr;
  wire [23:0] int_addr;
  wire [1:0] extra_cycles;
  wire [9:0] cache_addr_wr;
  wire [8:0] cache_addr_rd;
  wire [7:0] cache_di;
  wire [7:0] cache_q_l;
  wire [7:0] cache_q_h;
  wire cache_we;
  wire [8:0] cache_rdaddr;
  wire [8:0] cache_wraddr;
  wire [7:0] cache_wdata;
  wire cachel_we;
  wire cacheh_we;
  wire [11:0] data_ram_addr_a;
  wire [11:0] data_ram_addr_b;
  wire [7:0] data_ram_di_a;
  wire [7:0] data_ram_di_b;
  wire [7:0] data_ram_q_a;
  wire [7:0] data_ram_q_b;
  wire data_ram_we_a;
  wire data_ram_we_b;
  wire [9:0] data_rom_addr;
  wire [23:0] data_rom_q;
  wire [1:0] bus_rd_cnt;
  wire n101;
  wire n102;
  wire n103;
  wire n104;
  wire n105;
  wire n106;
  wire n107;
  wire n108;
  wire n109;
  wire n110;
  wire n113;
  wire n114;
  wire n115;
  wire n116;
  wire [2:0] n117;
  wire n119;
  wire n120;
  wire n121;
  wire n122;
  wire n123;
  wire [1:0] n124;
  wire n126;
  wire n127;
  wire [2:0] n128;
  wire n130;
  wire n131;
  wire n132;
  wire n133;
  wire n134;
  wire n137;
  wire n140;
  wire n142;
  wire n145;
  wire n148;
  wire n149;
  wire n150;
  wire n151;
  wire n152;
  wire n153;
  wire n156;
  wire [3:0] n158;
  wire n160;
  wire n161;
  wire [3:0] n162;
  wire n164;
  wire [3:0] n165;
  wire n167;
  wire n169;
  wire n171;
  wire n173;
  wire n175;
  wire n177;
  wire n179;
  wire n181;
  wire n182;
  wire n184;
  wire n186;
  wire n188;
  wire n190;
  wire [1:0] n191;
  wire n193;
  wire n195;
  wire [6:0] n196;
  wire n198;
  wire n200;
  wire [15:0] n201;
  wire [7:0] n202;
  reg [7:0] n203;
  wire [7:0] n204;
  reg [7:0] n205;
  wire [7:0] n206;
  reg [7:0] n207;
  wire [7:0] n208;
  reg [7:0] n209;
  wire [7:0] n210;
  reg [7:0] n211;
  wire [7:0] n212;
  reg [7:0] n213;
  wire [7:0] n214;
  reg [7:0] n215;
  wire [7:0] n216;
  reg [7:0] n217;
  wire [7:0] n218;
  reg [7:0] n219;
  wire [7:0] n220;
  reg [7:0] n221;
  wire [7:0] n222;
  reg [7:0] n223;
  wire [7:0] n224;
  reg [7:0] n225;
  wire [6:0] n226;
  reg [6:0] n227;
  reg n228;
  reg [1:0] n229;
  wire [3:0] n230;
  wire n232;
  wire [3:0] n233;
  wire [2:0] n234;
  wire [2:0] n235;
  wire n237;
  wire n238;
  wire n239;
  wire n241;
  wire n242;
  wire n244;
  wire n246;
  wire n248;
  wire [4:0] n249;
  reg [2:0] n250;
  reg [2:0] n251;
  reg n252;
  reg n255;
  reg n256;
  wire [2:0] n257;
  wire n259;
  wire [4:0] n260;
  wire [4:0] n263;
  wire [255:0] n266;
  wire [255:0] n267;
  wire [2:0] n268;
  wire [2:0] n269;
  wire n270;
  wire n271;
  wire n272;
  wire [23:0] n273;
  wire [23:0] n275;
  wire [23:0] n276;
  wire [15:0] n277;
  wire [23:0] n279;
  wire [14:0] n281;
  wire [255:0] n283;
  wire n284;
  wire [1:0] n285;
  wire [2:0] n286;
  wire [2:0] n287;
  wire n288;
  wire n289;
  wire n290;
  wire n291;
  wire n292;
  wire n293;
  wire n294;
  wire n295;
  wire n297;
  wire n298;
  wire n303;
  wire n304;
  wire n305;
  wire n306;
  wire n307;
  wire n308;
  wire n309;
  wire n310;
  wire n311;
  wire n312;
  wire n313;
  wire n314;
  wire n315;
  wire n316;
  wire [7:0] n317;
  wire n318;
  wire n319;
  wire n321;
  wire [1:0] n322;
  wire n324;
  wire n326;
  wire [2:0] n327;
  wire [7:0] n328;
  reg [7:0] n329;
  reg n330;
  reg [1:0] n331;
  reg n332;
  wire [7:0] n333;
  wire [7:0] n334;
  wire [15:0] n335;
  wire n336;
  wire [1:0] n337;
  wire n338;
  wire [23:0] n340;
  wire n380;
  wire n381;
  wire n382;
  wire [3:0] n385;
  wire n387;
  wire [3:0] n388;
  wire n390;
  wire [3:0] n391;
  wire [7:0] n392;
  wire n394;
  wire [7:0] n395;
  wire n397;
  wire [7:0] n398;
  wire n400;
  wire [7:0] n401;
  wire n403;
  wire [7:0] n404;
  wire n406;
  wire [7:0] n407;
  wire n409;
  wire [7:0] n410;
  wire n412;
  wire [7:0] n413;
  wire n415;
  wire [7:0] n417;
  wire n419;
  wire [7:0] n420;
  wire n422;
  wire [7:0] n423;
  wire n425;
  wire [7:0] n426;
  wire n428;
  wire [7:0] n430;
  wire n432;
  wire [7:0] n433;
  wire n435;
  wire [6:0] n436;
  wire [7:0] n438;
  wire n440;
  wire n442;
  wire [15:0] n443;
  reg [7:0] n445;
  wire [3:0] n446;
  wire n448;
  wire [3:0] n449;
  wire [3:0] n451;
  wire [4:0] n453;
  wire [7:0] n454;
  wire n456;
  wire n457;
  wire [7:0] n459;
  wire n461;
  wire [7:0] n463;
  wire n465;
  wire n466;
  wire [1:0] n467;
  wire [5:0] n469;
  wire [6:0] n470;
  wire [7:0] n471;
  wire n473;
  wire [3:0] n474;
  reg [7:0] n476;
  wire [2:0] n477;
  wire n479;
  wire [4:0] n480;
  wire [4:0] n483;
  wire [3:0] n486;
  wire n488;
  wire [3:0] n489;
  wire n491;
  wire n492;
  wire [7:0] n493;
  wire [7:0] n494;
  wire n496;
  wire [7:0] n497;
  wire n499;
  wire [7:0] n500;
  wire n502;
  wire [7:0] n503;
  wire n505;
  wire [7:0] n506;
  wire n508;
  wire [7:0] n509;
  wire n511;
  wire [7:0] n512;
  wire n514;
  wire [7:0] n515;
  wire n517;
  wire [7:0] n518;
  wire n520;
  wire [7:0] n521;
  wire n523;
  wire [7:0] n524;
  wire n526;
  wire [7:0] n527;
  wire n529;
  wire [7:0] n530;
  wire n532;
  wire [7:0] n533;
  wire n535;
  wire [7:0] n536;
  wire n538;
  wire [7:0] n539;
  wire n541;
  wire [7:0] n542;
  wire n544;
  wire [7:0] n545;
  wire n547;
  wire [7:0] n548;
  wire n550;
  wire [7:0] n551;
  wire n553;
  wire [7:0] n554;
  wire n556;
  wire [7:0] n557;
  wire n559;
  wire [7:0] n560;
  wire n562;
  wire [7:0] n563;
  wire n565;
  wire [7:0] n566;
  wire n568;
  wire [7:0] n569;
  wire n571;
  wire [7:0] n572;
  wire n574;
  wire [7:0] n575;
  wire n577;
  wire [7:0] n578;
  wire n580;
  wire [7:0] n581;
  wire n583;
  wire [7:0] n584;
  wire n586;
  wire [7:0] n587;
  wire n589;
  wire [7:0] n590;
  wire n592;
  wire [7:0] n593;
  wire n595;
  wire [7:0] n596;
  wire n598;
  wire [7:0] n599;
  wire n601;
  wire [7:0] n602;
  wire n604;
  wire [7:0] n605;
  wire n607;
  wire [7:0] n608;
  wire n610;
  wire [7:0] n611;
  wire n613;
  wire [7:0] n614;
  wire n616;
  wire [7:0] n617;
  wire n619;
  wire [7:0] n620;
  wire n622;
  wire [7:0] n623;
  wire n625;
  wire [7:0] n626;
  wire n628;
  wire [7:0] n629;
  wire n631;
  wire [7:0] n632;
  wire n634;
  wire [7:0] n635;
  wire n637;
  wire [47:0] n638;
  reg [7:0] n640;
  wire [7:0] n642;
  wire [7:0] n643;
  wire [7:0] n644;
  wire [7:0] n645;
  wire [7:0] n647;
  wire [7:0] n648;
  wire n650;
  wire [10:0] n651;
  wire n653;
  wire n654;
  wire n655;
  wire [4:0] n656;
  wire [4:0] n659;
  wire [7:0] n662;
  wire [7:0] n663;
  wire [7:0] n664;
  wire n675;
  wire [23:0] n676;
  wire n677;
  wire [23:0] n678;
  wire [23:0] n679;
  wire [23:0] n680;
  wire n684;
  wire n685;
  wire [4:0] n686;
  wire n688;
  wire n689;
  wire n690;
  wire n691;
  wire n692;
  wire n693;
  wire [3:0] n694;
  wire n696;
  wire n697;
  wire n700;
  wire n703;
  wire n705;
  wire n708;
  wire n710;
  wire n712;
  wire [1:0] n713;
  wire n715;
  wire [3:0] n716;
  wire n718;
  wire [2:0] n719;
  wire n721;
  wire n722;
  wire [2:0] n723;
  wire n725;
  wire [3:0] n726;
  wire n728;
  wire n729;
  wire n732;
  wire n735;
  wire n737;
  wire n740;
  wire n742;
  wire n744;
  wire n745;
  wire n747;
  wire n749;
  wire n754;
  wire n755;
  wire n756;
  wire n757;
  wire n758;
  wire n759;
  wire n760;
  wire n761;
  wire n762;
  wire n763;
  wire n764;
  wire n765;
  wire n766;
  wire n767;
  wire n768;
  wire n769;
  wire n770;
  wire n771;
  wire n773;
  wire n775;
  wire n776;
  wire n777;
  wire n779;
  wire n781;
  wire n783;
  wire n785;
  wire n787;
  wire n789;
  wire n792;
  wire n793;
  wire n794;
  wire n796;
  wire n798;
  wire n800;
  wire n802;
  wire n804;
  wire n806;
  wire n808;
  wire n810;
  wire n814;
  wire [1:0] n817;
  wire n819;
  wire n822;
  wire [1:0] n824;
  wire n825;
  wire n828;
  wire [1:0] n830;
  wire n831;
  wire [1:0] n833;
  wire n843;
  wire n845;
  wire n846;
  wire [11:0] n847;
  wire n849;
  wire n850;
  wire n851;
  wire n853;
  wire n859;
  wire n862;
  wire n866;
  wire [23:0] n870;
  wire [23:0] n871;
  wire [11:0] n872;
  wire n874;
  wire n875;
  wire n876;
  wire n877;
  wire [14:0] n878;
  wire [14:0] n879;
  wire n880;
  wire n881;
  wire [14:0] n882;
  wire [14:0] n883;
  wire [11:0] n884;
  wire n886;
  wire n887;
  wire n888;
  wire [14:0] n889;
  wire n890;
  wire n891;
  wire n892;
  wire [14:0] n893;
  wire n894;
  wire n895;
  wire n897;
  wire n899;
  wire n900;
  wire n901;
  wire [31:0] n902;
  wire [31:0] n903;
  wire n905;
  wire [8:0] n907;
  wire n908;
  wire [31:0] n909;
  wire [23:0] n910;
  wire n912;
  wire n914;
  wire n915;
  wire n916;
  wire n917;
  wire n918;
  wire n920;
  wire n926;
  wire n929;
  wire n933;
  wire n936;
  wire n937;
  wire n939;
  wire n945;
  wire n948;
  wire n952;
  wire [23:0] n956;
  wire [23:0] n957;
  wire n959;
  wire [8:0] n961;
  wire n962;
  wire [31:0] n963;
  wire [23:0] n964;
  wire n965;
  wire n966;
  wire n967;
  wire n968;
  wire n969;
  wire n970;
  wire n971;
  wire n972;
  wire n973;
  wire n974;
  wire n975;
  wire [8:0] n976;
  wire n977;
  wire [31:0] n978;
  wire [23:0] n979;
  wire n980;
  wire n981;
  wire [2:0] n983;
  wire n984;
  wire n985;
  wire n986;
  wire n987;
  wire n988;
  wire [8:0] n990;
  wire n992;
  wire n994;
  wire [23:0] n996;
  wire n997;
  wire [2:0] n999;
  wire [8:0] n1000;
  wire [23:0] n1001;
  wire n1002;
  wire [2:0] n1003;
  wire n1004;
  wire n1005;
  wire n1006;
  wire [2:0] n1007;
  wire [8:0] n1008;
  wire n1009;
  wire [31:0] n1010;
  wire [23:0] n1011;
  wire n1012;
  wire n1015;
  wire n1016;
  wire [7:0] n1018;
  wire n1019;
  wire n1021;
  wire n1022;
  wire n1024;
  wire n1026;
  wire n1028;
  wire n1030;
  wire n1032;
  wire [5:0] n1033;
  reg n1034;
  reg n1035;
  wire [7:0] n1036;
  reg [7:0] n1037;
  wire [7:0] n1038;
  reg [7:0] n1039;
  wire [7:0] n1040;
  reg [7:0] n1041;
  wire [7:0] n1042;
  reg [7:0] n1043;
  wire n1044;
  wire n1045;
  wire [31:0] n1046;
  wire [31:0] n1047;
  wire n1068;
  wire n1070;
  wire [11:0] n1071;
  wire n1073;
  wire n1074;
  wire [15:0] n1076;
  wire n1078;
  wire [23:0] n1079;
  wire [23:0] n1080;
  wire n1082;
  wire [15:0] n1083;
  wire n1084;
  wire n1085;
  wire n1086;
  wire n1087;
  wire [23:0] n1089;
  wire n1090;
  wire [2:0] n1092;
  wire [2:0] n1094;
  wire [23:0] n1095;
  wire [7:0] n1096;
  wire n1097;
  wire n1098;
  wire n1099;
  wire n1101;
  wire n1102;
  wire n1103;
  wire [23:0] n1105;
  wire [15:0] n1107;
  wire n1109;
  wire n1111;
  wire n1112;
  wire [2:0] n1114;
  wire n1115;
  wire [2:0] n1117;
  wire [23:0] n1118;
  wire n1119;
  wire [15:0] n1120;
  wire n1121;
  wire [2:0] n1122;
  wire [23:0] n1123;
  wire n1124;
  wire n1125;
  wire n1126;
  wire [15:0] n1127;
  wire n1128;
  wire [2:0] n1129;
  wire [23:0] n1130;
  wire n1131;
  wire n1132;
  wire n1133;
  wire [15:0] n1134;
  wire n1135;
  wire [2:0] n1136;
  wire [23:0] n1137;
  wire [23:0] n1138;
  wire [7:0] n1139;
  wire n1140;
  wire [15:0] n1141;
  wire n1142;
  wire [7:0] n1149;
  wire n1150;
  wire n1152;
  reg n1153;
  wire n1154;
  wire [7:0] n1177;
  wire n1178;
  wire n1179;
  wire n1180;
  wire n1181;
  wire [7:0] n1182;
  wire [15:0] n1183;
  wire [5:0] n1186;
  wire n1188;
  wire [1:0] n1189;
  wire n1191;
  wire [2:0] n1192;
  wire n1194;
  wire n1195;
  wire [2:0] n1196;
  wire n1198;
  wire n1199;
  wire n1200;
  wire n1201;
  wire [4:0] n1204;
  wire [5:0] n1205;
  wire n1207;
  wire [5:0] n1208;
  wire n1210;
  wire [5:0] n1211;
  wire n1213;
  wire [5:0] n1214;
  wire n1216;
  wire [4:0] n1217;
  wire n1219;
  wire [4:0] n1220;
  wire n1222;
  wire n1223;
  wire [4:0] n1224;
  wire n1226;
  wire [4:0] n1227;
  wire n1229;
  wire [6:0] n1230;
  wire n1232;
  wire [4:0] n1233;
  wire n1235;
  wire [5:0] n1236;
  wire n1238;
  wire [2:0] n1239;
  wire n1241;
  wire [2:0] n1242;
  wire n1244;
  wire n1245;
  wire [2:0] n1246;
  wire n1248;
  wire n1249;
  wire [4:0] n1250;
  wire n1252;
  wire [2:0] n1253;
  wire n1255;
  wire [2:0] n1256;
  wire n1258;
  wire [6:0] n1259;
  wire n1261;
  wire [4:0] n1262;
  wire n1264;
  wire [1:0] n1265;
  wire n1267;
  wire n1268;
  wire [5:0] n1269;
  wire n1271;
  wire [5:0] n1272;
  wire n1274;
  wire [5:0] n1275;
  wire n1277;
  wire [4:0] n1280;
  wire [4:0] n1282;
  wire [4:0] n1284;
  wire [4:0] n1286;
  wire [4:0] n1288;
  wire [4:0] n1290;
  wire [4:0] n1292;
  wire [4:0] n1294;
  wire [4:0] n1296;
  wire [4:0] n1298;
  wire [4:0] n1300;
  wire [4:0] n1302;
  wire [4:0] n1304;
  wire [4:0] n1306;
  wire [4:0] n1308;
  wire [4:0] n1310;
  wire [4:0] n1312;
  wire [4:0] n1314;
  wire [4:0] n1316;
  wire [4:0] n1317;
  wire [4:0] n1319;
  wire [7:0] n1322;
  wire n1324;
  wire [23:0] n1325;
  wire [7:0] n1326;
  wire n1328;
  wire [23:0] n1329;
  wire [7:0] n1330;
  wire n1332;
  wire [23:0] n1333;
  wire [23:0] n1335;
  wire [7:0] n1336;
  wire n1338;
  wire [23:0] n1339;
  wire [7:0] n1340;
  wire n1342;
  wire [23:0] n1343;
  wire [7:0] n1344;
  wire n1346;
  wire [23:0] n1347;
  wire [7:0] n1348;
  wire n1350;
  wire [23:0] n1351;
  wire [23:0] n1353;
  wire [7:0] n1354;
  wire n1356;
  wire [23:0] n1357;
  wire [23:0] n1359;
  wire [7:0] n1360;
  wire n1362;
  wire [23:0] n1363;
  wire [23:0] n1365;
  wire [7:0] n1366;
  wire n1368;
  wire [23:0] n1369;
  wire [7:0] n1371;
  wire n1373;
  wire [23:0] n1374;
  wire [7:0] n1376;
  wire n1378;
  wire [23:0] n1379;
  wire [7:0] n1381;
  wire n1383;
  wire [23:0] n1384;
  wire [7:0] n1386;
  wire n1388;
  wire [23:0] n1389;
  wire [7:0] n1391;
  wire n1393;
  wire [23:0] n1394;
  wire [7:0] n1396;
  wire n1398;
  wire [23:0] n1399;
  wire [7:0] n1401;
  wire n1403;
  wire [23:0] n1404;
  wire [7:0] n1406;
  wire n1408;
  wire [23:0] n1409;
  wire [7:0] n1411;
  wire n1413;
  wire [23:0] n1414;
  wire [7:0] n1416;
  wire n1418;
  wire [23:0] n1419;
  wire [7:0] n1421;
  wire n1423;
  wire [23:0] n1424;
  wire [7:0] n1426;
  wire n1428;
  wire [23:0] n1429;
  wire [7:0] n1431;
  wire n1433;
  wire [23:0] n1434;
  wire [7:0] n1436;
  wire n1438;
  wire [23:0] n1439;
  wire [7:0] n1441;
  wire n1443;
  wire [23:0] n1444;
  wire [7:0] n1446;
  wire n1448;
  wire [23:0] n1449;
  wire [23:0] n1450;
  wire [7:0] n1451;
  wire n1453;
  wire [23:0] n1454;
  wire [23:0] n1455;
  wire [7:0] n1456;
  wire n1458;
  wire [23:0] n1459;
  wire [23:0] n1460;
  wire [7:0] n1461;
  wire n1463;
  wire [23:0] n1464;
  wire [23:0] n1465;
  wire [7:0] n1466;
  wire n1468;
  wire [23:0] n1469;
  wire [23:0] n1470;
  wire [7:0] n1471;
  wire n1473;
  wire [23:0] n1474;
  wire [23:0] n1475;
  wire [7:0] n1476;
  wire n1478;
  wire [23:0] n1479;
  wire [23:0] n1480;
  wire [7:0] n1481;
  wire n1483;
  wire [23:0] n1484;
  wire [23:0] n1485;
  wire [7:0] n1486;
  wire n1488;
  wire [23:0] n1489;
  wire [23:0] n1490;
  wire [7:0] n1491;
  wire n1493;
  wire [23:0] n1494;
  wire [23:0] n1495;
  wire [7:0] n1496;
  wire n1498;
  wire [23:0] n1499;
  wire [23:0] n1500;
  wire [7:0] n1501;
  wire n1503;
  wire [23:0] n1504;
  wire [23:0] n1505;
  wire [7:0] n1506;
  wire n1508;
  wire [23:0] n1509;
  wire [23:0] n1510;
  wire [7:0] n1511;
  wire n1513;
  wire [23:0] n1514;
  wire [23:0] n1515;
  wire [7:0] n1516;
  wire n1518;
  wire [23:0] n1519;
  wire [23:0] n1520;
  wire [7:0] n1521;
  wire n1523;
  wire [23:0] n1524;
  wire [23:0] n1525;
  wire [7:0] n1526;
  wire n1528;
  wire [23:0] n1529;
  wire [1:0] n1531;
  wire n1533;
  wire [23:0] n1534;
  wire [22:0] n1535;
  wire [23:0] n1537;
  wire [1:0] n1538;
  wire n1540;
  wire [23:0] n1541;
  wire [15:0] n1542;
  wire [23:0] n1544;
  wire [1:0] n1545;
  wire n1547;
  wire [23:0] n1548;
  wire [7:0] n1549;
  wire [23:0] n1551;
  wire n1556;
  wire [2:0] n1557;
  wire [24:0] n1559;
  wire [24:0] n1561;
  wire [24:0] n1562;
  wire n1564;
  wire [24:0] n1566;
  wire [7:0] n1567;
  wire [24:0] n1569;
  wire [24:0] n1570;
  wire n1572;
  wire [24:0] n1574;
  wire [24:0] n1576;
  wire [24:0] n1577;
  wire n1579;
  wire [7:0] n1580;
  wire [24:0] n1582;
  wire [24:0] n1584;
  wire [24:0] n1585;
  wire n1587;
  wire [24:0] n1589;
  wire [24:0] n1591;
  wire [24:0] n1592;
  wire n1594;
  wire [24:0] n1596;
  wire [7:0] n1597;
  wire [24:0] n1599;
  wire [24:0] n1600;
  wire n1602;
  wire [5:0] n1603;
  reg [24:0] n1605;
  wire [23:0] n1606;
  wire n1607;
  wire n1609;
  wire [2:0] n1610;
  wire [23:0] n1611;
  wire [23:0] n1612;
  wire n1614;
  wire [7:0] n1615;
  wire [23:0] n1617;
  wire [23:0] n1618;
  wire [23:0] n1619;
  wire n1621;
  wire [23:0] n1622;
  wire n1624;
  wire [7:0] n1625;
  wire [23:0] n1627;
  wire [23:0] n1628;
  wire n1630;
  wire [23:0] n1631;
  wire n1633;
  wire [7:0] n1634;
  wire [23:0] n1636;
  wire [23:0] n1637;
  wire n1639;
  wire [23:0] n1640;
  wire n1642;
  wire [7:0] n1643;
  wire [23:0] n1645;
  wire [23:0] n1646;
  wire n1648;
  wire [7:0] n1649;
  reg [23:0] n1651;
  wire n1653;
  wire [2:0] n1654;
  wire [4:0] n1655;
  wire [30:0] n1656;
  wire [23:0] n1657;
  wire n1659;
  wire [4:0] n1660;
  wire [30:0] n1661;
  wire [23:0] n1662;
  wire n1664;
  wire [4:0] n1665;
  wire [30:0] n1666;
  wire [23:0] n1667;
  wire n1669;
  wire [4:0] n1670;
  wire [30:0] n1671;
  wire [23:0] n1672;
  wire n1674;
  wire [4:0] n1675;
  wire [30:0] n1676;
  wire n1679;
  wire [4:0] n1680;
  wire [30:0] n1681;
  wire n1684;
  wire [4:0] n1685;
  wire [30:0] n1686;
  wire [23:0] n1687;
  wire n1689;
  wire [4:0] n1690;
  wire [30:0] n1691;
  wire [23:0] n1692;
  wire n1694;
  wire [7:0] n1695;
  reg [23:0] n1697;
  wire n1699;
  wire [2:0] n1700;
  wire [24:0] n1702;
  wire [24:0] n1704;
  wire [24:0] n1705;
  wire n1707;
  wire [7:0] n1708;
  wire [24:0] n1710;
  wire [24:0] n1712;
  wire [24:0] n1713;
  wire n1715;
  wire [24:0] n1717;
  wire [24:0] n1719;
  wire [24:0] n1720;
  wire n1722;
  wire [24:0] n1724;
  wire [7:0] n1725;
  wire [24:0] n1727;
  wire [24:0] n1728;
  wire n1730;
  wire [3:0] n1731;
  reg [24:0] n1733;
  wire [23:0] n1734;
  wire n1735;
  wire n1737;
  wire [1:0] n1738;
  wire n1740;
  wire n1741;
  wire n1742;
  wire n1743;
  wire n1744;
  wire n1745;
  wire n1746;
  wire n1747;
  wire n1748;
  wire n1749;
  wire n1750;
  wire n1751;
  wire n1752;
  wire n1753;
  wire n1754;
  wire n1755;
  wire n1756;
  wire [15:0] n1757;
  wire [7:0] n1758;
  wire [23:0] n1759;
  wire [1:0] n1760;
  wire n1762;
  wire n1763;
  wire n1764;
  wire n1765;
  wire n1766;
  wire n1767;
  wire n1768;
  wire n1769;
  wire n1770;
  wire [7:0] n1771;
  wire [15:0] n1772;
  wire [23:0] n1773;
  wire [23:0] n1775;
  wire [23:0] n1776;
  wire [23:0] n1778;
  wire [23:0] n1779;
  wire n1781;
  wire [23:0] n1783;
  wire n1785;
  wire [23:0] n1787;
  wire n1789;
  wire [23:0] n1791;
  wire n1793;
  wire n1799;
  wire n1802;
  wire n1804;
  wire n1805;
  wire n1807;
  wire n1808;
  wire n1810;
  wire n1811;
  wire n1812;
  wire n1814;
  wire n1817;
  wire [1:0] n1818;
  wire [1:0] n1819;
  wire [1:0] n1820;
  wire n1822;
  wire [1:0] n1823;
  wire n1825;
  wire n1826;
  wire n1828;
  wire n1830;
  wire n1831;
  wire [1:0] n1832;
  wire n1833;
  reg n1834;
  wire n1836;
  wire n1837;
  wire n1838;
  wire n1839;
  wire n1840;
  wire [3:0] n1842;
  wire [3:0] n1843;
  wire [7:0] n1844;
  wire [3:0] n1845;
  wire n1847;
  reg [3:0] n1848;
  wire [3:0] n1849;
  wire n1857;
  wire n1860;
  wire n1861;
  wire n1862;
  wire n1863;
  wire [7:0] n1864;
  wire [23:0] n1865;
  wire [23:0] n1866;
  wire [23:0] n1867;
  wire [23:0] n1868;
  wire n1869;
  wire n1870;
  wire [47:0] n1871;
  wire [47:0] n1872;
  wire [47:0] n1873;
  wire [23:0] n1874;
  wire [23:0] n1875;
  wire [23:0] n1876;
  wire [23:0] n1877;
  wire [7:0] n1879;
  wire n1881;
  wire n1883;
  wire n1885;
  wire n1887;
  wire n1889;
  wire n1891;
  wire n1893;
  wire n1895;
  wire n1897;
  wire n1899;
  wire n1901;
  wire n1903;
  wire [11:0] n1904;
  wire [7:0] n1905;
  reg [7:0] n1906;
  wire [7:0] n1907;
  reg [7:0] n1908;
  wire [7:0] n1909;
  reg [7:0] n1910;
  wire [7:0] n1911;
  reg [7:0] n1912;
  wire [7:0] n1913;
  reg [7:0] n1914;
  wire [7:0] n1915;
  reg [7:0] n1916;
  wire [7:0] n1917;
  reg [7:0] n1918;
  wire [7:0] n1919;
  reg [7:0] n1920;
  wire [7:0] n1921;
  reg [7:0] n1922;
  wire [7:0] n1923;
  reg [7:0] n1924;
  wire [7:0] n1925;
  reg [7:0] n1926;
  wire [7:0] n1927;
  reg [7:0] n1928;
  wire [23:0] n1929;
  wire [23:0] n1930;
  wire [23:0] n1931;
  wire [23:0] n1932;
  wire [23:0] n1933;
  wire [23:0] n1934;
  wire [23:0] n1935;
  wire [23:0] n1936;
  wire n1954;
  wire n1957;
  wire [2:0] n1958;
  wire n1960;
  wire [2:0] n1961;
  wire n1963;
  wire [7:0] n1964;
  wire [23:0] n1966;
  wire [23:0] n1967;
  wire [23:0] n1968;
  wire n1970;
  wire n1972;
  wire n1973;
  wire n1975;
  wire n1976;
  wire n1978;
  wire n1979;
  wire n1981;
  wire [3:0] n1982;
  wire [3:0] n1985;
  wire n1989;
  wire [23:0] n1991;
  wire [23:0] n1992;
  wire [23:0] n1993;
  wire [23:0] n1994;
  wire [23:0] n1995;
  wire [7:0] n1996;
  wire n1998;
  wire n2000;
  wire n2002;
  wire [2:0] n2003;
  wire [7:0] n2004;
  reg [7:0] n2005;
  wire [7:0] n2006;
  reg [7:0] n2007;
  wire [7:0] n2008;
  reg [7:0] n2009;
  wire [23:0] n2010;
  wire [23:0] n2011;
  wire n2018;
  wire n2020;
  wire n2022;
  wire [2:0] n2024;
  wire n2026;
  wire n2028;
  wire n2030;
  wire [2:0] n2031;
  wire n2032;
  wire n2033;
  wire n2034;
  wire [2:0] n2035;
  wire n2037;
  wire [2:0] n2038;
  wire [7:0] n2039;
  wire [6:0] n2040;
  wire n2042;
  wire n2043;
  wire n2044;
  wire [2:0] n2046;
  wire [2:0] n2048;
  wire n2050;
  wire n2052;
  wire n2054;
  wire [2:0] n2055;
  wire n2056;
  wire n2057;
  wire n2058;
  wire [2:0] n2059;
  wire [23:0] n2060;
  wire n2062;
  wire [3:0] n2063;
  wire [3:0] n2066;
  wire n2070;
  wire [7:0] n2071;
  wire n2073;
  wire [7:0] n2074;
  wire [23:0] n2076;
  wire n2078;
  wire [3:0] n2079;
  reg [23:0] n2080;
  reg [7:0] n2081;
  reg n2082;
  reg n2083;
  reg n2084;
  reg [2:0] n2085;
  reg [23:0] n2086;
  wire n2088;
  wire [23:0] n2090;
  wire n2092;
  wire n2094;
  wire [7:0] n2095;
  wire n2097;
  wire n2098;
  wire n2099;
  wire [6:0] n2100;
  wire n2102;
  wire n2103;
  wire n2104;
  wire n2105;
  wire [6:0] n2106;
  wire n2108;
  wire n2109;
  wire [7:0] n2110;
  wire n2111;
  wire [7:0] n2112;
  wire n2114;
  wire n2115;
  wire [2:0] n2117;
  wire n2119;
  wire n2121;
  wire [2:0] n2122;
  wire [7:0] n2123;
  wire n2124;
  wire n2125;
  wire [2:0] n2126;
  wire [23:0] n2127;
  wire [7:0] n2128;
  wire n2129;
  wire n2130;
  wire [2:0] n2131;
  wire n2132;
  wire [7:0] n2133;
  wire n2134;
  wire n2135;
  wire [2:0] n2136;
  wire [23:0] n2137;
  wire [7:0] n2138;
  wire n2139;
  wire n2140;
  wire [2:0] n2141;
  wire [23:0] n2142;
  wire [7:0] n2143;
  wire n2144;
  wire n2145;
  wire [2:0] n2146;
  wire [23:0] n2147;
  wire [7:0] n2148;
  wire n2149;
  wire n2150;
  wire n2151;
  wire [2:0] n2152;
  wire [23:0] n2153;
  wire [23:0] n2154;
  wire [7:0] n2155;
  wire n2156;
  wire n2157;
  wire n2158;
  wire [2:0] n2159;
  wire n2160;
  wire [7:0] n2161;
  wire n2162;
  wire n2163;
  wire n2164;
  wire n2166;
  wire [2:0] n2167;
  wire n2169;
  wire n2171;
  wire n2173;
  wire n2175;
  wire n2177;
  wire n2179;
  wire n2181;
  wire n2183;
  wire [8:0] n2184;
  wire [7:0] n2185;
  reg [7:0] n2186;
  wire [7:0] n2187;
  reg [7:0] n2188;
  wire [7:0] n2189;
  reg [7:0] n2190;
  reg [7:0] n2191;
  reg n2192;
  reg n2193;
  reg n2194;
  reg [2:0] n2195;
  wire [7:0] n2196;
  reg [7:0] n2197;
  wire [7:0] n2198;
  reg [7:0] n2199;
  wire [7:0] n2200;
  reg [7:0] n2201;
  wire [23:0] n2202;
  wire [23:0] n2203;
  wire [7:0] n2204;
  wire n2205;
  wire n2206;
  wire n2207;
  wire [2:0] n2208;
  wire [23:0] n2209;
  wire [23:0] n2210;
  wire n2235;
  wire n2238;
  wire [2:0] n2239;
  wire [3:0] n2240;
  wire [3:0] n2243;
  wire n2247;
  wire [7:0] n2248;
  wire [14:0] n2250;
  wire n2252;
  wire [1:0] n2253;
  reg [14:0] n2254;
  wire n2256;
  wire n2257;
  wire n2258;
  wire [7:0] n2259;
  wire [6:0] n2260;
  wire [7:0] n2261;
  wire [7:0] n2262;
  wire [6:0] n2263;
  wire [6:0] n2264;
  wire n2266;
  wire [14:0] n2268;
  wire [14:0] n2269;
  wire [14:0] n2270;
  wire [14:0] n2271;
  wire [14:0] n2272;
  wire [7:0] n2273;
  wire n2275;
  wire [6:0] n2276;
  wire n2278;
  wire [1:0] n2279;
  wire [7:0] n2280;
  reg [7:0] n2281;
  wire [6:0] n2282;
  reg [6:0] n2283;
  wire [14:0] n2284;
  wire [14:0] n2285;
  wire n2294;
  wire n2296;
  wire n2297;
  wire [2:0] n2298;
  wire n2300;
  wire n2301;
  wire n2303;
  wire n2304;
  wire n2306;
  wire n2307;
  wire n2309;
  wire n2310;
  wire n2312;
  wire [4:0] n2313;
  reg n2316;
  wire n2318;
  wire [1:0] n2319;
  wire n2320;
  wire n2321;
  wire n2322;
  wire n2323;
  wire n2325;
  wire n2326;
  wire n2327;
  wire n2328;
  wire n2329;
  wire n2331;
  wire n2332;
  wire n2333;
  wire n2334;
  wire n2335;
  wire n2337;
  wire n2338;
  wire n2339;
  wire n2340;
  wire n2341;
  wire n2343;
  wire [3:0] n2344;
  reg n2346;
  wire n2348;
  wire n2349;
  wire n2350;
  wire n2352;
  wire n2353;
  wire [11:0] n2354;
  wire n2356;
  wire n2357;
  wire n2358;
  wire [11:0] n2359;
  wire n2361;
  wire n2362;
  wire n2363;
  wire [14:0] n2364;
  wire n2365;
  wire n2366;
  wire n2367;
  wire [14:0] n2368;
  wire n2369;
  wire n2370;
  wire n2372;
  wire n2374;
  wire [11:0] n2375;
  wire n2377;
  wire n2378;
  wire [11:0] n2379;
  wire n2381;
  wire n2382;
  wire n2383;
  wire n2385;
  wire n2387;
  wire [11:0] n2388;
  wire n2390;
  wire n2391;
  wire n2393;
  wire n2394;
  wire n2395;
  wire n2397;
  wire n2398;
  wire n2399;
  wire [7:0] n2400;
  wire n2401;
  wire [2:0] n2403;
  wire n2405;
  wire n2406;
  wire n2407;
  wire [7:0] n2408;
  wire n2409;
  wire [2:0] n2410;
  wire n2411;
  wire n2412;
  wire n2413;
  wire [7:0] n2415;
  wire n2417;
  wire n2419;
  wire n2420;
  wire n2421;
  wire [7:0] n2422;
  wire [1:0] n2425;
  wire [31:0] n2426;
  wire n2428;
  wire n2430;
  wire [2:0] n2433;
  wire [8:0] n2435;
  wire [2:0] n2438;
  wire [71:0] n2439;
  wire [2:0] n2440;
  wire [31:0] n2441;
  wire n2443;
  wire [7:0] n2444;
  wire n2445;
  wire n2446;
  wire [7:0] n2447;
  wire n2448;
  wire [1:0] n2450;
  wire [7:0] n2451;
  wire n2452;
  wire n2453;
  wire n2454;
  wire [1:0] n2456;
  wire n2458;
  wire n2459;
  wire [7:0] n2460;
  wire [1:0] n2463;
  wire [31:0] n2464;
  wire n2466;
  wire [7:0] n2468;
  wire [7:0] n2469;
  wire [1:0] n2471;
  wire n2473;
  wire [31:0] n2474;
  wire n2476;
  wire [2:0] n2478;
  wire [31:0] n2479;
  wire n2481;
  wire [2:0] n2484;
  wire [2:0] n2489;
  wire [7:0] n2492;
  wire n2493;
  wire [1:0] n2496;
  wire [7:0] n2497;
  wire n2498;
  wire [2:0] n2499;
  wire [1:0] n2501;
  wire n2504;
  wire n2506;
  wire [7:0] n2507;
  wire [7:0] n2508;
  wire [7:0] n2509;
  wire n2510;
  wire n2511;
  wire [1:0] n2512;
  wire [7:0] n2513;
  wire n2514;
  wire [2:0] n2515;
  wire [1:0] n2516;
  wire [7:0] n2517;
  wire n2518;
  wire n2519;
  wire [2:0] n2520;
  wire [1:0] n2521;
  wire n2523;
  wire n2525;
  wire n2526;
  wire n2527;
  wire [7:0] n2528;
  wire n2529;
  wire n2530;
  wire [2:0] n2531;
  wire n2532;
  wire n2533;
  wire n2534;
  wire [1:0] n2535;
  wire [7:0] n2537;
  wire n2538;
  wire [71:0] n2539;
  wire [2:0] n2540;
  wire n2541;
  wire n2542;
  wire n2543;
  wire [1:0] n2544;
  wire [3:0] n2546;
  wire n2548;
  wire n2549;
  wire n2550;
  wire [2:0] n2551;
  wire [2:0] n2554;
  wire [2:0] n2557;
  wire [2:0] n2560;
  wire n2562;
  wire [71:0] n2564;
  wire [7:0] n2565;
  wire n2566;
  wire n2567;
  wire n2569;
  wire n2571;
  wire n2572;
  wire n2573;
  wire n2575;
  wire [2:0] n2576;
  wire [1:0] n2577;
  wire n2579;
  wire [1:0] n2580;
  wire [1:0] n2583;
  wire n2585;
  wire [3:0] n2586;
  reg [7:0] n2587;
  reg n2588;
  reg [2:0] n2589;
  reg n2590;
  reg n2591;
  reg n2592;
  reg [1:0] n2593;
  wire [7:0] n2594;
  wire n2595;
  wire [71:0] n2596;
  wire [2:0] n2597;
  wire n2598;
  wire n2599;
  wire n2600;
  wire [1:0] n2601;
  wire [7:0] n2602;
  wire n2603;
  wire n2604;
  wire [2:0] n2605;
  wire n2606;
  wire n2607;
  wire n2608;
  wire [1:0] n2609;
  wire n2636;
  wire n2639;
  wire n2642;
  wire n2643;
  wire n2644;
  wire n2645;
  wire [6:0] n2646;
  wire n2648;
  wire n2649;
  wire [11:0] n2650;
  wire [11:0] n2651;
  wire n2652;
  wire [7:0] n2653;
  wire n2655;
  wire [3:0] n2656;
  wire n2658;
  wire [1:0] n2659;
  wire [7:0] n2660;
  reg [7:0] n2661;
  wire [3:0] n2662;
  reg [3:0] n2663;
  wire [11:0] n2664;
  wire [11:0] n2665;
  wire n2672;
  wire n2674;
  wire n2675;
  wire [3:0] n2676;
  wire n2678;
  wire n2679;
  wire [7:0] n2680;
  wire n2682;
  wire n2684;
  wire n2686;
  wire n2688;
  wire n2690;
  wire n2692;
  wire n2694;
  wire n2696;
  wire n2698;
  wire n2700;
  wire n2702;
  wire n2704;
  wire n2706;
  wire n2708;
  wire n2710;
  wire n2712;
  wire n2714;
  wire n2716;
  wire n2718;
  wire n2720;
  wire n2722;
  wire n2724;
  wire n2726;
  wire n2728;
  wire n2730;
  wire n2732;
  wire n2734;
  wire n2736;
  wire n2738;
  wire n2740;
  wire n2742;
  wire n2744;
  wire n2746;
  wire n2748;
  wire n2750;
  wire n2752;
  wire n2754;
  wire n2756;
  wire n2758;
  wire n2760;
  wire n2762;
  wire n2764;
  wire n2766;
  wire n2768;
  wire n2770;
  wire n2772;
  wire n2774;
  wire n2776;
  wire [47:0] n2777;
  wire [7:0] n2778;
  reg [7:0] n2779;
  wire [7:0] n2780;
  reg [7:0] n2781;
  wire [7:0] n2782;
  reg [7:0] n2783;
  wire [7:0] n2784;
  reg [7:0] n2785;
  wire [7:0] n2786;
  reg [7:0] n2787;
  wire [7:0] n2788;
  reg [7:0] n2789;
  wire [7:0] n2790;
  reg [7:0] n2791;
  wire [7:0] n2792;
  reg [7:0] n2793;
  wire [7:0] n2794;
  reg [7:0] n2795;
  wire [7:0] n2796;
  reg [7:0] n2797;
  wire [7:0] n2798;
  reg [7:0] n2799;
  wire [7:0] n2800;
  reg [7:0] n2801;
  wire [7:0] n2802;
  reg [7:0] n2803;
  wire [7:0] n2804;
  reg [7:0] n2805;
  wire [7:0] n2806;
  reg [7:0] n2807;
  wire [7:0] n2808;
  reg [7:0] n2809;
  wire [7:0] n2810;
  reg [7:0] n2811;
  wire [7:0] n2812;
  reg [7:0] n2813;
  wire [7:0] n2814;
  reg [7:0] n2815;
  wire [7:0] n2816;
  reg [7:0] n2817;
  wire [7:0] n2818;
  reg [7:0] n2819;
  wire [7:0] n2820;
  reg [7:0] n2821;
  wire [7:0] n2822;
  reg [7:0] n2823;
  wire [7:0] n2824;
  reg [7:0] n2825;
  wire [7:0] n2826;
  reg [7:0] n2827;
  wire [7:0] n2828;
  reg [7:0] n2829;
  wire [7:0] n2830;
  reg [7:0] n2831;
  wire [7:0] n2832;
  reg [7:0] n2833;
  wire [7:0] n2834;
  reg [7:0] n2835;
  wire [7:0] n2836;
  reg [7:0] n2837;
  wire [7:0] n2838;
  reg [7:0] n2839;
  wire [7:0] n2840;
  reg [7:0] n2841;
  wire [7:0] n2842;
  reg [7:0] n2843;
  wire [7:0] n2844;
  reg [7:0] n2845;
  wire [7:0] n2846;
  reg [7:0] n2847;
  wire [7:0] n2848;
  reg [7:0] n2849;
  wire [7:0] n2850;
  reg [7:0] n2851;
  wire [7:0] n2852;
  reg [7:0] n2853;
  wire [7:0] n2854;
  reg [7:0] n2855;
  wire [7:0] n2856;
  reg [7:0] n2857;
  wire [7:0] n2858;
  reg [7:0] n2859;
  wire [7:0] n2860;
  reg [7:0] n2861;
  wire [7:0] n2862;
  reg [7:0] n2863;
  wire [7:0] n2864;
  reg [7:0] n2865;
  wire [7:0] n2866;
  reg [7:0] n2867;
  wire [7:0] n2868;
  reg [7:0] n2869;
  wire [7:0] n2870;
  reg [7:0] n2871;
  wire [7:0] n2872;
  reg [7:0] n2873;
  wire [383:0] n2874;
  wire [383:0] n2875;
  wire n2877;
  wire n2878;
  wire n2879;
  wire n2880;
  wire [2:0] n2881;
  wire n2883;
  wire n2884;
  wire n2886;
  wire n2887;
  wire [3:0] n2888;
  wire [3:0] n2891;
  wire [383:0] n2894;
  wire n2895;
  wire [383:0] n2896;
  wire n2903;
  wire [11:0] n2904;
  wire n2905;
  wire n2906;
  wire [11:0] n2907;
  wire [7:0] n2908;
  wire [11:0] n2909;
  wire [11:0] n2910;
  wire [11:0] n2911;
  wire [11:0] n2912;
  wire n2913;
  wire [1:0] n2914;
  wire [7:0] n2915;
  wire n2917;
  wire [7:0] n2918;
  wire n2920;
  wire [7:0] n2921;
  wire [1:0] n2922;
  reg [7:0] n2923;
  wire [7:0] n2924;
  wire n2928;
  wire n2931;
  wire [1:0] n2932;
  wire n2934;
  wire n2936;
  wire n2938;
  wire [2:0] n2939;
  wire [7:0] n2940;
  reg [7:0] n2941;
  wire [7:0] n2942;
  reg [7:0] n2943;
  wire [7:0] n2944;
  reg [7:0] n2945;
  wire n2947;
  wire n2948;
  wire n2949;
  wire n2950;
  wire [6:0] n2951;
  wire n2953;
  wire n2954;
  wire n2956;
  wire [23:0] n2958;
  wire [23:0] n2959;
  wire [23:0] n2960;
  wire [23:0] n2961;
  wire [23:0] n2962;
  wire [7:0] n2963;
  wire n2965;
  wire n2967;
  wire n2969;
  wire [2:0] n2970;
  wire [7:0] n2971;
  reg [7:0] n2972;
  wire [7:0] n2973;
  reg [7:0] n2974;
  wire [7:0] n2975;
  reg [7:0] n2976;
  wire [23:0] n2977;
  wire [23:0] n2978;
  wire n2985;
  wire n2986;
  wire [9:0] n2987;
  wire [9:0] n2988;
  wire [9:0] n2989;
  wire n2990;
  wire n2993;
  wire [23:0] n2994;
  wire n2995;
  wire [7:0] n2996;
  wire n2998;
  wire n3000;
  wire n3002;
  wire [2:0] n3003;
  wire [7:0] n3004;
  reg [7:0] n3005;
  wire [7:0] n3006;
  reg [7:0] n3007;
  wire [7:0] n3008;
  reg [7:0] n3009;
  wire [23:0] n3010;
  wire [23:0] n3011;
  wire n3016;
  wire n3020;
  wire n3021;
  wire n3022;
  wire n3023;
  wire n3024;
  wire n3025;
  wire n3026;
  wire [11:0] n3028;
  wire n3030;
  wire n3031;
  wire n3032;
  wire n3033;
  wire n3035;
  localparam n3036 = 1'b1;
  localparam n3038 = 1'b1;
  localparam n3039 = 1'b1;
  localparam n3041 = 1'b1;
  wire [3:0] n3045;
  wire n3047;
  wire n3048;
  wire n3049;
  wire [2:0] n3050;
  wire [2:0] n3053;
  wire [2:0] n3056;
  wire [2:0] n3059;
  wire [7:0] n3063;
  wire [7:0] n3064;
  wire [7:0] n3065;
  wire [7:0] n3066;
  wire n3068;
  wire [7:0] n3069;
  wire n3071;
  wire [7:0] n3072;
  wire n3074;
  wire [1:0] n3075;
  wire [2:0] n3076;
  wire [3:0] n3077;
  wire [7:0] n3078;
  wire n3080;
  wire n3082;
  wire [1:0] n3083;
  wire [2:0] n3084;
  wire [3:0] n3085;
  wire [4:0] n3086;
  wire [5:0] n3087;
  wire [6:0] n3088;
  wire [7:0] n3089;
  wire n3091;
  wire [2:0] n3094;
  wire [4:0] n3095;
  wire [7:0] n3096;
  wire n3098;
  wire [7:0] n3100;
  wire n3102;
  wire [7:0] n3103;
  wire n3105;
  wire n3107;
  wire [7:0] n3108;
  wire n3110;
  wire [3:0] n3111;
  wire [7:0] n3113;
  wire n3115;
  wire [7:0] n3116;
  wire n3118;
  wire [6:0] n3119;
  wire [7:0] n3121;
  wire n3123;
  wire [7:0] n3124;
  wire n3126;
  wire [7:0] n3127;
  wire n3129;
  wire [7:0] n3130;
  wire n3132;
  wire [7:0] n3133;
  wire n3135;
  wire [7:0] n3136;
  wire n3138;
  wire [7:0] n3139;
  wire n3141;
  wire [7:0] n3142;
  wire n3144;
  wire [7:0] n3145;
  wire n3147;
  wire [7:0] n3148;
  wire n3150;
  wire [7:0] n3151;
  wire n3153;
  wire [7:0] n3154;
  wire n3156;
  wire [7:0] n3157;
  wire n3159;
  wire [7:0] n3160;
  wire n3162;
  wire [7:0] n3163;
  wire n3165;
  wire [7:0] n3166;
  wire n3168;
  wire [7:0] n3169;
  wire n3171;
  wire [7:0] n3172;
  wire n3174;
  wire [7:0] n3175;
  wire n3177;
  wire [7:0] n3178;
  wire n3180;
  wire [7:0] n3181;
  wire n3183;
  wire [7:0] n3184;
  wire n3186;
  wire [7:0] n3187;
  wire n3189;
  wire [7:0] n3190;
  wire n3192;
  wire [7:0] n3193;
  wire n3195;
  wire [7:0] n3196;
  wire n3198;
  wire [7:0] n3199;
  wire n3201;
  wire [7:0] n3202;
  wire n3204;
  wire [7:0] n3205;
  wire n3207;
  wire [41:0] n3208;
  reg [7:0] n3210;
  wire [7:0] n3211;
  wire [8:0] n3214;
  wire [9:0] n3215;
  wire n3217;
  wire n3218;
  wire n3219;
  wire n3220;
  wire [8:0] n3222;
  wire [8:0] n3223;
  wire [8:0] n3224;
  wire [8:0] n3225;
  wire [8:0] n3226;
  wire [7:0] n3227;
  wire n3228;
  wire n3229;
  wire n3230;
  wire n3231;
  wire n3232;
  wire n3233;
  wire n3234;
  wire n3235;
  wire n3236;
  wire n3237;
  wire n3238;
  wire n3239;
  wire n3240;
  wire [7:0] n3241;
  reg n3247;
  reg [7:0] n3248;
  reg [23:0] n3249;
  reg [3:0] n3250;
  reg [7:0] n3251;
  reg n3252;
  reg [71:0] n3253;
  reg [2:0] n3254;
  reg [383:0] n3255;
  reg [23:0] n3256;
  reg [23:0] n3257;
  reg [23:0] n3258;
  reg [7:0] n3259;
  reg [23:0] n3260;
  reg [23:0] n3261;
  reg [11:0] n3262;
  reg [14:0] n3263;
  wire [23:0] n3264;
  reg [23:0] n3265;
  reg [23:0] n3266;
  wire [15:0] n3267;
  reg [15:0] n3268;
  wire [23:0] n3269;
  reg [23:0] n3270;
  wire [14:0] n3271;
  reg [14:0] n3272;
  wire [255:0] n3273;
  reg [255:0] n3274;
  reg n3275;
  reg [1:0] n3276;
  wire [2:0] n3277;
  reg [2:0] n3278;
  wire [2:0] n3279;
  reg [2:0] n3280;
  wire n3281;
  reg n3282;
  wire n3283;
  reg n3284;
  reg n3285;
  reg [23:0] n3286;
  reg [23:0] n3287;
  reg n3288;
  reg n3289;
  reg n3290;
  reg n3291;
  reg n3292;
  wire [2:0] n3293;
  reg [2:0] n3294;
  wire [2:0] n3295;
  reg [2:0] n3296;
  wire [8:0] n3297;
  reg [8:0] n3298;
  reg n3299;
  reg [31:0] n3300;
  wire n3301;
  wire n3302;
  wire [23:0] n3303;
  reg [23:0] n3304;
  wire [23:0] n3305;
  reg [23:0] n3306;
  wire [23:0] n3307;
  reg [23:0] n3308;
  wire [23:0] n3309;
  reg [23:0] n3310;
  wire [7:0] n3311;
  reg [7:0] n3312;
  wire n3313;
  reg n3314;
  wire [15:0] n3315;
  reg [15:0] n3316;
  reg n3317;
  reg n3318;
  reg n3319;
  reg [2:0] n3320;
  reg [23:0] n3321;
  wire n3322;
  wire [1:0] n3323;
  reg [1:0] n3324;
  reg [1:0] n3325;
  wire n3326;
  wire n3327;
  wire n3328;
  wire n3329;
  wire n3330;
  wire n3331;
  wire n3332;
  wire n3333;
  wire n3334;
  wire n3335;
  wire n3336;
  wire n3337;
  wire n3338;
  wire n3339;
  wire n3340;
  wire n3341;
  wire n3342;
  wire n3343;
  wire n3344;
  wire n3345;
  wire n3346;
  wire n3347;
  wire n3348;
  wire n3349;
  wire n3350;
  wire n3351;
  wire n3352;
  wire n3353;
  wire n3354;
  wire n3355;
  wire n3356;
  wire n3357;
  wire n3358;
  wire n3359;
  wire n3360;
  wire n3361;
  wire n3362;
  wire n3363;
  wire n3364;
  wire n3365;
  wire n3366;
  wire n3367;
  wire n3368;
  wire n3369;
  wire n3370;
  wire n3371;
  wire n3372;
  wire n3373;
  wire n3374;
  wire n3375;
  wire n3376;
  wire n3377;
  wire n3378;
  wire n3379;
  wire n3380;
  wire n3381;
  wire n3382;
  wire n3383;
  wire n3384;
  wire n3385;
  wire n3386;
  wire n3387;
  wire n3388;
  wire n3389;
  wire n3390;
  wire n3391;
  wire n3392;
  wire n3393;
  wire n3394;
  wire n3395;
  wire [7:0] n3396;
  wire [7:0] n3397;
  wire [7:0] n3398;
  wire [7:0] n3399;
  wire [7:0] n3400;
  wire [7:0] n3401;
  wire [7:0] n3402;
  wire [7:0] n3403;
  wire [7:0] n3404;
  wire [7:0] n3405;
  wire [7:0] n3406;
  wire [7:0] n3407;
  wire [7:0] n3408;
  wire [7:0] n3409;
  wire [7:0] n3410;
  wire [7:0] n3411;
  wire [7:0] n3412;
  wire [7:0] n3413;
  wire [7:0] n3414;
  wire [7:0] n3415;
  wire [7:0] n3416;
  wire [7:0] n3417;
  wire [7:0] n3418;
  wire [7:0] n3419;
  wire [7:0] n3420;
  wire [7:0] n3421;
  wire [7:0] n3422;
  wire [7:0] n3423;
  wire [7:0] n3424;
  wire [7:0] n3425;
  wire [7:0] n3426;
  wire [7:0] n3427;
  wire [7:0] n3428;
  wire [7:0] n3429;
  wire [7:0] n3430;
  wire [7:0] n3431;
  wire [7:0] n3432;
  wire [7:0] n3433;
  wire [7:0] n3434;
  wire [7:0] n3435;
  wire [7:0] n3436;
  wire [7:0] n3437;
  wire [7:0] n3438;
  wire [7:0] n3439;
  wire [7:0] n3440;
  wire [7:0] n3441;
  wire [7:0] n3442;
  wire [7:0] n3443;
  wire [7:0] n3444;
  wire [7:0] n3445;
  wire [7:0] n3446;
  wire [7:0] n3447;
  wire [7:0] n3448;
  wire [7:0] n3449;
  wire [7:0] n3450;
  wire [7:0] n3451;
  wire [7:0] n3452;
  wire [7:0] n3453;
  wire [7:0] n3454;
  wire [7:0] n3455;
  wire [7:0] n3456;
  wire [7:0] n3457;
  wire [7:0] n3458;
  wire [7:0] n3459;
  wire [255:0] n3460;
  wire [7:0] n3461;
  wire [7:0] n3462;
  wire n3463;
  wire n3464;
  wire [14:0] n3465;
  wire [14:0] n3466;
  wire n3467;
  wire [14:0] n3468;
  wire [14:0] n3469;
  wire n3470;
  wire [31:0] n3471;
  wire [15:0] n3472;
  wire [14:0] n3473;
  wire n3474;
  wire n3475;
  wire [14:0] n3476;
  wire [14:0] n3477;
  wire n3478;
  wire [14:0] n3479;
  wire [14:0] n3480;
  wire n3481;
  wire [31:0] n3482;
  wire [23:0] n3483;
  wire [4:0] n3485;
  wire [23:0] n3486;
  wire [23:0] n3487;
  wire [23:0] n3488;
  wire [4:0] n3490;
  wire [23:0] n3491;
  wire [23:0] n3492;
  wire [23:0] n3493;
  wire [23:0] n3494;
  wire [23:0] n3495;
  wire [14:0] n3496;
  wire n3497;
  wire n3498;
  wire n3499;
  wire n3500;
  wire n3501;
  wire n3502;
  wire n3503;
  wire n3504;
  wire n3505;
  wire n3506;
  wire n3507;
  wire n3508;
  wire n3509;
  wire n3510;
  wire n3511;
  wire n3512;
  wire n3513;
  wire n3514;
  wire [8:0] n3515;
  wire [8:0] n3516;
  wire [8:0] n3517;
  wire [8:0] n3518;
  wire [8:0] n3519;
  wire [8:0] n3520;
  wire [8:0] n3521;
  wire [8:0] n3522;
  wire [8:0] n3523;
  wire [8:0] n3524;
  wire [8:0] n3525;
  wire [8:0] n3526;
  wire [8:0] n3527;
  wire [8:0] n3528;
  wire [8:0] n3529;
  wire [8:0] n3530;
  wire [71:0] n3531;
  wire [8:0] n3532;
  wire [7:0] n3533;
  wire [63:0] n3534;
  wire [71:0] n3536;
  wire [8:0] n3537;
  wire n3538;
  wire n3539;
  wire n3540;
  wire n3541;
  wire n3542;
  wire n3543;
  wire n3544;
  wire n3545;
  wire n3546;
  wire n3547;
  wire n3548;
  wire n3549;
  wire n3550;
  wire n3551;
  wire n3552;
  wire n3553;
  wire n3554;
  wire n3555;
  wire n3556;
  wire [7:0] n3557;
  wire [7:0] n3558;
  wire n3559;
  wire [7:0] n3560;
  wire [7:0] n3561;
  wire n3562;
  wire [7:0] n3563;
  wire [7:0] n3564;
  wire n3565;
  wire [7:0] n3566;
  wire [7:0] n3567;
  wire n3568;
  wire [7:0] n3569;
  wire [7:0] n3570;
  wire n3571;
  wire [7:0] n3572;
  wire [7:0] n3573;
  wire n3574;
  wire [7:0] n3575;
  wire [7:0] n3576;
  wire n3577;
  wire [7:0] n3578;
  wire [7:0] n3579;
  wire n3580;
  wire [71:0] n3581;
  wire n3582;
  wire n3583;
  wire n3584;
  wire n3585;
  wire n3586;
  wire n3587;
  wire n3588;
  wire n3589;
  wire n3590;
  wire n3591;
  wire n3592;
  wire n3593;
  wire n3594;
  wire n3595;
  wire n3596;
  wire n3597;
  wire n3598;
  wire n3599;
  wire [7:0] n3600;
  wire n3601;
  wire n3602;
  wire [7:0] n3603;
  wire n3604;
  wire n3605;
  wire [7:0] n3606;
  wire n3607;
  wire n3608;
  wire [7:0] n3609;
  wire n3610;
  wire n3611;
  wire [7:0] n3612;
  wire n3613;
  wire n3614;
  wire [7:0] n3615;
  wire n3616;
  wire n3617;
  wire [7:0] n3618;
  wire n3619;
  wire n3620;
  wire [7:0] n3621;
  wire n3622;
  wire n3623;
  wire [71:0] n3624;
  wire n3625;
  wire n3626;
  wire n3627;
  wire n3628;
  wire n3629;
  wire n3630;
  wire n3631;
  wire n3632;
  wire n3633;
  wire n3634;
  wire n3635;
  wire n3636;
  wire n3637;
  wire n3638;
  wire n3639;
  wire n3640;
  wire n3641;
  wire n3642;
  wire n3643;
  wire n3644;
  wire n3645;
  wire n3646;
  wire n3647;
  wire n3648;
  wire n3649;
  wire n3650;
  wire n3651;
  wire n3652;
  wire n3653;
  wire n3654;
  wire n3655;
  wire n3656;
  wire n3657;
  wire n3658;
  wire n3659;
  wire n3660;
  wire [23:0] n3661;
  wire [23:0] n3662;
  wire [23:0] n3663;
  wire [23:0] n3664;
  wire [23:0] n3665;
  wire [23:0] n3666;
  wire [23:0] n3667;
  wire [23:0] n3668;
  wire [23:0] n3669;
  wire [23:0] n3670;
  wire [23:0] n3671;
  wire [23:0] n3672;
  wire [23:0] n3673;
  wire [23:0] n3674;
  wire [23:0] n3675;
  wire [23:0] n3676;
  wire [23:0] n3677;
  wire [23:0] n3678;
  wire [23:0] n3679;
  wire [23:0] n3680;
  wire [23:0] n3681;
  wire [23:0] n3682;
  wire [23:0] n3683;
  wire [23:0] n3684;
  wire [23:0] n3685;
  wire [23:0] n3686;
  wire [23:0] n3687;
  wire [23:0] n3688;
  wire [23:0] n3689;
  wire [23:0] n3690;
  wire [23:0] n3691;
  wire [23:0] n3692;
  wire [383:0] n3693;
  wire [8:0] n3694;
  wire [7:0] n3695;
  wire [63:0] n3696;
  wire [71:0] n3698;
  wire [8:0] n3699;
  wire n3700;
  assign rom_mode_status = rom_mode; //(module output)
  assign \do  = n664; //(module output)
  assign irq_n = n2636; //(module output)
  assign bus_a = int_addr; //(module output)
  assign bus_do = n1177; //(module output)
  assign bus_oe_n = n802; //(module output)
  assign bus_we_n = n804; //(module output)
  assign rom_ce1_n = n806; //(module output)
  assign rom_ce2_n = n808; //(module output)
  assign sram_ce_n = n810; //(module output)
  assign bus_rd_n = n3247; //(module output)
  assign ss_do = n3248; //(module output)
  assign ss_cache_do = n3241; //(module output)
  assign ss_idle = n382; //(module output)
  /*# build/core_local_sources/CX4_compat.vhd:88:16 */
  assign a = n3249; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:89:16 */
  assign flags = n3250; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:90:16 */
  assign pc = n3251; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:91:16 */
  assign bank = n3252; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:93:16 */
  assign stack_ram = n3253; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:94:16 */
  assign sp = n3254; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign gpr = n3255; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:97:16 */
  assign macl = n3256; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:97:22 */
  assign mach = n3257; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:98:16 */
  assign mar = n3258; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:99:16 */
  assign mbr = n3259; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:100:16 */
  assign romb = n3260; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:100:22 */
  assign ramb = n3261; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:101:16 */
  assign dpr = n3262; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:102:16 */
  assign p = n3263; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:105:16 */
  assign dma_src = n3265; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:106:16 */
  assign dma_dst = n3266; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:107:16 */
  assign dma_len = n3268; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:108:16 */
  assign rom_base = n3270; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:109:16 */
  assign rom_page = n3272; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:111:16 */
  assign vec_mem = n3274; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:112:16 */
  assign page_sel = n3275; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:113:16 */
  assign page_lock = n3276; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:114:16 */
  assign ws1 = n3278; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:114:21 */
  assign ws2 = n3280; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:115:16 */
  assign rom_mode = n3282; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:116:16 */
  assign suspend = n3284; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:117:16 */
  assign irq_en = n3285; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:119:16 */
  assign ir = n1183; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:120:16 */
  assign inst = n1319; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:121:16 */
  assign rdb = n1325; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:122:16 */
  assign alur = n1791; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:123:16 */
  assign aluc = n1793; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:124:16 */
  assign sh_a = n1534; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:125:16 */
  assign mula = n3286; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:125:22 */
  assign mulb = n3287; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:126:16 */
  assign cond = n2349; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:128:16 */
  assign en = n103; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:130:16 */
  assign cpu_run = n3288; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:130:25 */
  assign cache_run = n3289; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:130:36 */
  assign dma_run = n3290; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:131:16 */
  assign cpu_en = n110; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:133:16 */
  assign mmio_wr = n150; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:133:25 */
  assign ramio_wr = n153; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:134:16 */
  assign mmio_sel = n142; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:134:26 */
  assign ramio_sel = n145; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:135:16 */
  assign rom_sel = n745; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:135:25 */
  assign sram_sel = n747; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:135:35 */
  assign ram_sel = n749; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:136:16 */
  assign busy = n381; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:137:16 */
  assign irq = n3291; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:137:21 */
  assign irq_flag = n3292; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:138:16 */
  assign cache_wait_cnt = n3294; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:138:32 */
  assign dma_wait_cnt = n3296; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:139:16 */
  assign cache_addr = n3298; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:140:16 */
  assign cache_bank = n3299; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:142:16 */
  assign cache_page = n3300; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:143:16 */
  assign cache_bus_addr = n3304; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:144:16 */
  assign snes_addr = n3306; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:145:16 */
  assign dma_dst_addr = n3308; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:146:16 */
  assign dma_src_addr = n3310; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:147:16 */
  assign dma_dat = n3312; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:148:16 */
  assign dma_state = n3314; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:149:16 */
  assign dma_cnt = n3316; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:150:16 */
  assign rom_access = n3317; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:150:28 */
  assign sram_access = n3318; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:150:41 */
  assign sram_wr = n3319; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:151:16 */
  assign bus_access_cnt = n3320; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:152:16 */
  assign ext_bus_addr = n3321; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:153:16 */
  assign int_addr = n680; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:154:16 */
  assign extra_cycles = n3324; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:157:16 */
  assign cache_addr_wr = n3215; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:158:16 */
  assign cache_addr_rd = n3214; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:159:16 */
  assign cache_di = bus_di; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:161:16 */
  assign cache_we = n3220; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:163:16 */
  assign cache_rdaddr = n3223; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:163:30 */
  assign cache_wraddr = n3225; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:164:16 */
  assign cache_wdata = n3227; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:165:16 */
  assign cachel_we = n3231; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:165:27 */
  assign cacheh_we = n3237; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:166:16 */
  assign data_ram_addr_a = n2912; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:166:33 */
  assign data_ram_addr_b = n3028; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:167:16 */
  assign data_ram_di_a = n2924; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:167:31 */
  assign data_ram_di_b = di; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:169:16 */
  assign data_ram_we_a = n3026; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:169:31 */
  assign data_ram_we_b = n3033; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:170:16 */
  assign data_rom_addr = n2989; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:173:16 */
  assign bus_rd_cnt = n3325; // (signal)
  /*# build/core_local_sources/CX4_compat.vhd:188:22 */
  assign n101 = enable & ce;
  /*# build/core_local_sources/CX4_compat.vhd:188:33 */
  assign n102 = ~ss_busy;
  /*# build/core_local_sources/CX4_compat.vhd:188:29 */
  assign n103 = n101 & n102;
  /*# build/core_local_sources/CX4_compat.vhd:189:22 */
  assign n104 = en & cpu_run;
  /*# build/core_local_sources/CX4_compat.vhd:189:39 */
  assign n105 = ~cache_run;
  /*# build/core_local_sources/CX4_compat.vhd:189:34 */
  assign n106 = n104 & n105;
  /*# build/core_local_sources/CX4_compat.vhd:189:59 */
  assign n107 = ~dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:189:54 */
  assign n108 = n106 & n107;
  /*# build/core_local_sources/CX4_compat.vhd:189:77 */
  assign n109 = ~suspend;
  /*# build/core_local_sources/CX4_compat.vhd:189:72 */
  assign n110 = n108 & n109;
  /*# build/core_local_sources/CX4_compat.vhd:197:28 */
  assign n113 = ~mapper;
  /*# build/core_local_sources/CX4_compat.vhd:197:42 */
  assign n114 = addr[22]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:197:47 */
  assign n115 = ~n114;
  /*# build/core_local_sources/CX4_compat.vhd:197:34 */
  assign n116 = n115 & n113;
  /*# build/core_local_sources/CX4_compat.vhd:197:61 */
  assign n117 = addr[15:13]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:197:76 */
  assign n119 = n117 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:197:53 */
  assign n120 = n119 & n116;
  /*# build/core_local_sources/CX4_compat.vhd:198:47 */
  assign n121 = addr[22]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:198:52 */
  assign n122 = ~n121;
  /*# build/core_local_sources/CX4_compat.vhd:198:39 */
  assign n123 = n122 & mapper;
  /*# build/core_local_sources/CX4_compat.vhd:198:66 */
  assign n124 = addr[21:20]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:198:81 */
  assign n126 = $unsigned(n124) <= $unsigned(2'b10);
  /*# build/core_local_sources/CX4_compat.vhd:198:58 */
  assign n127 = n126 & n123;
  /*# build/core_local_sources/CX4_compat.vhd:198:97 */
  assign n128 = addr[15:13]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:198:112 */
  assign n130 = n128 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:198:89 */
  assign n131 = n130 & n127;
  /*# build/core_local_sources/CX4_compat.vhd:197:85 */
  assign n132 = n120 | n131;
  /*# build/core_local_sources/CX4_compat.vhd:199:32 */
  assign n133 = addr[12]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:199:37 */
  assign n134 = ~n133;
  /*# build/core_local_sources/CX4_compat.vhd:199:25 */
  assign n137 = n134 ? 1'b0 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:199:25 */
  assign n140 = n134 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:197:17 */
  assign n142 = n132 ? n137 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:197:17 */
  assign n145 = n132 ? n140 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:207:20 */
  assign n148 = ~wr_n;
  /*# build/core_local_sources/CX4_compat.vhd:207:29 */
  assign n149 = n148 & mmio_sel;
  /*# build/core_local_sources/CX4_compat.vhd:207:42 */
  assign n150 = n149 & sysclkf_ce;
  /*# build/core_local_sources/CX4_compat.vhd:208:21 */
  assign n151 = ~wr_n;
  /*# build/core_local_sources/CX4_compat.vhd:208:30 */
  assign n152 = n151 & ramio_sel;
  /*# build/core_local_sources/CX4_compat.vhd:208:44 */
  assign n153 = n152 & sysclkf_ce;
  /*# build/core_local_sources/CX4_compat.vhd:212:26 */
  assign n156 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:228:58 */
  assign n158 = addr[11:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:228:72 */
  assign n160 = n158 == 4'b1111;
  /*# build/core_local_sources/CX4_compat.vhd:228:50 */
  assign n161 = n160 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:229:48 */
  assign n162 = addr[7:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:229:61 */
  assign n164 = n162 == 4'b0100;
  /*# build/core_local_sources/CX4_compat.vhd:230:58 */
  assign n165 = addr[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:231:57 */
  assign n167 = n165 == 4'b0000;
  /*# build/core_local_sources/CX4_compat.vhd:233:57 */
  assign n169 = n165 == 4'b0001;
  /*# build/core_local_sources/CX4_compat.vhd:235:57 */
  assign n171 = n165 == 4'b0010;
  /*# build/core_local_sources/CX4_compat.vhd:237:57 */
  assign n173 = n165 == 4'b0011;
  /*# build/core_local_sources/CX4_compat.vhd:239:57 */
  assign n175 = n165 == 4'b0100;
  /*# build/core_local_sources/CX4_compat.vhd:241:57 */
  assign n177 = n165 == 4'b0101;
  /*# build/core_local_sources/CX4_compat.vhd:243:57 */
  assign n179 = n165 == 4'b0110;
  /*# build/core_local_sources/CX4_compat.vhd:245:57 */
  assign n181 = n165 == 4'b0111;
  /*# build/core_local_sources/CX4_compat.vhd:248:79 */
  assign n182 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:247:57 */
  assign n184 = n165 == 4'b1000;
  /*# build/core_local_sources/CX4_compat.vhd:249:57 */
  assign n186 = n165 == 4'b1001;
  /*# build/core_local_sources/CX4_compat.vhd:251:57 */
  assign n188 = n165 == 4'b1010;
  /*# build/core_local_sources/CX4_compat.vhd:253:57 */
  assign n190 = n165 == 4'b1011;
  /*# build/core_local_sources/CX4_compat.vhd:256:80 */
  assign n191 = di[1:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:255:57 */
  assign n193 = n165 == 4'b1100;
  /*# build/core_local_sources/CX4_compat.vhd:257:57 */
  assign n195 = n165 == 4'b1101;
  /*# build/core_local_sources/CX4_compat.vhd:260:92 */
  assign n196 = di[6:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:259:57 */
  assign n198 = n165 == 4'b1110;
  /*# build/core_local_sources/CX4_compat.vhd:261:57 */
  assign n200 = n165 == 4'b1111;
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  assign n201 = {n200, n198, n195, n193, n190, n188, n186, n184, n181, n179, n177, n175, n173, n171, n169, n167};
  /*# build/core_local_sources/CX4_compat.vhd:105:16 */
  assign n202 = dma_src[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n203 = n202;
      16'b0100000000000000: n203 = n202;
      16'b0010000000000000: n203 = n202;
      16'b0001000000000000: n203 = n202;
      16'b0000100000000000: n203 = n202;
      16'b0000010000000000: n203 = n202;
      16'b0000001000000000: n203 = n202;
      16'b0000000100000000: n203 = n202;
      16'b0000000010000000: n203 = n202;
      16'b0000000001000000: n203 = n202;
      16'b0000000000100000: n203 = n202;
      16'b0000000000010000: n203 = n202;
      16'b0000000000001000: n203 = n202;
      16'b0000000000000100: n203 = n202;
      16'b0000000000000010: n203 = n202;
      16'b0000000000000001: n203 = di;
      default: n203 = n202;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:105:16 */
  assign n204 = dma_src[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n205 = n204;
      16'b0100000000000000: n205 = n204;
      16'b0010000000000000: n205 = n204;
      16'b0001000000000000: n205 = n204;
      16'b0000100000000000: n205 = n204;
      16'b0000010000000000: n205 = n204;
      16'b0000001000000000: n205 = n204;
      16'b0000000100000000: n205 = n204;
      16'b0000000010000000: n205 = n204;
      16'b0000000001000000: n205 = n204;
      16'b0000000000100000: n205 = n204;
      16'b0000000000010000: n205 = n204;
      16'b0000000000001000: n205 = n204;
      16'b0000000000000100: n205 = n204;
      16'b0000000000000010: n205 = di;
      16'b0000000000000001: n205 = n204;
      default: n205 = n204;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:105:16 */
  assign n206 = dma_src[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n207 = n206;
      16'b0100000000000000: n207 = n206;
      16'b0010000000000000: n207 = n206;
      16'b0001000000000000: n207 = n206;
      16'b0000100000000000: n207 = n206;
      16'b0000010000000000: n207 = n206;
      16'b0000001000000000: n207 = n206;
      16'b0000000100000000: n207 = n206;
      16'b0000000010000000: n207 = n206;
      16'b0000000001000000: n207 = n206;
      16'b0000000000100000: n207 = n206;
      16'b0000000000010000: n207 = n206;
      16'b0000000000001000: n207 = n206;
      16'b0000000000000100: n207 = di;
      16'b0000000000000010: n207 = n206;
      16'b0000000000000001: n207 = n206;
      default: n207 = n206;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:106:16 */
  assign n208 = dma_dst[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n209 = n208;
      16'b0100000000000000: n209 = n208;
      16'b0010000000000000: n209 = n208;
      16'b0001000000000000: n209 = n208;
      16'b0000100000000000: n209 = n208;
      16'b0000010000000000: n209 = n208;
      16'b0000001000000000: n209 = n208;
      16'b0000000100000000: n209 = n208;
      16'b0000000010000000: n209 = n208;
      16'b0000000001000000: n209 = n208;
      16'b0000000000100000: n209 = di;
      16'b0000000000010000: n209 = n208;
      16'b0000000000001000: n209 = n208;
      16'b0000000000000100: n209 = n208;
      16'b0000000000000010: n209 = n208;
      16'b0000000000000001: n209 = n208;
      default: n209 = n208;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:106:16 */
  assign n210 = dma_dst[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n211 = n210;
      16'b0100000000000000: n211 = n210;
      16'b0010000000000000: n211 = n210;
      16'b0001000000000000: n211 = n210;
      16'b0000100000000000: n211 = n210;
      16'b0000010000000000: n211 = n210;
      16'b0000001000000000: n211 = n210;
      16'b0000000100000000: n211 = n210;
      16'b0000000010000000: n211 = n210;
      16'b0000000001000000: n211 = di;
      16'b0000000000100000: n211 = n210;
      16'b0000000000010000: n211 = n210;
      16'b0000000000001000: n211 = n210;
      16'b0000000000000100: n211 = n210;
      16'b0000000000000010: n211 = n210;
      16'b0000000000000001: n211 = n210;
      default: n211 = n210;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:106:16 */
  assign n212 = dma_dst[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n213 = n212;
      16'b0100000000000000: n213 = n212;
      16'b0010000000000000: n213 = n212;
      16'b0001000000000000: n213 = n212;
      16'b0000100000000000: n213 = n212;
      16'b0000010000000000: n213 = n212;
      16'b0000001000000000: n213 = n212;
      16'b0000000100000000: n213 = n212;
      16'b0000000010000000: n213 = di;
      16'b0000000001000000: n213 = n212;
      16'b0000000000100000: n213 = n212;
      16'b0000000000010000: n213 = n212;
      16'b0000000000001000: n213 = n212;
      16'b0000000000000100: n213 = n212;
      16'b0000000000000010: n213 = n212;
      16'b0000000000000001: n213 = n212;
      default: n213 = n212;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:107:16 */
  assign n214 = dma_len[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n215 = n214;
      16'b0100000000000000: n215 = n214;
      16'b0010000000000000: n215 = n214;
      16'b0001000000000000: n215 = n214;
      16'b0000100000000000: n215 = n214;
      16'b0000010000000000: n215 = n214;
      16'b0000001000000000: n215 = n214;
      16'b0000000100000000: n215 = n214;
      16'b0000000010000000: n215 = n214;
      16'b0000000001000000: n215 = n214;
      16'b0000000000100000: n215 = n214;
      16'b0000000000010000: n215 = n214;
      16'b0000000000001000: n215 = di;
      16'b0000000000000100: n215 = n214;
      16'b0000000000000010: n215 = n214;
      16'b0000000000000001: n215 = n214;
      default: n215 = n214;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:107:16 */
  assign n216 = dma_len[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n217 = n216;
      16'b0100000000000000: n217 = n216;
      16'b0010000000000000: n217 = n216;
      16'b0001000000000000: n217 = n216;
      16'b0000100000000000: n217 = n216;
      16'b0000010000000000: n217 = n216;
      16'b0000001000000000: n217 = n216;
      16'b0000000100000000: n217 = n216;
      16'b0000000010000000: n217 = n216;
      16'b0000000001000000: n217 = n216;
      16'b0000000000100000: n217 = n216;
      16'b0000000000010000: n217 = di;
      16'b0000000000001000: n217 = n216;
      16'b0000000000000100: n217 = n216;
      16'b0000000000000010: n217 = n216;
      16'b0000000000000001: n217 = n216;
      default: n217 = n216;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:108:16 */
  assign n218 = rom_base[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n219 = n218;
      16'b0100000000000000: n219 = n218;
      16'b0010000000000000: n219 = n218;
      16'b0001000000000000: n219 = n218;
      16'b0000100000000000: n219 = n218;
      16'b0000010000000000: n219 = n218;
      16'b0000001000000000: n219 = di;
      16'b0000000100000000: n219 = n218;
      16'b0000000010000000: n219 = n218;
      16'b0000000001000000: n219 = n218;
      16'b0000000000100000: n219 = n218;
      16'b0000000000010000: n219 = n218;
      16'b0000000000001000: n219 = n218;
      16'b0000000000000100: n219 = n218;
      16'b0000000000000010: n219 = n218;
      16'b0000000000000001: n219 = n218;
      default: n219 = n218;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:108:16 */
  assign n220 = rom_base[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n221 = n220;
      16'b0100000000000000: n221 = n220;
      16'b0010000000000000: n221 = n220;
      16'b0001000000000000: n221 = n220;
      16'b0000100000000000: n221 = n220;
      16'b0000010000000000: n221 = di;
      16'b0000001000000000: n221 = n220;
      16'b0000000100000000: n221 = n220;
      16'b0000000010000000: n221 = n220;
      16'b0000000001000000: n221 = n220;
      16'b0000000000100000: n221 = n220;
      16'b0000000000010000: n221 = n220;
      16'b0000000000001000: n221 = n220;
      16'b0000000000000100: n221 = n220;
      16'b0000000000000010: n221 = n220;
      16'b0000000000000001: n221 = n220;
      default: n221 = n220;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:108:16 */
  assign n222 = rom_base[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n223 = n222;
      16'b0100000000000000: n223 = n222;
      16'b0010000000000000: n223 = n222;
      16'b0001000000000000: n223 = n222;
      16'b0000100000000000: n223 = di;
      16'b0000010000000000: n223 = n222;
      16'b0000001000000000: n223 = n222;
      16'b0000000100000000: n223 = n222;
      16'b0000000010000000: n223 = n222;
      16'b0000000001000000: n223 = n222;
      16'b0000000000100000: n223 = n222;
      16'b0000000000010000: n223 = n222;
      16'b0000000000001000: n223 = n222;
      16'b0000000000000100: n223 = n222;
      16'b0000000000000010: n223 = n222;
      16'b0000000000000001: n223 = n222;
      default: n223 = n222;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:109:16 */
  assign n224 = rom_page[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n225 = n224;
      16'b0100000000000000: n225 = n224;
      16'b0010000000000000: n225 = di;
      16'b0001000000000000: n225 = n224;
      16'b0000100000000000: n225 = n224;
      16'b0000010000000000: n225 = n224;
      16'b0000001000000000: n225 = n224;
      16'b0000000100000000: n225 = n224;
      16'b0000000010000000: n225 = n224;
      16'b0000000001000000: n225 = n224;
      16'b0000000000100000: n225 = n224;
      16'b0000000000010000: n225 = n224;
      16'b0000000000001000: n225 = n224;
      16'b0000000000000100: n225 = n224;
      16'b0000000000000010: n225 = n224;
      16'b0000000000000001: n225 = n224;
      default: n225 = n224;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:109:16 */
  assign n226 = rom_page[14:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n227 = n226;
      16'b0100000000000000: n227 = n196;
      16'b0010000000000000: n227 = n226;
      16'b0001000000000000: n227 = n226;
      16'b0000100000000000: n227 = n226;
      16'b0000010000000000: n227 = n226;
      16'b0000001000000000: n227 = n226;
      16'b0000000100000000: n227 = n226;
      16'b0000000010000000: n227 = n226;
      16'b0000000001000000: n227 = n226;
      16'b0000000000100000: n227 = n226;
      16'b0000000000010000: n227 = n226;
      16'b0000000000001000: n227 = n226;
      16'b0000000000000100: n227 = n226;
      16'b0000000000000010: n227 = n226;
      16'b0000000000000001: n227 = n226;
      default: n227 = n226;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n228 = page_sel;
      16'b0100000000000000: n228 = page_sel;
      16'b0010000000000000: n228 = page_sel;
      16'b0001000000000000: n228 = page_sel;
      16'b0000100000000000: n228 = page_sel;
      16'b0000010000000000: n228 = page_sel;
      16'b0000001000000000: n228 = page_sel;
      16'b0000000100000000: n228 = n182;
      16'b0000000010000000: n228 = page_sel;
      16'b0000000001000000: n228 = page_sel;
      16'b0000000000100000: n228 = page_sel;
      16'b0000000000010000: n228 = page_sel;
      16'b0000000000001000: n228 = page_sel;
      16'b0000000000000100: n228 = page_sel;
      16'b0000000000000010: n228 = page_sel;
      16'b0000000000000001: n228 = page_sel;
      default: n228 = page_sel;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:230:49 */
  always @*
    case (n201)
      16'b1000000000000000: n229 = page_lock;
      16'b0100000000000000: n229 = page_lock;
      16'b0010000000000000: n229 = page_lock;
      16'b0001000000000000: n229 = n191;
      16'b0000100000000000: n229 = page_lock;
      16'b0000010000000000: n229 = page_lock;
      16'b0000001000000000: n229 = page_lock;
      16'b0000000100000000: n229 = page_lock;
      16'b0000000010000000: n229 = page_lock;
      16'b0000000001000000: n229 = page_lock;
      16'b0000000000100000: n229 = page_lock;
      16'b0000000000010000: n229 = page_lock;
      16'b0000000000001000: n229 = page_lock;
      16'b0000000000000100: n229 = page_lock;
      16'b0000000000000010: n229 = page_lock;
      16'b0000000000000001: n229 = page_lock;
      default: n229 = page_lock;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:265:51 */
  assign n230 = addr[7:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:265:64 */
  assign n232 = n230 == 4'b0101;
  /*# build/core_local_sources/CX4_compat.vhd:266:58 */
  assign n233 = addr[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:268:74 */
  assign n234 = di[6:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:269:74 */
  assign n235 = di[2:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:267:57 */
  assign n237 = n233 == 4'b0000;
  /*# build/core_local_sources/CX4_compat.vhd:271:81 */
  assign n238 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:271:75 */
  assign n239 = ~n238;
  /*# build/core_local_sources/CX4_compat.vhd:270:57 */
  assign n241 = n233 == 4'b0001;
  /*# build/core_local_sources/CX4_compat.vhd:273:79 */
  assign n242 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:272:57 */
  assign n244 = n233 == 4'b0010;
  /*# build/core_local_sources/CX4_compat.vhd:274:57 */
  assign n246 = n233 == 4'b0101;
  /*# build/core_local_sources/CX4_compat.vhd:276:57 */
  assign n248 = n233 == 4'b1101;
  /*# build/core_local_sources/CX4_compat.vhd:266:49 */
  assign n249 = {n248, n246, n244, n241, n237};
  /*# build/core_local_sources/CX4_compat.vhd:266:49 */
  always @*
    case (n249)
      5'b10000: n250 = ws1;
      5'b01000: n250 = ws1;
      5'b00100: n250 = ws1;
      5'b00010: n250 = ws1;
      5'b00001: n250 = n234;
      default: n250 = ws1;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:266:49 */
  always @*
    case (n249)
      5'b10000: n251 = ws2;
      5'b01000: n251 = ws2;
      5'b00100: n251 = ws2;
      5'b00010: n251 = ws2;
      5'b00001: n251 = n235;
      default: n251 = ws2;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:266:49 */
  always @*
    case (n249)
      5'b10000: n252 = rom_mode;
      5'b01000: n252 = rom_mode;
      5'b00100: n252 = n242;
      5'b00010: n252 = rom_mode;
      5'b00001: n252 = rom_mode;
      default: n252 = rom_mode;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:266:49 */
  always @*
    case (n249)
      5'b10000: n255 = 1'b0;
      5'b01000: n255 = 1'b1;
      5'b00100: n255 = suspend;
      5'b00010: n255 = suspend;
      5'b00001: n255 = suspend;
      default: n255 = suspend;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:266:49 */
  always @*
    case (n249)
      5'b10000: n256 = irq_en;
      5'b01000: n256 = irq_en;
      5'b00100: n256 = irq_en;
      5'b00010: n256 = n239;
      5'b00001: n256 = irq_en;
      default: n256 = irq_en;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:280:51 */
  assign n257 = addr[7:5]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:280:64 */
  assign n259 = n257 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:281:81 */
  assign n260 = addr[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:57 */
  assign n263 = 5'b11111 - n260;
  /*# build/core_local_sources/CX4_compat.vhd:280:41 */
  assign n266 = n259 ? n3460 : vec_mem;
  /*# build/core_local_sources/CX4_compat.vhd:265:41 */
  assign n267 = n232 ? vec_mem : n266;
  /*# build/core_local_sources/CX4_compat.vhd:265:41 */
  assign n268 = n232 ? n250 : ws1;
  /*# build/core_local_sources/CX4_compat.vhd:265:41 */
  assign n269 = n232 ? n251 : ws2;
  /*# build/core_local_sources/CX4_compat.vhd:265:41 */
  assign n270 = n232 ? n252 : rom_mode;
  /*# build/core_local_sources/CX4_compat.vhd:265:41 */
  assign n271 = n232 ? n255 : suspend;
  /*# build/core_local_sources/CX4_compat.vhd:265:41 */
  assign n272 = n232 ? n256 : irq_en;
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n273 = {n207, n205, n203};
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n275 = {n213, n211, n209};
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n276 = n305 ? n275 : dma_dst;
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n277 = {n217, n215};
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n279 = {n223, n221, n219};
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n281 = {n227, n225};
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n283 = n164 ? vec_mem : n267;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n284 = n310 ? n228 : page_sel;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n285 = n311 ? n229 : page_lock;
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n286 = n164 ? ws1 : n268;
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n287 = n164 ? ws2 : n269;
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n288 = n164 ? rom_mode : n270;
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n289 = n164 ? suspend : n271;
  /*# build/core_local_sources/CX4_compat.vhd:229:41 */
  assign n290 = n164 ? irq_en : n272;
  /*# build/core_local_sources/CX4_compat.vhd:228:33 */
  assign n291 = n164 & n161;
  /*# build/core_local_sources/CX4_compat.vhd:228:33 */
  assign n292 = n164 & n161;
  /*# build/core_local_sources/CX4_compat.vhd:228:33 */
  assign n293 = n164 & n161;
  /*# build/core_local_sources/CX4_compat.vhd:228:33 */
  assign n294 = n164 & n161;
  /*# build/core_local_sources/CX4_compat.vhd:228:33 */
  assign n295 = n164 & n161;
  /*# build/core_local_sources/CX4_compat.vhd:228:33 */
  assign n297 = n164 & n161;
  /*# build/core_local_sources/CX4_compat.vhd:228:33 */
  assign n298 = n164 & n161;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n303 = n316 ? n290 : irq_en;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n304 = n291 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n305 = n292 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n306 = n293 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n307 = n294 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n308 = n295 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n309 = n161 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n310 = n297 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n311 = n298 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n312 = n161 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n313 = n161 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n314 = n161 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n315 = n161 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:227:25 */
  assign n316 = n161 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:288:42 */
  assign n317 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:290:63 */
  assign n318 = di[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:291:63 */
  assign n319 = di[6]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:289:41 */
  assign n321 = n317 == 8'b00000101;
  /*# build/core_local_sources/CX4_compat.vhd:292:82 */
  assign n322 = di[4:3]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:292:41 */
  assign n324 = n317 == 8'b00000110;
  /*# build/core_local_sources/CX4_compat.vhd:293:41 */
  assign n326 = n317 == 8'b00001000;
  /*# build/core_local_sources/CX4_compat.vhd:288:33 */
  assign n327 = {n326, n324, n321};
  /*# build/core_local_sources/CX4_compat.vhd:106:16 */
  assign n328 = n276[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:288:33 */
  always @*
    case (n327)
      3'b100: n329 = di;
      3'b010: n329 = n328;
      3'b001: n329 = n328;
      default: n329 = n328;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:288:33 */
  always @*
    case (n327)
      3'b100: n330 = n284;
      3'b010: n330 = n284;
      3'b001: n330 = n319;
      default: n330 = n284;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:288:33 */
  always @*
    case (n327)
      3'b100: n331 = n285;
      3'b010: n331 = n322;
      3'b001: n331 = n285;
      default: n331 = n285;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:288:33 */
  always @*
    case (n327)
      3'b100: n332 = n303;
      3'b010: n332 = n303;
      3'b001: n332 = n318;
      default: n332 = n303;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:106:16 */
  assign n333 = n276[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:287:25 */
  assign n334 = ss_wr ? n329 : n333;
  /*# build/core_local_sources/CX4_compat.vhd:106:16 */
  assign n335 = n276[15:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:287:25 */
  assign n336 = ss_wr ? n330 : n284;
  /*# build/core_local_sources/CX4_compat.vhd:287:25 */
  assign n337 = ss_wr ? n331 : n285;
  /*# build/core_local_sources/CX4_compat.vhd:287:25 */
  assign n338 = ss_wr ? n332 : n303;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n340 = {n334, n335};
  /*# build/core_local_sources/CX4_compat.vhd:300:25 */
  assign n380 = cpu_run | cache_run;
  /*# build/core_local_sources/CX4_compat.vhd:300:38 */
  assign n381 = n380 | dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:301:20 */
  assign n382 = ~busy;
  /*# build/core_local_sources/CX4_compat.vhd:308:32 */
  assign n385 = addr[11:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:308:46 */
  assign n387 = n385 == 4'b1111;
  /*# build/core_local_sources/CX4_compat.vhd:309:40 */
  assign n388 = addr[7:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:309:53 */
  assign n390 = n388 == 4'b0100;
  /*# build/core_local_sources/CX4_compat.vhd:310:50 */
  assign n391 = addr[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:312:70 */
  assign n392 = dma_src[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:311:49 */
  assign n394 = n391 == 4'b0000;
  /*# build/core_local_sources/CX4_compat.vhd:314:70 */
  assign n395 = dma_src[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:313:49 */
  assign n397 = n391 == 4'b0001;
  /*# build/core_local_sources/CX4_compat.vhd:316:70 */
  assign n398 = dma_src[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:315:49 */
  assign n400 = n391 == 4'b0010;
  /*# build/core_local_sources/CX4_compat.vhd:318:70 */
  assign n401 = dma_len[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:317:49 */
  assign n403 = n391 == 4'b0011;
  /*# build/core_local_sources/CX4_compat.vhd:320:70 */
  assign n404 = dma_len[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:319:49 */
  assign n406 = n391 == 4'b0100;
  /*# build/core_local_sources/CX4_compat.vhd:322:70 */
  assign n407 = dma_dst[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:321:49 */
  assign n409 = n391 == 4'b0101;
  /*# build/core_local_sources/CX4_compat.vhd:324:70 */
  assign n410 = dma_dst[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:323:49 */
  assign n412 = n391 == 4'b0110;
  /*# build/core_local_sources/CX4_compat.vhd:326:70 */
  assign n413 = dma_dst[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:325:49 */
  assign n415 = n391 == 4'b0111;
  /*# build/core_local_sources/CX4_compat.vhd:328:73 */
  assign n417 = {7'b0000000, page_sel};
  /*# build/core_local_sources/CX4_compat.vhd:327:49 */
  assign n419 = n391 == 4'b1000;
  /*# build/core_local_sources/CX4_compat.vhd:330:71 */
  assign n420 = rom_base[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:329:49 */
  assign n422 = n391 == 4'b1001;
  /*# build/core_local_sources/CX4_compat.vhd:332:71 */
  assign n423 = rom_base[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:331:49 */
  assign n425 = n391 == 4'b1010;
  /*# build/core_local_sources/CX4_compat.vhd:334:71 */
  assign n426 = rom_base[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:333:49 */
  assign n428 = n391 == 4'b1011;
  /*# build/core_local_sources/CX4_compat.vhd:336:72 */
  assign n430 = {6'b000000, page_lock};
  /*# build/core_local_sources/CX4_compat.vhd:335:49 */
  assign n432 = n391 == 4'b1100;
  /*# build/core_local_sources/CX4_compat.vhd:338:71 */
  assign n433 = rom_page[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:337:49 */
  assign n435 = n391 == 4'b1101;
  /*# build/core_local_sources/CX4_compat.vhd:340:77 */
  assign n436 = rom_page[14:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:340:67 */
  assign n438 = {1'b0, n436};
  /*# build/core_local_sources/CX4_compat.vhd:339:49 */
  assign n440 = n391 == 4'b1110;
  /*# build/core_local_sources/CX4_compat.vhd:341:49 */
  assign n442 = n391 == 4'b1111;
  /*# build/core_local_sources/CX4_compat.vhd:310:41 */
  assign n443 = {n442, n440, n435, n432, n428, n425, n422, n419, n415, n412, n409, n406, n403, n400, n397, n394};
  /*# build/core_local_sources/CX4_compat.vhd:310:41 */
  always @*
    case (n443)
      16'b1000000000000000: n445 = 8'b00000000;
      16'b0100000000000000: n445 = n438;
      16'b0010000000000000: n445 = n433;
      16'b0001000000000000: n445 = n430;
      16'b0000100000000000: n445 = n426;
      16'b0000010000000000: n445 = n423;
      16'b0000001000000000: n445 = n420;
      16'b0000000100000000: n445 = n417;
      16'b0000000010000000: n445 = n413;
      16'b0000000001000000: n445 = n410;
      16'b0000000000100000: n445 = n407;
      16'b0000000000010000: n445 = n404;
      16'b0000000000001000: n445 = n401;
      16'b0000000000000100: n445 = n398;
      16'b0000000000000010: n445 = n395;
      16'b0000000000000001: n445 = n392;
      default: n445 = 8'b00000000;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:345:43 */
  assign n446 = addr[7:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:345:56 */
  assign n448 = n446 == 4'b0101;
  /*# build/core_local_sources/CX4_compat.vhd:346:50 */
  assign n449 = addr[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:348:67 */
  assign n451 = {1'b0, ws1};
  /*# build/core_local_sources/CX4_compat.vhd:348:73 */
  assign n453 = {n451, 1'b0};
  /*# build/core_local_sources/CX4_compat.vhd:348:79 */
  assign n454 = {n453, ws2};
  /*# build/core_local_sources/CX4_compat.vhd:347:49 */
  assign n456 = n449 == 4'b0000;
  /*# build/core_local_sources/CX4_compat.vhd:350:75 */
  assign n457 = ~irq_en;
  /*# build/core_local_sources/CX4_compat.vhd:350:73 */
  assign n459 = {7'b0000000, n457};
  /*# build/core_local_sources/CX4_compat.vhd:349:49 */
  assign n461 = n449 == 4'b0001;
  /*# build/core_local_sources/CX4_compat.vhd:352:73 */
  assign n463 = {7'b0000000, rom_mode};
  /*# build/core_local_sources/CX4_compat.vhd:351:49 */
  assign n465 = n449 == 4'b0010;
  /*# build/core_local_sources/CX4_compat.vhd:354:75 */
  assign n466 = rom_access | sram_access;
  /*# build/core_local_sources/CX4_compat.vhd:354:91 */
  assign n467 = {n466, busy};
  /*# build/core_local_sources/CX4_compat.vhd:354:98 */
  assign n469 = {n467, 4'b0000};
  /*# build/core_local_sources/CX4_compat.vhd:354:107 */
  assign n470 = {n469, irq_flag};
  /*# build/core_local_sources/CX4_compat.vhd:354:118 */
  assign n471 = {n470, suspend};
  /*# build/core_local_sources/CX4_compat.vhd:353:49 */
  assign n473 = n449 == 4'b1110;
  /*# build/core_local_sources/CX4_compat.vhd:346:41 */
  assign n474 = {n473, n465, n461, n456};
  /*# build/core_local_sources/CX4_compat.vhd:346:41 */
  always @*
    case (n474)
      4'b1000: n476 = n471;
      4'b0100: n476 = n463;
      4'b0010: n476 = n459;
      4'b0001: n476 = n454;
      default: n476 = 8'b00000000;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:357:43 */
  assign n477 = addr[7:5]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:357:56 */
  assign n479 = n477 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:358:79 */
  assign n480 = addr[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:358:55 */
  assign n483 = 5'b11111 - n480;
  /*# build/core_local_sources/CX4_compat.vhd:359:43 */
  assign n486 = addr[7:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:359:56 */
  assign n488 = $unsigned(n486) >= $unsigned(4'b1000);
  /*# build/core_local_sources/CX4_compat.vhd:359:72 */
  assign n489 = addr[7:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:359:85 */
  assign n491 = $unsigned(n489) <= $unsigned(4'b1010);
  /*# build/core_local_sources/CX4_compat.vhd:359:64 */
  assign n492 = n491 & n488;
  /*# build/core_local_sources/CX4_compat.vhd:360:50 */
  assign n493 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:361:75 */
  assign n494 = gpr[367:360]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:361:49 */
  assign n496 = n493 == 8'b10000000;
  /*# build/core_local_sources/CX4_compat.vhd:362:75 */
  assign n497 = gpr[375:368]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:362:49 */
  assign n499 = n493 == 8'b10000001;
  /*# build/core_local_sources/CX4_compat.vhd:363:75 */
  assign n500 = gpr[383:376]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:363:49 */
  assign n502 = n493 == 8'b10000010;
  /*# build/core_local_sources/CX4_compat.vhd:364:75 */
  assign n503 = gpr[343:336]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:364:49 */
  assign n505 = n493 == 8'b10000011;
  /*# build/core_local_sources/CX4_compat.vhd:365:75 */
  assign n506 = gpr[351:344]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:365:49 */
  assign n508 = n493 == 8'b10000100;
  /*# build/core_local_sources/CX4_compat.vhd:366:75 */
  assign n509 = gpr[359:352]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:366:49 */
  assign n511 = n493 == 8'b10000101;
  /*# build/core_local_sources/CX4_compat.vhd:367:75 */
  assign n512 = gpr[319:312]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:367:49 */
  assign n514 = n493 == 8'b10000110;
  /*# build/core_local_sources/CX4_compat.vhd:368:75 */
  assign n515 = gpr[327:320]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:368:49 */
  assign n517 = n493 == 8'b10000111;
  /*# build/core_local_sources/CX4_compat.vhd:369:75 */
  assign n518 = gpr[335:328]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:369:49 */
  assign n520 = n493 == 8'b10001000;
  /*# build/core_local_sources/CX4_compat.vhd:370:75 */
  assign n521 = gpr[295:288]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:370:49 */
  assign n523 = n493 == 8'b10001001;
  /*# build/core_local_sources/CX4_compat.vhd:371:75 */
  assign n524 = gpr[303:296]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:371:49 */
  assign n526 = n493 == 8'b10001010;
  /*# build/core_local_sources/CX4_compat.vhd:372:75 */
  assign n527 = gpr[311:304]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:372:49 */
  assign n529 = n493 == 8'b10001011;
  /*# build/core_local_sources/CX4_compat.vhd:373:75 */
  assign n530 = gpr[271:264]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:373:49 */
  assign n532 = n493 == 8'b10001100;
  /*# build/core_local_sources/CX4_compat.vhd:374:75 */
  assign n533 = gpr[279:272]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:374:49 */
  assign n535 = n493 == 8'b10001101;
  /*# build/core_local_sources/CX4_compat.vhd:375:75 */
  assign n536 = gpr[287:280]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:375:49 */
  assign n538 = n493 == 8'b10001110;
  /*# build/core_local_sources/CX4_compat.vhd:376:75 */
  assign n539 = gpr[247:240]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:376:49 */
  assign n541 = n493 == 8'b10001111;
  /*# build/core_local_sources/CX4_compat.vhd:377:75 */
  assign n542 = gpr[255:248]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:377:49 */
  assign n544 = n493 == 8'b10010000;
  /*# build/core_local_sources/CX4_compat.vhd:378:75 */
  assign n545 = gpr[263:256]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:378:49 */
  assign n547 = n493 == 8'b10010001;
  /*# build/core_local_sources/CX4_compat.vhd:379:75 */
  assign n548 = gpr[223:216]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:379:49 */
  assign n550 = n493 == 8'b10010010;
  /*# build/core_local_sources/CX4_compat.vhd:380:75 */
  assign n551 = gpr[231:224]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:380:49 */
  assign n553 = n493 == 8'b10010011;
  /*# build/core_local_sources/CX4_compat.vhd:381:75 */
  assign n554 = gpr[239:232]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:381:49 */
  assign n556 = n493 == 8'b10010100;
  /*# build/core_local_sources/CX4_compat.vhd:382:75 */
  assign n557 = gpr[199:192]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:382:49 */
  assign n559 = n493 == 8'b10010101;
  /*# build/core_local_sources/CX4_compat.vhd:383:75 */
  assign n560 = gpr[207:200]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:383:49 */
  assign n562 = n493 == 8'b10010110;
  /*# build/core_local_sources/CX4_compat.vhd:384:75 */
  assign n563 = gpr[215:208]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:384:49 */
  assign n565 = n493 == 8'b10010111;
  /*# build/core_local_sources/CX4_compat.vhd:385:75 */
  assign n566 = gpr[175:168]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:385:49 */
  assign n568 = n493 == 8'b10011000;
  /*# build/core_local_sources/CX4_compat.vhd:386:75 */
  assign n569 = gpr[183:176]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:386:49 */
  assign n571 = n493 == 8'b10011001;
  /*# build/core_local_sources/CX4_compat.vhd:387:75 */
  assign n572 = gpr[191:184]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:387:49 */
  assign n574 = n493 == 8'b10011010;
  /*# build/core_local_sources/CX4_compat.vhd:388:75 */
  assign n575 = gpr[151:144]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:388:49 */
  assign n577 = n493 == 8'b10011011;
  /*# build/core_local_sources/CX4_compat.vhd:389:75 */
  assign n578 = gpr[159:152]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:389:49 */
  assign n580 = n493 == 8'b10011100;
  /*# build/core_local_sources/CX4_compat.vhd:390:75 */
  assign n581 = gpr[167:160]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:390:49 */
  assign n583 = n493 == 8'b10011101;
  /*# build/core_local_sources/CX4_compat.vhd:391:76 */
  assign n584 = gpr[127:120]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:391:49 */
  assign n586 = n493 == 8'b10011110;
  /*# build/core_local_sources/CX4_compat.vhd:392:76 */
  assign n587 = gpr[135:128]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:392:49 */
  assign n589 = n493 == 8'b10011111;
  /*# build/core_local_sources/CX4_compat.vhd:393:76 */
  assign n590 = gpr[143:136]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:393:49 */
  assign n592 = n493 == 8'b10100000;
  /*# build/core_local_sources/CX4_compat.vhd:394:76 */
  assign n593 = gpr[103:96]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:394:49 */
  assign n595 = n493 == 8'b10100001;
  /*# build/core_local_sources/CX4_compat.vhd:395:76 */
  assign n596 = gpr[111:104]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:395:49 */
  assign n598 = n493 == 8'b10100010;
  /*# build/core_local_sources/CX4_compat.vhd:396:76 */
  assign n599 = gpr[119:112]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:396:49 */
  assign n601 = n493 == 8'b10100011;
  /*# build/core_local_sources/CX4_compat.vhd:397:76 */
  assign n602 = gpr[79:72]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:397:49 */
  assign n604 = n493 == 8'b10100100;
  /*# build/core_local_sources/CX4_compat.vhd:398:76 */
  assign n605 = gpr[87:80]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:398:49 */
  assign n607 = n493 == 8'b10100101;
  /*# build/core_local_sources/CX4_compat.vhd:399:76 */
  assign n608 = gpr[95:88]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:399:49 */
  assign n610 = n493 == 8'b10100110;
  /*# build/core_local_sources/CX4_compat.vhd:400:76 */
  assign n611 = gpr[55:48]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:400:49 */
  assign n613 = n493 == 8'b10100111;
  /*# build/core_local_sources/CX4_compat.vhd:401:76 */
  assign n614 = gpr[63:56]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:401:49 */
  assign n616 = n493 == 8'b10101000;
  /*# build/core_local_sources/CX4_compat.vhd:402:76 */
  assign n617 = gpr[71:64]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:402:49 */
  assign n619 = n493 == 8'b10101001;
  /*# build/core_local_sources/CX4_compat.vhd:403:76 */
  assign n620 = gpr[31:24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:403:49 */
  assign n622 = n493 == 8'b10101010;
  /*# build/core_local_sources/CX4_compat.vhd:404:76 */
  assign n623 = gpr[39:32]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:404:49 */
  assign n625 = n493 == 8'b10101011;
  /*# build/core_local_sources/CX4_compat.vhd:405:76 */
  assign n626 = gpr[47:40]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:405:49 */
  assign n628 = n493 == 8'b10101100;
  /*# build/core_local_sources/CX4_compat.vhd:406:76 */
  assign n629 = gpr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:406:49 */
  assign n631 = n493 == 8'b10101101;
  /*# build/core_local_sources/CX4_compat.vhd:407:76 */
  assign n632 = gpr[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:407:49 */
  assign n634 = n493 == 8'b10101110;
  /*# build/core_local_sources/CX4_compat.vhd:408:76 */
  assign n635 = gpr[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:408:49 */
  assign n637 = n493 == 8'b10101111;
  /*# build/core_local_sources/CX4_compat.vhd:360:41 */
  assign n638 = {n637, n634, n631, n628, n625, n622, n619, n616, n613, n610, n607, n604, n601, n598, n595, n592, n589, n586, n583, n580, n577, n574, n571, n568, n565, n562, n559, n556, n553, n550, n547, n544, n541, n538, n535, n532, n529, n526, n523, n520, n517, n514, n511, n508, n505, n502, n499, n496};
  /*# build/core_local_sources/CX4_compat.vhd:360:41 */
  always @*
    case (n638)
      48'b100000000000000000000000000000000000000000000000: n640 = n635;
      48'b010000000000000000000000000000000000000000000000: n640 = n632;
      48'b001000000000000000000000000000000000000000000000: n640 = n629;
      48'b000100000000000000000000000000000000000000000000: n640 = n626;
      48'b000010000000000000000000000000000000000000000000: n640 = n623;
      48'b000001000000000000000000000000000000000000000000: n640 = n620;
      48'b000000100000000000000000000000000000000000000000: n640 = n617;
      48'b000000010000000000000000000000000000000000000000: n640 = n614;
      48'b000000001000000000000000000000000000000000000000: n640 = n611;
      48'b000000000100000000000000000000000000000000000000: n640 = n608;
      48'b000000000010000000000000000000000000000000000000: n640 = n605;
      48'b000000000001000000000000000000000000000000000000: n640 = n602;
      48'b000000000000100000000000000000000000000000000000: n640 = n599;
      48'b000000000000010000000000000000000000000000000000: n640 = n596;
      48'b000000000000001000000000000000000000000000000000: n640 = n593;
      48'b000000000000000100000000000000000000000000000000: n640 = n590;
      48'b000000000000000010000000000000000000000000000000: n640 = n587;
      48'b000000000000000001000000000000000000000000000000: n640 = n584;
      48'b000000000000000000100000000000000000000000000000: n640 = n581;
      48'b000000000000000000010000000000000000000000000000: n640 = n578;
      48'b000000000000000000001000000000000000000000000000: n640 = n575;
      48'b000000000000000000000100000000000000000000000000: n640 = n572;
      48'b000000000000000000000010000000000000000000000000: n640 = n569;
      48'b000000000000000000000001000000000000000000000000: n640 = n566;
      48'b000000000000000000000000100000000000000000000000: n640 = n563;
      48'b000000000000000000000000010000000000000000000000: n640 = n560;
      48'b000000000000000000000000001000000000000000000000: n640 = n557;
      48'b000000000000000000000000000100000000000000000000: n640 = n554;
      48'b000000000000000000000000000010000000000000000000: n640 = n551;
      48'b000000000000000000000000000001000000000000000000: n640 = n548;
      48'b000000000000000000000000000000100000000000000000: n640 = n545;
      48'b000000000000000000000000000000010000000000000000: n640 = n542;
      48'b000000000000000000000000000000001000000000000000: n640 = n539;
      48'b000000000000000000000000000000000100000000000000: n640 = n536;
      48'b000000000000000000000000000000000010000000000000: n640 = n533;
      48'b000000000000000000000000000000000001000000000000: n640 = n530;
      48'b000000000000000000000000000000000000100000000000: n640 = n527;
      48'b000000000000000000000000000000000000010000000000: n640 = n524;
      48'b000000000000000000000000000000000000001000000000: n640 = n521;
      48'b000000000000000000000000000000000000000100000000: n640 = n518;
      48'b000000000000000000000000000000000000000010000000: n640 = n515;
      48'b000000000000000000000000000000000000000001000000: n640 = n512;
      48'b000000000000000000000000000000000000000000100000: n640 = n509;
      48'b000000000000000000000000000000000000000000010000: n640 = n506;
      48'b000000000000000000000000000000000000000000001000: n640 = n503;
      48'b000000000000000000000000000000000000000000000100: n640 = n500;
      48'b000000000000000000000000000000000000000000000010: n640 = n497;
      48'b000000000000000000000000000000000000000000000001: n640 = n494;
      default: n640 = 8'b00000000;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:359:33 */
  assign n642 = n492 ? n640 : 8'b00000000;
  /*# build/core_local_sources/CX4_compat.vhd:357:33 */
  assign n643 = n479 ? n3461 : n642;
  /*# build/core_local_sources/CX4_compat.vhd:345:33 */
  assign n644 = n448 ? n476 : n643;
  /*# build/core_local_sources/CX4_compat.vhd:309:33 */
  assign n645 = n390 ? n445 : n644;
  /*# build/core_local_sources/CX4_compat.vhd:308:25 */
  assign n647 = n387 ? n645 : 8'b00000000;
  /*# build/core_local_sources/CX4_compat.vhd:415:27 */
  assign n648 = addr[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:415:42 */
  assign n650 = n648 == 8'b00000000;
  /*# build/core_local_sources/CX4_compat.vhd:415:58 */
  assign n651 = addr[15:5]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:415:72 */
  assign n653 = n651 == 11'b11111111111;
  /*# build/core_local_sources/CX4_compat.vhd:415:50 */
  assign n654 = n653 & n650;
  /*# build/core_local_sources/CX4_compat.vhd:415:88 */
  assign n655 = busy & n654;
  /*# build/core_local_sources/CX4_compat.vhd:416:63 */
  assign n656 = addr[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:416:39 */
  assign n659 = 5'b11111 - n656;
  /*# build/core_local_sources/CX4_compat.vhd:415:17 */
  assign n662 = n655 ? n3462 : bus_di;
  /*# build/core_local_sources/CX4_compat.vhd:413:17 */
  assign n663 = ramio_sel ? data_ram_q_b : n662;
  /*# build/core_local_sources/CX4_compat.vhd:307:17 */
  assign n664 = mmio_sel ? n647 : n663;
  /*# build/core_local_sources/CX4_compat.vhd:436:38 */
  assign n675 = ~dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:436:25 */
  assign n676 = n675 ? dma_src_addr : dma_dst_addr;
  /*# build/core_local_sources/CX4_compat.vhd:441:40 */
  assign n677 = rom_access | sram_access;
  /*# build/core_local_sources/CX4_compat.vhd:441:17 */
  assign n678 = n677 ? ext_bus_addr : snes_addr;
  /*# build/core_local_sources/CX4_compat.vhd:435:17 */
  assign n679 = dma_run ? n676 : n678;
  /*# build/core_local_sources/CX4_compat.vhd:433:17 */
  assign n680 = cache_run ? cache_bus_addr : n679;
  /*# build/core_local_sources/CX4_compat.vhd:454:27 */
  assign n684 = ~mapper;
  /*# build/core_local_sources/CX4_compat.vhd:455:36 */
  assign n685 = int_addr[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:457:39 */
  assign n686 = int_addr[23:19]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:457:54 */
  assign n688 = n686 == 5'b01110;
  /*# build/core_local_sources/CX4_compat.vhd:457:76 */
  assign n689 = int_addr[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:457:81 */
  assign n690 = ~n689;
  /*# build/core_local_sources/CX4_compat.vhd:457:64 */
  assign n691 = n690 & n688;
  /*# build/core_local_sources/CX4_compat.vhd:459:39 */
  assign n692 = int_addr[22]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:459:44 */
  assign n693 = ~n692;
  /*# build/core_local_sources/CX4_compat.vhd:459:62 */
  assign n694 = int_addr[15:12]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:459:77 */
  assign n696 = n694 == 4'b0110;
  /*# build/core_local_sources/CX4_compat.vhd:459:50 */
  assign n697 = n696 & n693;
  /*# build/core_local_sources/CX4_compat.vhd:459:25 */
  assign n700 = n697 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:457:25 */
  assign n703 = n691 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:457:25 */
  assign n705 = n691 ? 1'b0 : n700;
  /*# build/core_local_sources/CX4_compat.vhd:455:25 */
  assign n708 = n685 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:455:25 */
  assign n710 = n685 ? 1'b0 : n703;
  /*# build/core_local_sources/CX4_compat.vhd:455:25 */
  assign n712 = n685 ? 1'b0 : n705;
  /*# build/core_local_sources/CX4_compat.vhd:463:36 */
  assign n713 = int_addr[23:22]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:463:51 */
  assign n715 = n713 == 2'b11;
  /*# build/core_local_sources/CX4_compat.vhd:465:39 */
  assign n716 = int_addr[23:20]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:465:54 */
  assign n718 = n716 == 4'b0011;
  /*# build/core_local_sources/CX4_compat.vhd:465:75 */
  assign n719 = int_addr[15:13]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:465:90 */
  assign n721 = n719 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:465:63 */
  assign n722 = n721 & n718;
  /*# build/core_local_sources/CX4_compat.vhd:467:39 */
  assign n723 = int_addr[22:20]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:467:54 */
  assign n725 = $unsigned(n723) <= $unsigned(3'b010);
  /*# build/core_local_sources/CX4_compat.vhd:467:75 */
  assign n726 = int_addr[15:12]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:467:90 */
  assign n728 = n726 == 4'b0110;
  /*# build/core_local_sources/CX4_compat.vhd:467:63 */
  assign n729 = n728 & n725;
  /*# build/core_local_sources/CX4_compat.vhd:467:25 */
  assign n732 = n729 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:465:25 */
  assign n735 = n722 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:465:25 */
  assign n737 = n722 ? 1'b0 : n732;
  /*# build/core_local_sources/CX4_compat.vhd:463:25 */
  assign n740 = n715 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:463:25 */
  assign n742 = n715 ? 1'b0 : n735;
  /*# build/core_local_sources/CX4_compat.vhd:463:25 */
  assign n744 = n715 ? 1'b0 : n737;
  /*# build/core_local_sources/CX4_compat.vhd:454:17 */
  assign n745 = n684 ? n708 : n740;
  /*# build/core_local_sources/CX4_compat.vhd:454:17 */
  assign n747 = n684 ? n710 : n742;
  /*# build/core_local_sources/CX4_compat.vhd:454:17 */
  assign n749 = n684 ? n712 : n744;
  /*# build/core_local_sources/CX4_compat.vhd:483:38 */
  assign n754 = dma_run & sram_sel;
  /*# build/core_local_sources/CX4_compat.vhd:488:37 */
  assign n755 = ~dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:495:45 */
  assign n756 = ~sram_wr;
  /*# build/core_local_sources/CX4_compat.vhd:493:25 */
  assign n757 = sram_access ? sram_wr : rd_n;
  /*# build/core_local_sources/CX4_compat.vhd:493:25 */
  assign n758 = sram_access ? n756 : wr_n;
  /*# build/core_local_sources/CX4_compat.vhd:501:36 */
  assign n759 = ~mapper;
  /*# build/core_local_sources/CX4_compat.vhd:501:55 */
  assign n760 = ~rom_mode;
  /*# build/core_local_sources/CX4_compat.vhd:501:42 */
  assign n761 = n760 & n759;
  /*# build/core_local_sources/CX4_compat.vhd:501:79 */
  assign n762 = rom_mode & mapper;
  /*# build/core_local_sources/CX4_compat.vhd:501:62 */
  assign n763 = n761 | n762;
  /*# build/core_local_sources/CX4_compat.vhd:502:54 */
  assign n764 = int_addr[21]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:503:58 */
  assign n765 = int_addr[21]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:503:46 */
  assign n766 = ~n765;
  /*# build/core_local_sources/CX4_compat.vhd:504:38 */
  assign n767 = ~mapper;
  /*# build/core_local_sources/CX4_compat.vhd:504:44 */
  assign n768 = rom_mode & n767;
  /*# build/core_local_sources/CX4_compat.vhd:508:54 */
  assign n769 = int_addr[20]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:509:58 */
  assign n770 = int_addr[20]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:509:46 */
  assign n771 = ~n770;
  /*# build/core_local_sources/CX4_compat.vhd:504:25 */
  assign n773 = n768 ? 1'b0 : n769;
  /*# build/core_local_sources/CX4_compat.vhd:504:25 */
  assign n775 = n768 ? 1'b1 : n771;
  /*# build/core_local_sources/CX4_compat.vhd:501:25 */
  assign n776 = n763 ? n764 : n773;
  /*# build/core_local_sources/CX4_compat.vhd:501:25 */
  assign n777 = n763 ? n766 : n775;
  /*# build/core_local_sources/CX4_compat.vhd:500:17 */
  assign n779 = rom_sel ? n776 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:500:17 */
  assign n781 = rom_sel ? n777 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:489:17 */
  assign n783 = sram_sel ? n757 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:489:17 */
  assign n785 = sram_sel ? n758 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:489:17 */
  assign n787 = sram_sel ? 1'b1 : n779;
  /*# build/core_local_sources/CX4_compat.vhd:489:17 */
  assign n789 = sram_sel ? 1'b1 : n781;
  /*# build/core_local_sources/CX4_compat.vhd:489:17 */
  assign n792 = sram_sel ? 1'b0 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:483:17 */
  assign n793 = n754 ? dma_state : n783;
  /*# build/core_local_sources/CX4_compat.vhd:483:17 */
  assign n794 = n754 ? n755 : n785;
  /*# build/core_local_sources/CX4_compat.vhd:483:17 */
  assign n796 = n754 ? 1'b1 : n787;
  /*# build/core_local_sources/CX4_compat.vhd:483:17 */
  assign n798 = n754 ? 1'b1 : n789;
  /*# build/core_local_sources/CX4_compat.vhd:483:17 */
  assign n800 = n754 ? 1'b0 : n792;
  /*# build/core_local_sources/CX4_compat.vhd:477:17 */
  assign n802 = suspend ? 1'b1 : n793;
  /*# build/core_local_sources/CX4_compat.vhd:477:17 */
  assign n804 = suspend ? 1'b1 : n794;
  /*# build/core_local_sources/CX4_compat.vhd:477:17 */
  assign n806 = suspend ? 1'b1 : n796;
  /*# build/core_local_sources/CX4_compat.vhd:477:17 */
  assign n808 = suspend ? 1'b1 : n798;
  /*# build/core_local_sources/CX4_compat.vhd:477:17 */
  assign n810 = suspend ? 1'b1 : n800;
  /*# build/core_local_sources/CX4_compat.vhd:526:26 */
  assign n814 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:532:58 */
  assign n817 = bus_rd_cnt + 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:533:47 */
  assign n819 = bus_rd_cnt == 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:533:33 */
  assign n822 = n819 ? 1'b0 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:533:33 */
  assign n824 = n819 ? 2'b00 : n817;
  /*# build/core_local_sources/CX4_compat.vhd:538:53 */
  assign n825 = sysclkr_ce | sysclkf_ce;
  /*# build/core_local_sources/CX4_compat.vhd:538:33 */
  assign n828 = n825 ? 1'b0 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:538:33 */
  assign n830 = n825 ? 2'b00 : bus_rd_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:531:25 */
  assign n831 = busy ? n822 : n828;
  /*# build/core_local_sources/CX4_compat.vhd:531:25 */
  assign n833 = busy ? n824 : n830;
  /*# build/core_local_sources/CX4_compat.vhd:549:26 */
  assign n843 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:557:46 */
  assign n845 = ~cache_run;
  /*# build/core_local_sources/CX4_compat.vhd:558:52 */
  assign n846 = ~cpu_run;
  /*# build/core_local_sources/CX4_compat.vhd:559:74 */
  assign n847 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:559:88 */
  assign n849 = n847 == 12'b111101001000;
  /*# build/core_local_sources/CX4_compat.vhd:559:66 */
  assign n850 = n849 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:561:73 */
  assign n851 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:562:79 */
  assign n853 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:178:14 */
  assign n859 = ~n853;
  /*# build/core_local_sources/CX4_compat.vhd:178:9 */
  assign n862 = n859 ? 1'b0 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:562:68 */
  assign n866 = 1'b1 - n862;
  /*# build/core_local_sources/CX4_compat.vhd:565:133 */
  assign n870 = {rom_page, 9'b000000000};
  /*# build/core_local_sources/CX4_compat.vhd:565:111 */
  assign n871 = rom_base + n870;
  /*# build/core_local_sources/CX4_compat.vhd:566:77 */
  assign n872 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:566:91 */
  assign n874 = n872 == 12'b111101001100;
  /*# build/core_local_sources/CX4_compat.vhd:566:69 */
  assign n875 = n874 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:567:80 */
  assign n876 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:568:62 */
  assign n877 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:142:16 */
  assign n878 = cache_page[30:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:568:57 */
  assign n879 = n877 ? rom_page : n878;
  /*# build/core_local_sources/CX4_compat.vhd:571:80 */
  assign n880 = di[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:572:62 */
  assign n881 = di[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:142:16 */
  assign n882 = cache_page[14:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:572:57 */
  assign n883 = n881 ? rom_page : n882;
  /*# build/core_local_sources/CX4_compat.vhd:575:77 */
  assign n884 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:575:91 */
  assign n886 = n884 == 12'b111101001111;
  /*# build/core_local_sources/CX4_compat.vhd:575:69 */
  assign n887 = n886 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:576:73 */
  assign n888 = cache_page[31]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:576:101 */
  assign n889 = cache_page[30:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:576:115 */
  assign n890 = n889 == rom_page;
  /*# build/core_local_sources/CX4_compat.vhd:576:84 */
  assign n891 = n890 & n888;
  /*# build/core_local_sources/CX4_compat.vhd:578:76 */
  assign n892 = cache_page[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:578:104 */
  assign n893 = cache_page[14:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:578:118 */
  assign n894 = n893 == rom_page;
  /*# build/core_local_sources/CX4_compat.vhd:578:87 */
  assign n895 = n894 & n892;
  /*# build/core_local_sources/CX4_compat.vhd:578:57 */
  assign n897 = n895 ? 1'b1 : cache_bank;
  /*# build/core_local_sources/CX4_compat.vhd:576:57 */
  assign n899 = n891 ? 1'b0 : n897;
  /*# build/core_local_sources/CX4_compat.vhd:575:49 */
  assign n900 = n887 ? n899 : cache_bank;
  /*# build/core_local_sources/CX4_compat.vhd:566:49 */
  assign n901 = n875 ? cache_bank : n900;
  /*# build/core_local_sources/CX4_compat.vhd:566:49 */
  assign n902 = {n876, n879, n880, n883};
  /*# build/core_local_sources/CX4_compat.vhd:566:49 */
  assign n903 = n875 ? n902 : cache_page;
  /*# build/core_local_sources/CX4_compat.vhd:559:49 */
  assign n905 = n850 ? 1'b1 : cache_run;
  /*# build/core_local_sources/CX4_compat.vhd:559:49 */
  assign n907 = n850 ? 9'b000000000 : cache_addr;
  /*# build/core_local_sources/CX4_compat.vhd:559:49 */
  assign n908 = n850 ? n851 : n901;
  /*# build/core_local_sources/CX4_compat.vhd:559:49 */
  assign n909 = n850 ? n3471 : n903;
  /*# build/core_local_sources/CX4_compat.vhd:559:49 */
  assign n910 = n850 ? n871 : cache_bus_addr;
  /*# build/core_local_sources/CX4_compat.vhd:583:58 */
  assign n912 = inst == 5'b00001;
  /*# build/core_local_sources/CX4_compat.vhd:583:73 */
  assign n914 = inst == 5'b00011;
  /*# build/core_local_sources/CX4_compat.vhd:583:65 */
  assign n915 = n912 | n914;
  /*# build/core_local_sources/CX4_compat.vhd:583:89 */
  assign n916 = ir[9]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:583:83 */
  assign n917 = n916 & n915;
  /*# build/core_local_sources/CX4_compat.vhd:583:99 */
  assign n918 = cond & n917;
  /*# build/core_local_sources/CX4_compat.vhd:584:80 */
  assign n920 = ~bank;
  /*# build/core_local_sources/CX4_compat.vhd:178:14 */
  assign n926 = ~n920;
  /*# build/core_local_sources/CX4_compat.vhd:178:9 */
  assign n929 = n926 ? 1'b0 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:584:71 */
  assign n933 = 1'b1 - n929;
  /*# build/core_local_sources/CX4_compat.vhd:584:104 */
  assign n936 = n3473 != p;
  /*# build/core_local_sources/CX4_compat.vhd:586:79 */
  assign n937 = ~bank;
  /*# build/core_local_sources/CX4_compat.vhd:587:85 */
  assign n939 = ~bank;
  /*# build/core_local_sources/CX4_compat.vhd:178:14 */
  assign n945 = ~n939;
  /*# build/core_local_sources/CX4_compat.vhd:178:9 */
  assign n948 = n945 ? 1'b0 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:587:76 */
  assign n952 = 1'b1 - n948;
  /*# build/core_local_sources/CX4_compat.vhd:590:134 */
  assign n956 = {p, 9'b000000000};
  /*# build/core_local_sources/CX4_compat.vhd:590:119 */
  assign n957 = rom_base + n956;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n959 = n970 ? 1'b1 : cache_run;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n961 = n971 ? 9'b000000000 : cache_addr;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n962 = n972 ? n937 : cache_bank;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n963 = n973 ? n3482 : cache_page;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n964 = n974 ? n957 : cache_bus_addr;
  /*# build/core_local_sources/CX4_compat.vhd:583:49 */
  assign n965 = n936 & n918;
  /*# build/core_local_sources/CX4_compat.vhd:583:49 */
  assign n966 = n936 & n918;
  /*# build/core_local_sources/CX4_compat.vhd:583:49 */
  assign n967 = n936 & n918;
  /*# build/core_local_sources/CX4_compat.vhd:583:49 */
  assign n968 = n936 & n918;
  /*# build/core_local_sources/CX4_compat.vhd:583:49 */
  assign n969 = n936 & n918;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n970 = n965 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n971 = n966 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n972 = n967 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n973 = n968 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:582:41 */
  assign n974 = n969 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:558:41 */
  assign n975 = n846 ? n905 : n959;
  /*# build/core_local_sources/CX4_compat.vhd:558:41 */
  assign n976 = n846 ? n907 : n961;
  /*# build/core_local_sources/CX4_compat.vhd:558:41 */
  assign n977 = n846 ? n908 : n962;
  /*# build/core_local_sources/CX4_compat.vhd:558:41 */
  assign n978 = n846 ? n909 : n963;
  /*# build/core_local_sources/CX4_compat.vhd:558:41 */
  assign n979 = n846 ? n910 : n964;
  /*# build/core_local_sources/CX4_compat.vhd:594:47 */
  assign n980 = ~suspend;
  /*# build/core_local_sources/CX4_compat.vhd:594:53 */
  assign n981 = en & n980;
  /*# build/core_local_sources/CX4_compat.vhd:595:74 */
  assign n983 = cache_wait_cnt + 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:596:60 */
  assign n984 = cache_wait_cnt == ws1;
  /*# build/core_local_sources/CX4_compat.vhd:596:76 */
  assign n985 = rom_sel & n984;
  /*# build/core_local_sources/CX4_compat.vhd:596:114 */
  assign n986 = cache_wait_cnt == ws2;
  /*# build/core_local_sources/CX4_compat.vhd:596:130 */
  assign n987 = sram_sel & n986;
  /*# build/core_local_sources/CX4_compat.vhd:596:95 */
  assign n988 = n985 | n987;
  /*# build/core_local_sources/CX4_compat.vhd:597:101 */
  assign n990 = cache_addr + 9'b000000001;
  /*# build/core_local_sources/CX4_compat.vhd:598:63 */
  assign n992 = cache_addr == 9'b111111111;
  /*# build/core_local_sources/CX4_compat.vhd:594:33 */
  assign n994 = n1002 ? 1'b0 : cache_run;
  /*# build/core_local_sources/CX4_compat.vhd:603:109 */
  assign n996 = cache_bus_addr + 24'b000000000000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:596:41 */
  assign n997 = n992 & n988;
  /*# build/core_local_sources/CX4_compat.vhd:596:41 */
  assign n999 = n988 ? 3'b000 : n983;
  /*# build/core_local_sources/CX4_compat.vhd:594:33 */
  assign n1000 = n1004 ? n990 : cache_addr;
  /*# build/core_local_sources/CX4_compat.vhd:594:33 */
  assign n1001 = n1005 ? n996 : cache_bus_addr;
  /*# build/core_local_sources/CX4_compat.vhd:594:33 */
  assign n1002 = n997 & n981;
  /*# build/core_local_sources/CX4_compat.vhd:594:33 */
  assign n1003 = n981 ? n999 : cache_wait_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:594:33 */
  assign n1004 = n988 & n981;
  /*# build/core_local_sources/CX4_compat.vhd:594:33 */
  assign n1005 = n988 & n981;
  /*# build/core_local_sources/CX4_compat.vhd:557:33 */
  assign n1006 = n845 ? n975 : n994;
  /*# build/core_local_sources/CX4_compat.vhd:557:33 */
  assign n1007 = n845 ? cache_wait_cnt : n1003;
  /*# build/core_local_sources/CX4_compat.vhd:557:33 */
  assign n1008 = n845 ? n976 : n1000;
  /*# build/core_local_sources/CX4_compat.vhd:556:25 */
  assign n1009 = n1015 ? n977 : cache_bank;
  /*# build/core_local_sources/CX4_compat.vhd:556:25 */
  assign n1010 = n1016 ? n978 : cache_page;
  /*# build/core_local_sources/CX4_compat.vhd:557:33 */
  assign n1011 = n845 ? n979 : n1001;
  /*# build/core_local_sources/CX4_compat.vhd:556:25 */
  assign n1012 = enable ? n1006 : cache_run;
  /*# build/core_local_sources/CX4_compat.vhd:556:25 */
  assign n1015 = n845 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:556:25 */
  assign n1016 = n845 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:608:42 */
  assign n1018 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:609:87 */
  assign n1019 = di[6]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:609:41 */
  assign n1021 = n1018 == 8'b00000011;
  /*# build/core_local_sources/CX4_compat.vhd:610:87 */
  assign n1022 = di[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:610:41 */
  assign n1024 = n1018 == 8'b00000101;
  /*# build/core_local_sources/CX4_compat.vhd:611:41 */
  assign n1026 = n1018 == 8'b00001110;
  /*# build/core_local_sources/CX4_compat.vhd:612:41 */
  assign n1028 = n1018 == 8'b00001111;
  /*# build/core_local_sources/CX4_compat.vhd:613:41 */
  assign n1030 = n1018 == 8'b00100000;
  /*# build/core_local_sources/CX4_compat.vhd:614:41 */
  assign n1032 = n1018 == 8'b00100001;
  /*# build/core_local_sources/CX4_compat.vhd:608:33 */
  assign n1033 = {n1032, n1030, n1028, n1026, n1024, n1021};
  /*# build/core_local_sources/CX4_compat.vhd:608:33 */
  always @*
    case (n1033)
      6'b100000: n1034 = n1012;
      6'b010000: n1034 = n1012;
      6'b001000: n1034 = n1012;
      6'b000100: n1034 = n1012;
      6'b000010: n1034 = n1012;
      6'b000001: n1034 = n1019;
      default: n1034 = n1012;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:608:33 */
  always @*
    case (n1033)
      6'b100000: n1035 = n1009;
      6'b010000: n1035 = n1009;
      6'b001000: n1035 = n1009;
      6'b000100: n1035 = n1009;
      6'b000010: n1035 = n1022;
      6'b000001: n1035 = n1009;
      default: n1035 = n1009;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:142:16 */
  assign n1036 = n1010[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:608:33 */
  always @*
    case (n1033)
      6'b100000: n1037 = n1036;
      6'b010000: n1037 = di;
      6'b001000: n1037 = n1036;
      6'b000100: n1037 = n1036;
      6'b000010: n1037 = n1036;
      6'b000001: n1037 = n1036;
      default: n1037 = n1036;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:142:16 */
  assign n1038 = n1010[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:608:33 */
  always @*
    case (n1033)
      6'b100000: n1039 = di;
      6'b010000: n1039 = n1038;
      6'b001000: n1039 = n1038;
      6'b000100: n1039 = n1038;
      6'b000010: n1039 = n1038;
      6'b000001: n1039 = n1038;
      default: n1039 = n1038;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:142:16 */
  assign n1040 = n1010[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:608:33 */
  always @*
    case (n1033)
      6'b100000: n1041 = n1040;
      6'b010000: n1041 = n1040;
      6'b001000: n1041 = n1040;
      6'b000100: n1041 = di;
      6'b000010: n1041 = n1040;
      6'b000001: n1041 = n1040;
      default: n1041 = n1040;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:142:16 */
  assign n1042 = n1010[31:24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:608:33 */
  always @*
    case (n1033)
      6'b100000: n1043 = n1042;
      6'b010000: n1043 = n1042;
      6'b001000: n1043 = di;
      6'b000100: n1043 = n1042;
      6'b000010: n1043 = n1042;
      6'b000001: n1043 = n1042;
      default: n1043 = n1042;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:607:25 */
  assign n1044 = ss_wr ? n1034 : n1012;
  /*# build/core_local_sources/CX4_compat.vhd:607:25 */
  assign n1045 = ss_wr ? n1035 : n1009;
  /*# build/core_local_sources/CX4_compat.vhd:607:25 */
  assign n1046 = {n1043, n1041, n1039, n1037};
  /*# build/core_local_sources/CX4_compat.vhd:607:25 */
  assign n1047 = ss_wr ? n1046 : n1010;
  /*# build/core_local_sources/CX4_compat.vhd:624:26 */
  assign n1068 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:634:44 */
  assign n1070 = ~dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:635:66 */
  assign n1071 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:635:80 */
  assign n1073 = n1071 == 12'b111101000111;
  /*# build/core_local_sources/CX4_compat.vhd:635:58 */
  assign n1074 = n1073 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:639:78 */
  assign n1076 = dma_len - 16'b0000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:635:41 */
  assign n1078 = n1074 ? 1'b1 : dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:635:41 */
  assign n1079 = n1074 ? dma_dst : dma_dst_addr;
  /*# build/core_local_sources/CX4_compat.vhd:635:41 */
  assign n1080 = n1074 ? dma_src : dma_src_addr;
  /*# build/core_local_sources/CX4_compat.vhd:635:41 */
  assign n1082 = n1074 ? 1'b0 : dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:635:41 */
  assign n1083 = n1074 ? n1076 : dma_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:642:47 */
  assign n1084 = ~suspend;
  /*# build/core_local_sources/CX4_compat.vhd:642:53 */
  assign n1085 = en & n1084;
  /*# build/core_local_sources/CX4_compat.vhd:643:54 */
  assign n1086 = ~dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:644:65 */
  assign n1087 = dma_wait_cnt == ws1;
  /*# build/core_local_sources/CX4_compat.vhd:646:113 */
  assign n1089 = dma_src_addr + 24'b000000000000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:648:70 */
  assign n1090 = ~dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:650:86 */
  assign n1092 = dma_wait_cnt + 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:644:49 */
  assign n1094 = n1087 ? 3'b000 : n1092;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1095 = n1131 ? n1089 : dma_src_addr;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1096 = n1132 ? bus_di : dma_dat;
  /*# build/core_local_sources/CX4_compat.vhd:644:49 */
  assign n1097 = n1087 ? n1090 : dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:653:66 */
  assign n1098 = dma_wait_cnt == ws2;
  /*# build/core_local_sources/CX4_compat.vhd:653:82 */
  assign n1099 = sram_sel & n1098;
  /*# build/core_local_sources/CX4_compat.vhd:654:71 */
  assign n1101 = dma_wait_cnt == 3'b000;
  /*# build/core_local_sources/CX4_compat.vhd:654:75 */
  assign n1102 = ram_sel & n1101;
  /*# build/core_local_sources/CX4_compat.vhd:653:102 */
  assign n1103 = n1099 | n1102;
  /*# build/core_local_sources/CX4_compat.vhd:656:113 */
  assign n1105 = dma_dst_addr + 24'b000000000000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:657:76 */
  assign n1107 = dma_cnt - 16'b0000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:658:68 */
  assign n1109 = dma_cnt == 16'b0000000000000000;
  /*# build/core_local_sources/CX4_compat.vhd:653:49 */
  assign n1111 = n1115 ? 1'b0 : dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:661:70 */
  assign n1112 = ~dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:663:86 */
  assign n1114 = dma_wait_cnt + 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:653:49 */
  assign n1115 = n1109 & n1103;
  /*# build/core_local_sources/CX4_compat.vhd:653:49 */
  assign n1117 = n1103 ? 3'b000 : n1114;
  /*# build/core_local_sources/CX4_compat.vhd:653:49 */
  assign n1118 = n1103 ? n1105 : dma_dst_addr;
  /*# build/core_local_sources/CX4_compat.vhd:653:49 */
  assign n1119 = n1103 ? n1112 : dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:653:49 */
  assign n1120 = n1103 ? n1107 : dma_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:643:41 */
  assign n1121 = n1086 ? dma_run : n1111;
  /*# build/core_local_sources/CX4_compat.vhd:643:41 */
  assign n1122 = n1086 ? n1094 : n1117;
  /*# build/core_local_sources/CX4_compat.vhd:643:41 */
  assign n1123 = n1086 ? dma_dst_addr : n1118;
  /*# build/core_local_sources/CX4_compat.vhd:643:41 */
  assign n1124 = n1087 & n1086;
  /*# build/core_local_sources/CX4_compat.vhd:643:41 */
  assign n1125 = n1087 & n1086;
  /*# build/core_local_sources/CX4_compat.vhd:643:41 */
  assign n1126 = n1086 ? n1097 : n1119;
  /*# build/core_local_sources/CX4_compat.vhd:643:41 */
  assign n1127 = n1086 ? dma_cnt : n1120;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1128 = n1085 ? n1121 : dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1129 = n1085 ? n1122 : dma_wait_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1130 = n1085 ? n1123 : dma_dst_addr;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1131 = n1124 & n1085;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1132 = n1125 & n1085;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1133 = n1085 ? n1126 : dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:642:33 */
  assign n1134 = n1085 ? n1127 : dma_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:634:33 */
  assign n1135 = n1070 ? n1078 : n1128;
  /*# build/core_local_sources/CX4_compat.vhd:634:33 */
  assign n1136 = n1070 ? dma_wait_cnt : n1129;
  /*# build/core_local_sources/CX4_compat.vhd:634:33 */
  assign n1137 = n1070 ? n1079 : n1130;
  /*# build/core_local_sources/CX4_compat.vhd:634:33 */
  assign n1138 = n1070 ? n1080 : n1095;
  /*# build/core_local_sources/CX4_compat.vhd:634:33 */
  assign n1139 = n1070 ? dma_dat : n1096;
  /*# build/core_local_sources/CX4_compat.vhd:634:33 */
  assign n1140 = n1070 ? n1082 : n1133;
  /*# build/core_local_sources/CX4_compat.vhd:634:33 */
  assign n1141 = n1070 ? n1083 : n1134;
  /*# build/core_local_sources/CX4_compat.vhd:633:25 */
  assign n1142 = enable ? n1135 : dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:669:42 */
  assign n1149 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:670:86 */
  assign n1150 = di[5]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:670:41 */
  assign n1152 = n1149 == 8'b00000011;
  /*# build/core_local_sources/CX4_compat.vhd:669:33 */
  always @*
    case (n1152)
      1'b1: n1153 = n1150;
      default: n1153 = n1142;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:668:25 */
  assign n1154 = ss_wr ? n1153 : n1142;
  /*# build/core_local_sources/CX4_compat.vhd:677:27 */
  assign n1177 = dma_run ? dma_dat : n1182;
  /*# build/core_local_sources/CX4_compat.vhd:678:59 */
  assign n1178 = ~sram_access;
  /*# build/core_local_sources/CX4_compat.vhd:678:43 */
  assign n1179 = n1178 & sram_sel;
  /*# build/core_local_sources/CX4_compat.vhd:678:74 */
  assign n1180 = ~wr_n;
  /*# build/core_local_sources/CX4_compat.vhd:678:65 */
  assign n1181 = n1180 & n1179;
  /*# build/core_local_sources/CX4_compat.vhd:677:46 */
  assign n1182 = n1181 ? di : mbr;
  /*# build/core_local_sources/CX4_compat.vhd:681:25 */
  assign n1183 = {cache_q_h, cache_q_l};
  /*# build/core_local_sources/CX4_compat.vhd:686:22 */
  assign n1186 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:686:37 */
  assign n1188 = n1186 == 6'b000000;
  /*# build/core_local_sources/CX4_compat.vhd:688:25 */
  assign n1189 = ir[15:14]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:688:40 */
  assign n1191 = n1189 == 2'b00;
  /*# build/core_local_sources/CX4_compat.vhd:688:53 */
  assign n1192 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:688:68 */
  assign n1194 = $unsigned(n1192) >= $unsigned(3'b010);
  /*# build/core_local_sources/CX4_compat.vhd:688:47 */
  assign n1195 = n1194 & n1191;
  /*# build/core_local_sources/CX4_compat.vhd:688:83 */
  assign n1196 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:688:98 */
  assign n1198 = $unsigned(n1196) <= $unsigned(3'b110);
  /*# build/core_local_sources/CX4_compat.vhd:688:77 */
  assign n1199 = n1198 & n1195;
  /*# build/core_local_sources/CX4_compat.vhd:689:30 */
  assign n1200 = ir[13]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:689:35 */
  assign n1201 = ~n1200;
  /*# build/core_local_sources/CX4_compat.vhd:689:25 */
  assign n1204 = n1201 ? 5'b00001 : 5'b00011;
  /*# build/core_local_sources/CX4_compat.vhd:694:25 */
  assign n1205 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:694:40 */
  assign n1207 = n1205 == 6'b000111;
  /*# build/core_local_sources/CX4_compat.vhd:696:25 */
  assign n1208 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:696:40 */
  assign n1210 = n1208 == 6'b001001;
  /*# build/core_local_sources/CX4_compat.vhd:698:25 */
  assign n1211 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:698:40 */
  assign n1213 = n1211 == 6'b001111;
  /*# build/core_local_sources/CX4_compat.vhd:700:25 */
  assign n1214 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:700:40 */
  assign n1216 = n1214 == 6'b010000;
  /*# build/core_local_sources/CX4_compat.vhd:702:25 */
  assign n1217 = ir[15:11]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:702:40 */
  assign n1219 = n1217 == 5'b01001;
  /*# build/core_local_sources/CX4_compat.vhd:702:55 */
  assign n1220 = ir[15:11]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:702:70 */
  assign n1222 = n1220 == 5'b01010;
  /*# build/core_local_sources/CX4_compat.vhd:702:50 */
  assign n1223 = n1219 | n1222;
  /*# build/core_local_sources/CX4_compat.vhd:704:25 */
  assign n1224 = ir[15:11]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:704:40 */
  assign n1226 = n1224 == 5'b01011;
  /*# build/core_local_sources/CX4_compat.vhd:706:25 */
  assign n1227 = ir[15:11]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:706:40 */
  assign n1229 = n1227 == 5'b01100;
  /*# build/core_local_sources/CX4_compat.vhd:708:25 */
  assign n1230 = ir[15:9]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:708:39 */
  assign n1232 = n1230 == 7'b0111110;
  /*# build/core_local_sources/CX4_compat.vhd:710:25 */
  assign n1233 = ir[15:11]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:710:40 */
  assign n1235 = n1233 == 5'b01101;
  /*# build/core_local_sources/CX4_compat.vhd:712:25 */
  assign n1236 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:712:40 */
  assign n1238 = n1236 == 6'b011100;
  /*# build/core_local_sources/CX4_compat.vhd:714:25 */
  assign n1239 = ir[15:13]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:714:40 */
  assign n1241 = n1239 == 3'b100;
  /*# build/core_local_sources/CX4_compat.vhd:714:54 */
  assign n1242 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:714:69 */
  assign n1244 = $unsigned(n1242) >= $unsigned(3'b000);
  /*# build/core_local_sources/CX4_compat.vhd:714:48 */
  assign n1245 = n1244 & n1241;
  /*# build/core_local_sources/CX4_compat.vhd:714:84 */
  assign n1246 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:714:99 */
  assign n1248 = $unsigned(n1246) <= $unsigned(3'b101);
  /*# build/core_local_sources/CX4_compat.vhd:714:78 */
  assign n1249 = n1248 & n1245;
  /*# build/core_local_sources/CX4_compat.vhd:716:25 */
  assign n1250 = ir[15:11]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:716:40 */
  assign n1252 = n1250 == 5'b10011;
  /*# build/core_local_sources/CX4_compat.vhd:718:25 */
  assign n1253 = ir[15:13]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:718:40 */
  assign n1255 = n1253 == 3'b101;
  /*# build/core_local_sources/CX4_compat.vhd:720:25 */
  assign n1256 = ir[15:13]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:720:40 */
  assign n1258 = n1256 == 3'b110;
  /*# build/core_local_sources/CX4_compat.vhd:722:25 */
  assign n1259 = ir[15:9]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:722:39 */
  assign n1261 = n1259 == 7'b1110000;
  /*# build/core_local_sources/CX4_compat.vhd:724:25 */
  assign n1262 = ir[15:11]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:724:40 */
  assign n1264 = n1262 == 5'b11101;
  /*# build/core_local_sources/CX4_compat.vhd:724:56 */
  assign n1265 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:724:69 */
  assign n1267 = n1265 != 2'b11;
  /*# build/core_local_sources/CX4_compat.vhd:724:50 */
  assign n1268 = n1267 & n1264;
  /*# build/core_local_sources/CX4_compat.vhd:726:25 */
  assign n1269 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:726:40 */
  assign n1271 = n1269 == 6'b111100;
  /*# build/core_local_sources/CX4_compat.vhd:728:25 */
  assign n1272 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:728:40 */
  assign n1274 = n1272 == 6'b111110;
  /*# build/core_local_sources/CX4_compat.vhd:730:25 */
  assign n1275 = ir[15:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:730:40 */
  assign n1277 = n1275 == 6'b111111;
  /*# build/core_local_sources/CX4_compat.vhd:730:17 */
  assign n1280 = n1277 ? 5'b10101 : 5'b00000;
  /*# build/core_local_sources/CX4_compat.vhd:728:17 */
  assign n1282 = n1274 ? 5'b10011 : n1280;
  /*# build/core_local_sources/CX4_compat.vhd:726:17 */
  assign n1284 = n1271 ? 5'b10010 : n1282;
  /*# build/core_local_sources/CX4_compat.vhd:724:17 */
  assign n1286 = n1268 ? 5'b10000 : n1284;
  /*# build/core_local_sources/CX4_compat.vhd:722:17 */
  assign n1288 = n1261 ? 5'b10001 : n1286;
  /*# build/core_local_sources/CX4_compat.vhd:720:17 */
  assign n1290 = n1258 ? 5'b01111 : n1288;
  /*# build/core_local_sources/CX4_compat.vhd:718:17 */
  assign n1292 = n1255 ? 5'b01110 : n1290;
  /*# build/core_local_sources/CX4_compat.vhd:716:17 */
  assign n1294 = n1252 ? 5'b01101 : n1292;
  /*# build/core_local_sources/CX4_compat.vhd:714:17 */
  assign n1296 = n1249 ? 5'b01100 : n1294;
  /*# build/core_local_sources/CX4_compat.vhd:712:17 */
  assign n1298 = n1238 ? 5'b01001 : n1296;
  /*# build/core_local_sources/CX4_compat.vhd:710:17 */
  assign n1300 = n1235 ? 5'b01010 : n1298;
  /*# build/core_local_sources/CX4_compat.vhd:708:17 */
  assign n1302 = n1232 ? 5'b01011 : n1300;
  /*# build/core_local_sources/CX4_compat.vhd:706:17 */
  assign n1304 = n1229 ? 5'b00100 : n1302;
  /*# build/core_local_sources/CX4_compat.vhd:704:17 */
  assign n1306 = n1226 ? 5'b01000 : n1304;
  /*# build/core_local_sources/CX4_compat.vhd:702:17 */
  assign n1308 = n1223 ? 5'b00111 : n1306;
  /*# build/core_local_sources/CX4_compat.vhd:700:17 */
  assign n1310 = n1216 ? 5'b00110 : n1308;
  /*# build/core_local_sources/CX4_compat.vhd:698:17 */
  assign n1312 = n1213 ? 5'b00101 : n1310;
  /*# build/core_local_sources/CX4_compat.vhd:696:17 */
  assign n1314 = n1210 ? 5'b00010 : n1312;
  /*# build/core_local_sources/CX4_compat.vhd:694:17 */
  assign n1316 = n1207 ? 5'b10100 : n1314;
  /*# build/core_local_sources/CX4_compat.vhd:688:17 */
  assign n1317 = n1199 ? n1204 : n1316;
  /*# build/core_local_sources/CX4_compat.vhd:686:17 */
  assign n1319 = n1188 ? 5'b00000 : n1317;
  /*# build/core_local_sources/CX4_compat.vhd:736:25 */
  assign n1322 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:736:38 */
  assign n1324 = n1322 == 8'b00000000;
  /*# build/core_local_sources/CX4_compat.vhd:736:18 */
  assign n1325 = n1324 ? a : n1329;
  /*# build/core_local_sources/CX4_compat.vhd:737:38 */
  assign n1326 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:737:51 */
  assign n1328 = n1326 == 8'b00000001;
  /*# build/core_local_sources/CX4_compat.vhd:736:46 */
  assign n1329 = n1328 ? mach : n1333;
  /*# build/core_local_sources/CX4_compat.vhd:738:38 */
  assign n1330 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:738:51 */
  assign n1332 = n1330 == 8'b00000010;
  /*# build/core_local_sources/CX4_compat.vhd:737:59 */
  assign n1333 = n1332 ? macl : n1339;
  /*# build/core_local_sources/CX4_compat.vhd:739:34 */
  assign n1335 = {16'b0000000000000000, mbr};
  /*# build/core_local_sources/CX4_compat.vhd:739:47 */
  assign n1336 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:739:60 */
  assign n1338 = n1336 == 8'b00000011;
  /*# build/core_local_sources/CX4_compat.vhd:738:59 */
  assign n1339 = n1338 ? n1335 : n1343;
  /*# build/core_local_sources/CX4_compat.vhd:740:38 */
  assign n1340 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:740:51 */
  assign n1342 = n1340 == 8'b00001000;
  /*# build/core_local_sources/CX4_compat.vhd:739:68 */
  assign n1343 = n1342 ? romb : n1347;
  /*# build/core_local_sources/CX4_compat.vhd:741:38 */
  assign n1344 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:741:51 */
  assign n1346 = n1344 == 8'b00001100;
  /*# build/core_local_sources/CX4_compat.vhd:740:59 */
  assign n1347 = n1346 ? ramb : n1351;
  /*# build/core_local_sources/CX4_compat.vhd:742:37 */
  assign n1348 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:742:50 */
  assign n1350 = n1348 == 8'b00010011;
  /*# build/core_local_sources/CX4_compat.vhd:741:59 */
  assign n1351 = n1350 ? mar : n1357;
  /*# build/core_local_sources/CX4_compat.vhd:743:33 */
  assign n1353 = {12'b000000000000, dpr};
  /*# build/core_local_sources/CX4_compat.vhd:743:46 */
  assign n1354 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:743:59 */
  assign n1356 = n1354 == 8'b00011100;
  /*# build/core_local_sources/CX4_compat.vhd:742:58 */
  assign n1357 = n1356 ? n1353 : n1363;
  /*# build/core_local_sources/CX4_compat.vhd:744:38 */
  assign n1359 = {9'b000000000, p};
  /*# build/core_local_sources/CX4_compat.vhd:744:49 */
  assign n1360 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:744:62 */
  assign n1362 = n1360 == 8'b00101000;
  /*# build/core_local_sources/CX4_compat.vhd:743:67 */
  assign n1363 = n1362 ? n1359 : n1369;
  /*# build/core_local_sources/CX4_compat.vhd:745:34 */
  assign n1365 = {16'b0000000000000000, mbr};
  /*# build/core_local_sources/CX4_compat.vhd:745:47 */
  assign n1366 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:745:60 */
  assign n1368 = n1366 == 8'b00101110;
  /*# build/core_local_sources/CX4_compat.vhd:744:70 */
  assign n1369 = n1368 ? n1365 : n1374;
  /*# build/core_local_sources/CX4_compat.vhd:746:43 */
  assign n1371 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:746:56 */
  assign n1373 = n1371 == 8'b01010000;
  /*# build/core_local_sources/CX4_compat.vhd:745:68 */
  assign n1374 = n1373 ? 24'b000000000000000000000000 : n1379;
  /*# build/core_local_sources/CX4_compat.vhd:747:43 */
  assign n1376 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:747:56 */
  assign n1378 = n1376 == 8'b01010001;
  /*# build/core_local_sources/CX4_compat.vhd:746:64 */
  assign n1379 = n1378 ? 24'b111111111111111111111111 : n1384;
  /*# build/core_local_sources/CX4_compat.vhd:748:43 */
  assign n1381 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:748:56 */
  assign n1383 = n1381 == 8'b01010010;
  /*# build/core_local_sources/CX4_compat.vhd:747:64 */
  assign n1384 = n1383 ? 24'b000000001111111100000000 : n1389;
  /*# build/core_local_sources/CX4_compat.vhd:749:43 */
  assign n1386 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:749:56 */
  assign n1388 = n1386 == 8'b01010011;
  /*# build/core_local_sources/CX4_compat.vhd:748:64 */
  assign n1389 = n1388 ? 24'b111111110000000000000000 : n1394;
  /*# build/core_local_sources/CX4_compat.vhd:750:43 */
  assign n1391 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:750:56 */
  assign n1393 = n1391 == 8'b01010100;
  /*# build/core_local_sources/CX4_compat.vhd:749:64 */
  assign n1394 = n1393 ? 24'b000000001111111111111111 : n1399;
  /*# build/core_local_sources/CX4_compat.vhd:751:43 */
  assign n1396 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:751:56 */
  assign n1398 = n1396 == 8'b01010101;
  /*# build/core_local_sources/CX4_compat.vhd:750:64 */
  assign n1399 = n1398 ? 24'b111111111111111100000000 : n1404;
  /*# build/core_local_sources/CX4_compat.vhd:752:43 */
  assign n1401 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:752:56 */
  assign n1403 = n1401 == 8'b01010110;
  /*# build/core_local_sources/CX4_compat.vhd:751:64 */
  assign n1404 = n1403 ? 24'b100000000000000000000000 : n1409;
  /*# build/core_local_sources/CX4_compat.vhd:753:43 */
  assign n1406 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:753:56 */
  assign n1408 = n1406 == 8'b01010111;
  /*# build/core_local_sources/CX4_compat.vhd:752:64 */
  assign n1409 = n1408 ? 24'b011111111111111111111111 : n1414;
  /*# build/core_local_sources/CX4_compat.vhd:754:43 */
  assign n1411 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:754:56 */
  assign n1413 = n1411 == 8'b01011000;
  /*# build/core_local_sources/CX4_compat.vhd:753:64 */
  assign n1414 = n1413 ? 24'b000000001000000000000000 : n1419;
  /*# build/core_local_sources/CX4_compat.vhd:755:43 */
  assign n1416 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:755:56 */
  assign n1418 = n1416 == 8'b01011001;
  /*# build/core_local_sources/CX4_compat.vhd:754:64 */
  assign n1419 = n1418 ? 24'b000000000111111111111111 : n1424;
  /*# build/core_local_sources/CX4_compat.vhd:756:43 */
  assign n1421 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:756:56 */
  assign n1423 = n1421 == 8'b01011010;
  /*# build/core_local_sources/CX4_compat.vhd:755:64 */
  assign n1424 = n1423 ? 24'b111111110111111111111111 : n1429;
  /*# build/core_local_sources/CX4_compat.vhd:757:43 */
  assign n1426 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:757:56 */
  assign n1428 = n1426 == 8'b01011011;
  /*# build/core_local_sources/CX4_compat.vhd:756:64 */
  assign n1429 = n1428 ? 24'b111111111111111101111111 : n1434;
  /*# build/core_local_sources/CX4_compat.vhd:758:43 */
  assign n1431 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:758:56 */
  assign n1433 = n1431 == 8'b01011100;
  /*# build/core_local_sources/CX4_compat.vhd:757:64 */
  assign n1434 = n1433 ? 24'b000000010000000000000000 : n1439;
  /*# build/core_local_sources/CX4_compat.vhd:759:43 */
  assign n1436 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:759:56 */
  assign n1438 = n1436 == 8'b01011101;
  /*# build/core_local_sources/CX4_compat.vhd:758:64 */
  assign n1439 = n1438 ? 24'b111111101111111111111111 : n1444;
  /*# build/core_local_sources/CX4_compat.vhd:760:43 */
  assign n1441 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:760:56 */
  assign n1443 = n1441 == 8'b01011110;
  /*# build/core_local_sources/CX4_compat.vhd:759:64 */
  assign n1444 = n1443 ? 24'b000000000000000100000000 : n1449;
  /*# build/core_local_sources/CX4_compat.vhd:761:43 */
  assign n1446 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:761:56 */
  assign n1448 = n1446 == 8'b01011111;
  /*# build/core_local_sources/CX4_compat.vhd:760:64 */
  assign n1449 = n1448 ? 24'b000000001111111011111111 : n1454;
  /*# build/core_local_sources/CX4_compat.vhd:762:29 */
  assign n1450 = gpr[383:360]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:762:40 */
  assign n1451 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:762:53 */
  assign n1453 = n1451 == 8'b01100000;
  /*# build/core_local_sources/CX4_compat.vhd:761:64 */
  assign n1454 = n1453 ? n1450 : n1459;
  /*# build/core_local_sources/CX4_compat.vhd:763:29 */
  assign n1455 = gpr[359:336]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:763:40 */
  assign n1456 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:763:53 */
  assign n1458 = n1456 == 8'b01100001;
  /*# build/core_local_sources/CX4_compat.vhd:762:61 */
  assign n1459 = n1458 ? n1455 : n1464;
  /*# build/core_local_sources/CX4_compat.vhd:764:29 */
  assign n1460 = gpr[335:312]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:764:40 */
  assign n1461 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:764:53 */
  assign n1463 = n1461 == 8'b01100010;
  /*# build/core_local_sources/CX4_compat.vhd:763:61 */
  assign n1464 = n1463 ? n1460 : n1469;
  /*# build/core_local_sources/CX4_compat.vhd:765:29 */
  assign n1465 = gpr[311:288]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:765:40 */
  assign n1466 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:765:53 */
  assign n1468 = n1466 == 8'b01100011;
  /*# build/core_local_sources/CX4_compat.vhd:764:61 */
  assign n1469 = n1468 ? n1465 : n1474;
  /*# build/core_local_sources/CX4_compat.vhd:766:29 */
  assign n1470 = gpr[287:264]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:766:40 */
  assign n1471 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:766:53 */
  assign n1473 = n1471 == 8'b01100100;
  /*# build/core_local_sources/CX4_compat.vhd:765:61 */
  assign n1474 = n1473 ? n1470 : n1479;
  /*# build/core_local_sources/CX4_compat.vhd:767:29 */
  assign n1475 = gpr[263:240]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:767:40 */
  assign n1476 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:767:53 */
  assign n1478 = n1476 == 8'b01100101;
  /*# build/core_local_sources/CX4_compat.vhd:766:61 */
  assign n1479 = n1478 ? n1475 : n1484;
  /*# build/core_local_sources/CX4_compat.vhd:768:29 */
  assign n1480 = gpr[239:216]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:768:40 */
  assign n1481 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:768:53 */
  assign n1483 = n1481 == 8'b01100110;
  /*# build/core_local_sources/CX4_compat.vhd:767:61 */
  assign n1484 = n1483 ? n1480 : n1489;
  /*# build/core_local_sources/CX4_compat.vhd:769:29 */
  assign n1485 = gpr[215:192]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:769:40 */
  assign n1486 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:769:53 */
  assign n1488 = n1486 == 8'b01100111;
  /*# build/core_local_sources/CX4_compat.vhd:768:61 */
  assign n1489 = n1488 ? n1485 : n1494;
  /*# build/core_local_sources/CX4_compat.vhd:770:29 */
  assign n1490 = gpr[191:168]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:770:40 */
  assign n1491 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:770:53 */
  assign n1493 = n1491 == 8'b01101000;
  /*# build/core_local_sources/CX4_compat.vhd:769:61 */
  assign n1494 = n1493 ? n1490 : n1499;
  /*# build/core_local_sources/CX4_compat.vhd:771:29 */
  assign n1495 = gpr[167:144]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:771:40 */
  assign n1496 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:771:53 */
  assign n1498 = n1496 == 8'b01101001;
  /*# build/core_local_sources/CX4_compat.vhd:770:61 */
  assign n1499 = n1498 ? n1495 : n1504;
  /*# build/core_local_sources/CX4_compat.vhd:772:29 */
  assign n1500 = gpr[143:120]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:772:41 */
  assign n1501 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:772:54 */
  assign n1503 = n1501 == 8'b01101010;
  /*# build/core_local_sources/CX4_compat.vhd:771:61 */
  assign n1504 = n1503 ? n1500 : n1509;
  /*# build/core_local_sources/CX4_compat.vhd:773:29 */
  assign n1505 = gpr[119:96]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:773:41 */
  assign n1506 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:773:54 */
  assign n1508 = n1506 == 8'b01101011;
  /*# build/core_local_sources/CX4_compat.vhd:772:62 */
  assign n1509 = n1508 ? n1505 : n1514;
  /*# build/core_local_sources/CX4_compat.vhd:774:29 */
  assign n1510 = gpr[95:72]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:774:41 */
  assign n1511 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:774:54 */
  assign n1513 = n1511 == 8'b01101100;
  /*# build/core_local_sources/CX4_compat.vhd:773:62 */
  assign n1514 = n1513 ? n1510 : n1519;
  /*# build/core_local_sources/CX4_compat.vhd:775:29 */
  assign n1515 = gpr[71:48]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:775:41 */
  assign n1516 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:775:54 */
  assign n1518 = n1516 == 8'b01101101;
  /*# build/core_local_sources/CX4_compat.vhd:774:62 */
  assign n1519 = n1518 ? n1515 : n1524;
  /*# build/core_local_sources/CX4_compat.vhd:776:29 */
  assign n1520 = gpr[47:24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:776:41 */
  assign n1521 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:776:54 */
  assign n1523 = n1521 == 8'b01101110;
  /*# build/core_local_sources/CX4_compat.vhd:775:62 */
  assign n1524 = n1523 ? n1520 : n1529;
  /*# build/core_local_sources/CX4_compat.vhd:777:29 */
  assign n1525 = gpr[23:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:777:41 */
  assign n1526 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:777:54 */
  assign n1528 = n1526 == 8'b01101111;
  /*# build/core_local_sources/CX4_compat.vhd:776:62 */
  assign n1529 = n1528 ? n1525 : 24'b000000000000000000000000;
  /*# build/core_local_sources/CX4_compat.vhd:780:45 */
  assign n1531 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:780:58 */
  assign n1533 = n1531 == 2'b00;
  /*# build/core_local_sources/CX4_compat.vhd:780:38 */
  assign n1534 = n1533 ? a : n1541;
  /*# build/core_local_sources/CX4_compat.vhd:781:28 */
  assign n1535 = a[22:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:781:41 */
  assign n1537 = {n1535, 1'b0};
  /*# build/core_local_sources/CX4_compat.vhd:781:55 */
  assign n1538 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:781:68 */
  assign n1540 = n1538 == 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:780:65 */
  assign n1541 = n1540 ? n1537 : n1548;
  /*# build/core_local_sources/CX4_compat.vhd:782:28 */
  assign n1542 = a[15:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:782:41 */
  assign n1544 = {n1542, 8'b00000000};
  /*# build/core_local_sources/CX4_compat.vhd:782:55 */
  assign n1545 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:782:68 */
  assign n1547 = n1545 == 2'b10;
  /*# build/core_local_sources/CX4_compat.vhd:781:75 */
  assign n1548 = n1547 ? n1544 : n1551;
  /*# build/core_local_sources/CX4_compat.vhd:783:28 */
  assign n1549 = a[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:783:40 */
  assign n1551 = {n1549, 16'b0000000000000000};
  /*# build/core_local_sources/CX4_compat.vhd:791:25 */
  assign n1556 = inst == 5'b01100;
  /*# build/core_local_sources/CX4_compat.vhd:792:32 */
  assign n1557 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:794:71 */
  assign n1559 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:794:96 */
  assign n1561 = {1'b0, rdb};
  /*# build/core_local_sources/CX4_compat.vhd:794:89 */
  assign n1562 = n1559 + n1561;
  /*# build/core_local_sources/CX4_compat.vhd:793:33 */
  assign n1564 = n1557 == 3'b000;
  /*# build/core_local_sources/CX4_compat.vhd:796:71 */
  assign n1566 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:796:119 */
  assign n1567 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:796:106 */
  assign n1569 = {17'b00000000000000000, n1567};
  /*# build/core_local_sources/CX4_compat.vhd:796:89 */
  assign n1570 = n1566 + n1569;
  /*# build/core_local_sources/CX4_compat.vhd:795:33 */
  assign n1572 = n1557 == 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:798:71 */
  assign n1574 = {1'b0, rdb};
  /*# build/core_local_sources/CX4_compat.vhd:798:95 */
  assign n1576 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:798:88 */
  assign n1577 = n1574 - n1576;
  /*# build/core_local_sources/CX4_compat.vhd:797:33 */
  assign n1579 = n1557 == 3'b010;
  /*# build/core_local_sources/CX4_compat.vhd:800:94 */
  assign n1580 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:800:81 */
  assign n1582 = {17'b00000000000000000, n1580};
  /*# build/core_local_sources/CX4_compat.vhd:800:116 */
  assign n1584 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:800:109 */
  assign n1585 = n1582 - n1584;
  /*# build/core_local_sources/CX4_compat.vhd:799:33 */
  assign n1587 = n1557 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:802:71 */
  assign n1589 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:802:96 */
  assign n1591 = {1'b0, rdb};
  /*# build/core_local_sources/CX4_compat.vhd:802:89 */
  assign n1592 = n1589 - n1591;
  /*# build/core_local_sources/CX4_compat.vhd:801:33 */
  assign n1594 = n1557 == 3'b100;
  /*# build/core_local_sources/CX4_compat.vhd:804:71 */
  assign n1596 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:804:119 */
  assign n1597 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:804:106 */
  assign n1599 = {17'b00000000000000000, n1597};
  /*# build/core_local_sources/CX4_compat.vhd:804:89 */
  assign n1600 = n1596 - n1599;
  /*# build/core_local_sources/CX4_compat.vhd:803:33 */
  assign n1602 = n1557 == 3'b101;
  /*# build/core_local_sources/CX4_compat.vhd:792:25 */
  assign n1603 = {n1602, n1594, n1587, n1579, n1572, n1564};
  /*# build/core_local_sources/CX4_compat.vhd:792:25 */
  always @*
    case (n1603)
      6'b100000: n1605 = n1600;
      6'b010000: n1605 = n1592;
      6'b001000: n1605 = n1585;
      6'b000100: n1605 = n1577;
      6'b000010: n1605 = n1570;
      6'b000001: n1605 = n1562;
      default: n1605 = 25'b0000000000000000000000000;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:808:37 */
  assign n1606 = n1605[23:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:809:37 */
  assign n1607 = n1605[24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:810:28 */
  assign n1609 = inst == 5'b01110;
  /*# build/core_local_sources/CX4_compat.vhd:811:32 */
  assign n1610 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:813:59 */
  assign n1611 = ~rdb;
  /*# build/core_local_sources/CX4_compat.vhd:813:54 */
  assign n1612 = sh_a ^ n1611;
  /*# build/core_local_sources/CX4_compat.vhd:812:33 */
  assign n1614 = n1610 == 3'b000;
  /*# build/core_local_sources/CX4_compat.vhd:815:76 */
  assign n1615 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:815:72 */
  assign n1617 = {16'b0000000000000000, n1615};
  /*# build/core_local_sources/CX4_compat.vhd:815:59 */
  assign n1618 = ~n1617;
  /*# build/core_local_sources/CX4_compat.vhd:815:54 */
  assign n1619 = sh_a ^ n1618;
  /*# build/core_local_sources/CX4_compat.vhd:814:33 */
  assign n1621 = n1610 == 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:817:54 */
  assign n1622 = sh_a ^ rdb;
  /*# build/core_local_sources/CX4_compat.vhd:816:33 */
  assign n1624 = n1610 == 3'b010;
  /*# build/core_local_sources/CX4_compat.vhd:819:71 */
  assign n1625 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:819:67 */
  assign n1627 = {16'b0000000000000000, n1625};
  /*# build/core_local_sources/CX4_compat.vhd:819:54 */
  assign n1628 = sh_a ^ n1627;
  /*# build/core_local_sources/CX4_compat.vhd:818:33 */
  assign n1630 = n1610 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:821:54 */
  assign n1631 = sh_a & rdb;
  /*# build/core_local_sources/CX4_compat.vhd:820:33 */
  assign n1633 = n1610 == 3'b100;
  /*# build/core_local_sources/CX4_compat.vhd:823:71 */
  assign n1634 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:823:67 */
  assign n1636 = {16'b0000000000000000, n1634};
  /*# build/core_local_sources/CX4_compat.vhd:823:54 */
  assign n1637 = sh_a & n1636;
  /*# build/core_local_sources/CX4_compat.vhd:822:33 */
  assign n1639 = n1610 == 3'b101;
  /*# build/core_local_sources/CX4_compat.vhd:825:54 */
  assign n1640 = sh_a | rdb;
  /*# build/core_local_sources/CX4_compat.vhd:824:33 */
  assign n1642 = n1610 == 3'b110;
  /*# build/core_local_sources/CX4_compat.vhd:827:70 */
  assign n1643 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:827:66 */
  assign n1645 = {16'b0000000000000000, n1643};
  /*# build/core_local_sources/CX4_compat.vhd:827:54 */
  assign n1646 = sh_a | n1645;
  /*# build/core_local_sources/CX4_compat.vhd:826:33 */
  assign n1648 = n1610 == 3'b111;
  /*# build/core_local_sources/CX4_compat.vhd:811:25 */
  assign n1649 = {n1648, n1642, n1639, n1633, n1630, n1624, n1621, n1614};
  /*# build/core_local_sources/CX4_compat.vhd:811:25 */
  always @*
    case (n1649)
      8'b10000000: n1651 = n1646;
      8'b01000000: n1651 = n1640;
      8'b00100000: n1651 = n1637;
      8'b00010000: n1651 = n1631;
      8'b00001000: n1651 = n1628;
      8'b00000100: n1651 = n1622;
      8'b00000010: n1651 = n1619;
      8'b00000001: n1651 = n1612;
      default: n1651 = 24'b000000000000000000000000;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:830:28 */
  assign n1653 = inst == 5'b01111;
  /*# build/core_local_sources/CX4_compat.vhd:831:32 */
  assign n1654 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:833:114 */
  assign n1655 = rdb[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:833:91 */
  assign n1656 = {26'b0, n1655};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:833:66 */
  assign n1657 = a >> n1656;
  /*# build/core_local_sources/CX4_compat.vhd:832:33 */
  assign n1659 = n1654 == 3'b000;
  /*# build/core_local_sources/CX4_compat.vhd:835:113 */
  assign n1660 = ir[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:835:91 */
  assign n1661 = {26'b0, n1660};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:835:66 */
  assign n1662 = a >> n1661;
  /*# build/core_local_sources/CX4_compat.vhd:834:33 */
  assign n1664 = n1654 == 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:837:112 */
  assign n1665 = rdb[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:837:89 */
  assign n1666 = {26'b0, n1665};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:837:66 */
  assign n1667 = $signed(a) >>> n1666;
  /*# build/core_local_sources/CX4_compat.vhd:836:33 */
  assign n1669 = n1654 == 3'b010;
  /*# build/core_local_sources/CX4_compat.vhd:839:111 */
  assign n1670 = ir[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:839:89 */
  assign n1671 = {26'b0, n1670};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:839:66 */
  assign n1672 = $signed(a) >>> n1671;
  /*# build/core_local_sources/CX4_compat.vhd:838:33 */
  assign n1674 = n1654 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:841:115 */
  assign n1675 = rdb[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:841:92 */
  assign n1676 = {26'b0, n1675};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:840:33 */
  assign n1679 = n1654 == 3'b100;
  /*# build/core_local_sources/CX4_compat.vhd:843:114 */
  assign n1680 = ir[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:843:92 */
  assign n1681 = {26'b0, n1680};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:842:33 */
  assign n1684 = n1654 == 3'b101;
  /*# build/core_local_sources/CX4_compat.vhd:845:113 */
  assign n1685 = rdb[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:845:90 */
  assign n1686 = {26'b0, n1685};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:845:66 */
  assign n1687 = a << n1686;
  /*# build/core_local_sources/CX4_compat.vhd:844:33 */
  assign n1689 = n1654 == 3'b110;
  /*# build/core_local_sources/CX4_compat.vhd:847:112 */
  assign n1690 = ir[4:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:847:90 */
  assign n1691 = {26'b0, n1690};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:847:66 */
  assign n1692 = a << n1691;
  /*# build/core_local_sources/CX4_compat.vhd:846:33 */
  assign n1694 = n1654 == 3'b111;
  /*# build/core_local_sources/CX4_compat.vhd:831:25 */
  assign n1695 = {n1694, n1689, n1684, n1679, n1674, n1669, n1664, n1659};
  /*# build/core_local_sources/CX4_compat.vhd:831:25 */
  always @*
    case (n1695)
      8'b10000000: n1697 = n1692;
      8'b01000000: n1697 = n1687;
      8'b00100000: n1697 = n3492;
      8'b00010000: n1697 = n3487;
      8'b00001000: n1697 = n1672;
      8'b00000100: n1697 = n1667;
      8'b00000010: n1697 = n1662;
      8'b00000001: n1697 = n1657;
      default: n1697 = 24'b000000000000000000000000;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:850:28 */
  assign n1699 = inst == 5'b00111;
  /*# build/core_local_sources/CX4_compat.vhd:851:32 */
  assign n1700 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:853:71 */
  assign n1702 = {1'b0, rdb};
  /*# build/core_local_sources/CX4_compat.vhd:853:95 */
  assign n1704 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:853:88 */
  assign n1705 = n1702 - n1704;
  /*# build/core_local_sources/CX4_compat.vhd:852:33 */
  assign n1707 = n1700 == 3'b010;
  /*# build/core_local_sources/CX4_compat.vhd:855:94 */
  assign n1708 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:855:81 */
  assign n1710 = {17'b00000000000000000, n1708};
  /*# build/core_local_sources/CX4_compat.vhd:855:116 */
  assign n1712 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:855:109 */
  assign n1713 = n1710 - n1712;
  /*# build/core_local_sources/CX4_compat.vhd:854:33 */
  assign n1715 = n1700 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:857:71 */
  assign n1717 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:857:96 */
  assign n1719 = {1'b0, rdb};
  /*# build/core_local_sources/CX4_compat.vhd:857:89 */
  assign n1720 = n1717 - n1719;
  /*# build/core_local_sources/CX4_compat.vhd:856:33 */
  assign n1722 = n1700 == 3'b100;
  /*# build/core_local_sources/CX4_compat.vhd:859:71 */
  assign n1724 = {1'b0, sh_a};
  /*# build/core_local_sources/CX4_compat.vhd:859:119 */
  assign n1725 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:859:106 */
  assign n1727 = {17'b00000000000000000, n1725};
  /*# build/core_local_sources/CX4_compat.vhd:859:89 */
  assign n1728 = n1724 - n1727;
  /*# build/core_local_sources/CX4_compat.vhd:858:33 */
  assign n1730 = n1700 == 3'b101;
  /*# build/core_local_sources/CX4_compat.vhd:851:25 */
  assign n1731 = {n1730, n1722, n1715, n1707};
  /*# build/core_local_sources/CX4_compat.vhd:851:25 */
  always @*
    case (n1731)
      4'b1000: n1733 = n1728;
      4'b0100: n1733 = n1720;
      4'b0010: n1733 = n1713;
      4'b0001: n1733 = n1705;
      default: n1733 = 25'b0000000000000000000000000;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:863:37 */
  assign n1734 = n1733[23:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:864:37 */
  assign n1735 = n1733[24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:865:28 */
  assign n1737 = inst == 5'b01000;
  /*# build/core_local_sources/CX4_compat.vhd:866:30 */
  assign n1738 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:866:43 */
  assign n1740 = n1738 == 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1741 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1742 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1743 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1744 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1745 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1746 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1747 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1748 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1749 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1750 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1751 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1752 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1753 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1754 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1755 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:54 */
  assign n1756 = a[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:41 */
  assign n1757 = {n1741, n1742, n1743, n1744, n1745, n1746, n1747, n1748, n1749, n1750, n1751, n1752, n1753, n1754, n1755, n1756};
  /*# build/core_local_sources/CX4_compat.vhd:867:62 */
  assign n1758 = a[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:867:59 */
  assign n1759 = {n1757, n1758};
  /*# build/core_local_sources/CX4_compat.vhd:868:33 */
  assign n1760 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:868:46 */
  assign n1762 = n1760 == 2'b10;
  /*# build/core_local_sources/CX4_compat.vhd:869:53 */
  assign n1763 = a[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:53 */
  assign n1764 = a[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:53 */
  assign n1765 = a[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:53 */
  assign n1766 = a[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:53 */
  assign n1767 = a[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:53 */
  assign n1768 = a[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:53 */
  assign n1769 = a[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:53 */
  assign n1770 = a[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:41 */
  assign n1771 = {n1763, n1764, n1765, n1766, n1767, n1768, n1769, n1770};
  /*# build/core_local_sources/CX4_compat.vhd:869:62 */
  assign n1772 = a[15:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:869:59 */
  assign n1773 = {n1771, n1772};
  /*# build/core_local_sources/CX4_compat.vhd:868:25 */
  assign n1775 = n1762 ? n1773 : 24'b000000000000000000000000;
  /*# build/core_local_sources/CX4_compat.vhd:866:25 */
  assign n1776 = n1740 ? n1759 : n1775;
  /*# build/core_local_sources/CX4_compat.vhd:865:17 */
  assign n1778 = n1737 ? n1776 : 24'b000000000000000000000000;
  /*# build/core_local_sources/CX4_compat.vhd:850:17 */
  assign n1779 = n1699 ? n1734 : n1778;
  /*# build/core_local_sources/CX4_compat.vhd:850:17 */
  assign n1781 = n1699 ? n1735 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:830:17 */
  assign n1783 = n1653 ? n1697 : n1779;
  /*# build/core_local_sources/CX4_compat.vhd:830:17 */
  assign n1785 = n1653 ? 1'b0 : n1781;
  /*# build/core_local_sources/CX4_compat.vhd:810:17 */
  assign n1787 = n1609 ? n1651 : n1783;
  /*# build/core_local_sources/CX4_compat.vhd:810:17 */
  assign n1789 = n1609 ? 1'b0 : n1785;
  /*# build/core_local_sources/CX4_compat.vhd:791:17 */
  assign n1791 = n1556 ? n1606 : n1787;
  /*# build/core_local_sources/CX4_compat.vhd:791:17 */
  assign n1793 = n1556 ? n1607 : n1789;
  /*# build/core_local_sources/CX4_compat.vhd:877:26 */
  assign n1799 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:881:41 */
  assign n1802 = inst == 5'b01100;
  /*# build/core_local_sources/CX4_compat.vhd:881:60 */
  assign n1804 = inst == 5'b01110;
  /*# build/core_local_sources/CX4_compat.vhd:881:52 */
  assign n1805 = n1802 | n1804;
  /*# build/core_local_sources/CX4_compat.vhd:881:76 */
  assign n1807 = inst == 5'b01111;
  /*# build/core_local_sources/CX4_compat.vhd:881:68 */
  assign n1808 = n1805 | n1807;
  /*# build/core_local_sources/CX4_compat.vhd:881:94 */
  assign n1810 = inst == 5'b00111;
  /*# build/core_local_sources/CX4_compat.vhd:881:86 */
  assign n1811 = n1808 | n1810;
  /*# build/core_local_sources/CX4_compat.vhd:882:62 */
  assign n1812 = alur[23]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:883:49 */
  assign n1814 = alur == 24'b000000000000000000000000;
  /*# build/core_local_sources/CX4_compat.vhd:883:41 */
  assign n1817 = n1814 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:881:33 */
  assign n1818 = {n1812, n1817};
  /*# build/core_local_sources/CX4_compat.vhd:89:16 */
  assign n1819 = flags[1:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:881:33 */
  assign n1820 = n1811 ? n1818 : n1819;
  /*# build/core_local_sources/CX4_compat.vhd:890:41 */
  assign n1822 = inst == 5'b01100;
  /*# build/core_local_sources/CX4_compat.vhd:891:48 */
  assign n1823 = ir[12:11]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:892:49 */
  assign n1825 = n1823 == 2'b00;
  /*# build/core_local_sources/CX4_compat.vhd:895:74 */
  assign n1826 = ~aluc;
  /*# build/core_local_sources/CX4_compat.vhd:894:49 */
  assign n1828 = n1823 == 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:894:59 */
  assign n1830 = n1823 == 2'b10;
  /*# build/core_local_sources/CX4_compat.vhd:894:59 */
  assign n1831 = n1828 | n1830;
  /*# build/core_local_sources/CX4_compat.vhd:891:41 */
  assign n1832 = {n1831, n1825};
  /*# build/core_local_sources/CX4_compat.vhd:89:16 */
  assign n1833 = flags[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:891:41 */
  always @*
    case (n1832)
      2'b10: n1834 = n1826;
      2'b01: n1834 = aluc;
      default: n1834 = n1833;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:898:44 */
  assign n1836 = inst == 5'b00111;
  /*# build/core_local_sources/CX4_compat.vhd:899:58 */
  assign n1837 = ~aluc;
  /*# build/core_local_sources/CX4_compat.vhd:89:16 */
  assign n1838 = flags[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:898:33 */
  assign n1839 = n1836 ? n1837 : n1838;
  /*# build/core_local_sources/CX4_compat.vhd:890:33 */
  assign n1840 = n1822 ? n1834 : n1839;
  /*# build/core_local_sources/CX4_compat.vhd:880:25 */
  assign n1842 = {1'b0, n1840, n1820};
  /*# build/core_local_sources/CX4_compat.vhd:880:25 */
  assign n1843 = cpu_en ? n1842 : flags;
  /*# build/core_local_sources/CX4_compat.vhd:905:42 */
  assign n1844 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:906:66 */
  assign n1845 = di[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:906:41 */
  assign n1847 = n1844 == 8'b00000011;
  /*# build/core_local_sources/CX4_compat.vhd:905:33 */
  always @*
    case (n1847)
      1'b1: n1848 = n1845;
      default: n1848 = n1843;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:904:25 */
  assign n1849 = ss_wr ? n1848 : n1843;
  /*# build/core_local_sources/CX4_compat.vhd:917:26 */
  assign n1857 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:923:50 */
  assign n1860 = inst == 5'b01101;
  /*# build/core_local_sources/CX4_compat.vhd:923:41 */
  assign n1861 = n1860 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:925:38 */
  assign n1862 = ir[10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:925:43 */
  assign n1863 = ~n1862;
  /*# build/core_local_sources/CX4_compat.vhd:928:74 */
  assign n1864 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:928:56 */
  assign n1865 = {16'b0, n1864};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:925:33 */
  assign n1866 = n1863 ? rdb : n1865;
  /*# build/core_local_sources/CX4_compat.vhd:923:25 */
  assign n1867 = n1861 ? a : mula;
  /*# build/core_local_sources/CX4_compat.vhd:923:25 */
  assign n1868 = n1861 ? n1866 : mulb;
  /*# build/core_local_sources/CX4_compat.vhd:932:49 */
  assign n1869 = ~suspend;
  /*# build/core_local_sources/CX4_compat.vhd:932:37 */
  assign n1870 = n1869 & en;
  /*# build/core_local_sources/CX4_compat.vhd:933:46 */
  assign n1871 = {{24{mula[23]}}, mula}; // sext
  /*# build/core_local_sources/CX4_compat.vhd:933:46 */
  assign n1872 = {{24{mulb[23]}}, mulb}; // sext
  /*# build/core_local_sources/CX4_compat.vhd:933:46 */
  assign n1873 = $signed(n1871) * $signed(n1872); // smul
  /*# build/core_local_sources/CX4_compat.vhd:934:62 */
  assign n1874 = n1873[23:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:935:62 */
  assign n1875 = n1873[47:24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:932:25 */
  assign n1876 = n1870 ? n1874 : macl;
  /*# build/core_local_sources/CX4_compat.vhd:932:25 */
  assign n1877 = n1870 ? n1875 : mach;
  /*# build/core_local_sources/CX4_compat.vhd:938:42 */
  assign n1879 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:939:41 */
  assign n1881 = n1879 == 8'b00100010;
  /*# build/core_local_sources/CX4_compat.vhd:940:41 */
  assign n1883 = n1879 == 8'b00100011;
  /*# build/core_local_sources/CX4_compat.vhd:941:41 */
  assign n1885 = n1879 == 8'b00100100;
  /*# build/core_local_sources/CX4_compat.vhd:942:41 */
  assign n1887 = n1879 == 8'b00100101;
  /*# build/core_local_sources/CX4_compat.vhd:943:41 */
  assign n1889 = n1879 == 8'b00100110;
  /*# build/core_local_sources/CX4_compat.vhd:944:41 */
  assign n1891 = n1879 == 8'b00100111;
  /*# build/core_local_sources/CX4_compat.vhd:945:41 */
  assign n1893 = n1879 == 8'b00101000;
  /*# build/core_local_sources/CX4_compat.vhd:946:41 */
  assign n1895 = n1879 == 8'b00101001;
  /*# build/core_local_sources/CX4_compat.vhd:947:41 */
  assign n1897 = n1879 == 8'b00101010;
  /*# build/core_local_sources/CX4_compat.vhd:948:41 */
  assign n1899 = n1879 == 8'b00101011;
  /*# build/core_local_sources/CX4_compat.vhd:949:41 */
  assign n1901 = n1879 == 8'b00101100;
  /*# build/core_local_sources/CX4_compat.vhd:950:41 */
  assign n1903 = n1879 == 8'b00101101;
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  assign n1904 = {n1903, n1901, n1899, n1897, n1895, n1893, n1891, n1889, n1887, n1885, n1883, n1881};
  /*# build/core_local_sources/CX4_compat.vhd:97:16 */
  assign n1905 = n1876[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1906 = n1905;
      12'b010000000000: n1906 = n1905;
      12'b001000000000: n1906 = n1905;
      12'b000100000000: n1906 = n1905;
      12'b000010000000: n1906 = n1905;
      12'b000001000000: n1906 = n1905;
      12'b000000100000: n1906 = n1905;
      12'b000000010000: n1906 = n1905;
      12'b000000001000: n1906 = n1905;
      12'b000000000100: n1906 = n1905;
      12'b000000000010: n1906 = n1905;
      12'b000000000001: n1906 = di;
      default: n1906 = n1905;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:97:16 */
  assign n1907 = n1876[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1908 = n1907;
      12'b010000000000: n1908 = n1907;
      12'b001000000000: n1908 = n1907;
      12'b000100000000: n1908 = n1907;
      12'b000010000000: n1908 = n1907;
      12'b000001000000: n1908 = n1907;
      12'b000000100000: n1908 = n1907;
      12'b000000010000: n1908 = n1907;
      12'b000000001000: n1908 = n1907;
      12'b000000000100: n1908 = n1907;
      12'b000000000010: n1908 = di;
      12'b000000000001: n1908 = n1907;
      default: n1908 = n1907;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:97:16 */
  assign n1909 = n1876[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1910 = n1909;
      12'b010000000000: n1910 = n1909;
      12'b001000000000: n1910 = n1909;
      12'b000100000000: n1910 = n1909;
      12'b000010000000: n1910 = n1909;
      12'b000001000000: n1910 = n1909;
      12'b000000100000: n1910 = n1909;
      12'b000000010000: n1910 = n1909;
      12'b000000001000: n1910 = n1909;
      12'b000000000100: n1910 = di;
      12'b000000000010: n1910 = n1909;
      12'b000000000001: n1910 = n1909;
      default: n1910 = n1909;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:97:22 */
  assign n1911 = n1877[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1912 = n1911;
      12'b010000000000: n1912 = n1911;
      12'b001000000000: n1912 = n1911;
      12'b000100000000: n1912 = n1911;
      12'b000010000000: n1912 = n1911;
      12'b000001000000: n1912 = n1911;
      12'b000000100000: n1912 = n1911;
      12'b000000010000: n1912 = n1911;
      12'b000000001000: n1912 = di;
      12'b000000000100: n1912 = n1911;
      12'b000000000010: n1912 = n1911;
      12'b000000000001: n1912 = n1911;
      default: n1912 = n1911;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:97:22 */
  assign n1913 = n1877[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1914 = n1913;
      12'b010000000000: n1914 = n1913;
      12'b001000000000: n1914 = n1913;
      12'b000100000000: n1914 = n1913;
      12'b000010000000: n1914 = n1913;
      12'b000001000000: n1914 = n1913;
      12'b000000100000: n1914 = n1913;
      12'b000000010000: n1914 = di;
      12'b000000001000: n1914 = n1913;
      12'b000000000100: n1914 = n1913;
      12'b000000000010: n1914 = n1913;
      12'b000000000001: n1914 = n1913;
      default: n1914 = n1913;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:97:22 */
  assign n1915 = n1877[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1916 = n1915;
      12'b010000000000: n1916 = n1915;
      12'b001000000000: n1916 = n1915;
      12'b000100000000: n1916 = n1915;
      12'b000010000000: n1916 = n1915;
      12'b000001000000: n1916 = n1915;
      12'b000000100000: n1916 = di;
      12'b000000010000: n1916 = n1915;
      12'b000000001000: n1916 = n1915;
      12'b000000000100: n1916 = n1915;
      12'b000000000010: n1916 = n1915;
      12'b000000000001: n1916 = n1915;
      default: n1916 = n1915;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:125:16 */
  assign n1917 = n1867[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1918 = n1917;
      12'b010000000000: n1918 = n1917;
      12'b001000000000: n1918 = n1917;
      12'b000100000000: n1918 = n1917;
      12'b000010000000: n1918 = n1917;
      12'b000001000000: n1918 = di;
      12'b000000100000: n1918 = n1917;
      12'b000000010000: n1918 = n1917;
      12'b000000001000: n1918 = n1917;
      12'b000000000100: n1918 = n1917;
      12'b000000000010: n1918 = n1917;
      12'b000000000001: n1918 = n1917;
      default: n1918 = n1917;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:125:16 */
  assign n1919 = n1867[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1920 = n1919;
      12'b010000000000: n1920 = n1919;
      12'b001000000000: n1920 = n1919;
      12'b000100000000: n1920 = n1919;
      12'b000010000000: n1920 = di;
      12'b000001000000: n1920 = n1919;
      12'b000000100000: n1920 = n1919;
      12'b000000010000: n1920 = n1919;
      12'b000000001000: n1920 = n1919;
      12'b000000000100: n1920 = n1919;
      12'b000000000010: n1920 = n1919;
      12'b000000000001: n1920 = n1919;
      default: n1920 = n1919;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:125:16 */
  assign n1921 = n1867[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1922 = n1921;
      12'b010000000000: n1922 = n1921;
      12'b001000000000: n1922 = n1921;
      12'b000100000000: n1922 = di;
      12'b000010000000: n1922 = n1921;
      12'b000001000000: n1922 = n1921;
      12'b000000100000: n1922 = n1921;
      12'b000000010000: n1922 = n1921;
      12'b000000001000: n1922 = n1921;
      12'b000000000100: n1922 = n1921;
      12'b000000000010: n1922 = n1921;
      12'b000000000001: n1922 = n1921;
      default: n1922 = n1921;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:125:22 */
  assign n1923 = n1868[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1924 = n1923;
      12'b010000000000: n1924 = n1923;
      12'b001000000000: n1924 = di;
      12'b000100000000: n1924 = n1923;
      12'b000010000000: n1924 = n1923;
      12'b000001000000: n1924 = n1923;
      12'b000000100000: n1924 = n1923;
      12'b000000010000: n1924 = n1923;
      12'b000000001000: n1924 = n1923;
      12'b000000000100: n1924 = n1923;
      12'b000000000010: n1924 = n1923;
      12'b000000000001: n1924 = n1923;
      default: n1924 = n1923;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:125:22 */
  assign n1925 = n1868[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1926 = n1925;
      12'b010000000000: n1926 = di;
      12'b001000000000: n1926 = n1925;
      12'b000100000000: n1926 = n1925;
      12'b000010000000: n1926 = n1925;
      12'b000001000000: n1926 = n1925;
      12'b000000100000: n1926 = n1925;
      12'b000000010000: n1926 = n1925;
      12'b000000001000: n1926 = n1925;
      12'b000000000100: n1926 = n1925;
      12'b000000000010: n1926 = n1925;
      12'b000000000001: n1926 = n1925;
      default: n1926 = n1925;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:125:22 */
  assign n1927 = n1868[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:938:33 */
  always @*
    case (n1904)
      12'b100000000000: n1928 = di;
      12'b010000000000: n1928 = n1927;
      12'b001000000000: n1928 = n1927;
      12'b000100000000: n1928 = n1927;
      12'b000010000000: n1928 = n1927;
      12'b000001000000: n1928 = n1927;
      12'b000000100000: n1928 = n1927;
      12'b000000010000: n1928 = n1927;
      12'b000000001000: n1928 = n1927;
      12'b000000000100: n1928 = n1927;
      12'b000000000010: n1928 = n1927;
      12'b000000000001: n1928 = n1927;
      default: n1928 = n1927;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:937:25 */
  assign n1929 = {n1910, n1908, n1906};
  /*# build/core_local_sources/CX4_compat.vhd:937:25 */
  assign n1930 = ss_wr ? n1929 : n1876;
  /*# build/core_local_sources/CX4_compat.vhd:937:25 */
  assign n1931 = {n1916, n1914, n1912};
  /*# build/core_local_sources/CX4_compat.vhd:937:25 */
  assign n1932 = ss_wr ? n1931 : n1877;
  /*# build/core_local_sources/CX4_compat.vhd:937:25 */
  assign n1933 = {n1922, n1920, n1918};
  /*# build/core_local_sources/CX4_compat.vhd:937:25 */
  assign n1934 = ss_wr ? n1933 : n1867;
  /*# build/core_local_sources/CX4_compat.vhd:937:25 */
  assign n1935 = {n1928, n1926, n1924};
  /*# build/core_local_sources/CX4_compat.vhd:937:25 */
  assign n1936 = ss_wr ? n1935 : n1868;
  /*# build/core_local_sources/CX4_compat.vhd:961:26 */
  assign n1954 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:965:41 */
  assign n1957 = inst == 5'b00100;
  /*# build/core_local_sources/CX4_compat.vhd:966:46 */
  assign n1958 = ir[10:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:966:60 */
  assign n1960 = n1958 == 3'b000;
  /*# build/core_local_sources/CX4_compat.vhd:968:49 */
  assign n1961 = ir[10:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:968:63 */
  assign n1963 = n1961 == 3'b100;
  /*# build/core_local_sources/CX4_compat.vhd:969:66 */
  assign n1964 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:969:62 */
  assign n1966 = {16'b0000000000000000, n1964};
  /*# build/core_local_sources/CX4_compat.vhd:968:41 */
  assign n1967 = n1963 ? n1966 : a;
  /*# build/core_local_sources/CX4_compat.vhd:966:41 */
  assign n1968 = n1960 ? rdb : n1967;
  /*# build/core_local_sources/CX4_compat.vhd:971:44 */
  assign n1970 = inst == 5'b01100;
  /*# build/core_local_sources/CX4_compat.vhd:971:63 */
  assign n1972 = inst == 5'b01110;
  /*# build/core_local_sources/CX4_compat.vhd:971:55 */
  assign n1973 = n1970 | n1972;
  /*# build/core_local_sources/CX4_compat.vhd:971:79 */
  assign n1975 = inst == 5'b01111;
  /*# build/core_local_sources/CX4_compat.vhd:971:71 */
  assign n1976 = n1973 | n1975;
  /*# build/core_local_sources/CX4_compat.vhd:971:97 */
  assign n1978 = inst == 5'b01000;
  /*# build/core_local_sources/CX4_compat.vhd:971:89 */
  assign n1979 = n1976 | n1978;
  /*# build/core_local_sources/CX4_compat.vhd:973:44 */
  assign n1981 = inst == 5'b10010;
  /*# build/core_local_sources/CX4_compat.vhd:974:72 */
  assign n1982 = ir[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:974:50 */
  assign n1985 = 4'b1111 - n1982;
  /*# build/core_local_sources/CX4_compat.vhd:975:44 */
  assign n1989 = inst == 5'b10011;
  /*# build/core_local_sources/CX4_compat.vhd:975:33 */
  assign n1991 = n1989 ? 24'b000000000000000000000000 : a;
  /*# build/core_local_sources/CX4_compat.vhd:973:33 */
  assign n1992 = n1981 ? n3493 : n1991;
  /*# build/core_local_sources/CX4_compat.vhd:971:33 */
  assign n1993 = n1979 ? alur : n1992;
  /*# build/core_local_sources/CX4_compat.vhd:965:33 */
  assign n1994 = n1957 ? n1968 : n1993;
  /*# build/core_local_sources/CX4_compat.vhd:964:25 */
  assign n1995 = cpu_en ? n1994 : a;
  /*# build/core_local_sources/CX4_compat.vhd:980:42 */
  assign n1996 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:981:41 */
  assign n1998 = n1996 == 8'b00000000;
  /*# build/core_local_sources/CX4_compat.vhd:982:41 */
  assign n2000 = n1996 == 8'b00000001;
  /*# build/core_local_sources/CX4_compat.vhd:983:41 */
  assign n2002 = n1996 == 8'b00000010;
  /*# build/core_local_sources/CX4_compat.vhd:980:33 */
  assign n2003 = {n2002, n2000, n1998};
  /*# build/core_local_sources/CX4_compat.vhd:88:16 */
  assign n2004 = n1995[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:980:33 */
  always @*
    case (n2003)
      3'b100: n2005 = n2004;
      3'b010: n2005 = n2004;
      3'b001: n2005 = di;
      default: n2005 = n2004;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:88:16 */
  assign n2006 = n1995[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:980:33 */
  always @*
    case (n2003)
      3'b100: n2007 = n2006;
      3'b010: n2007 = di;
      3'b001: n2007 = n2006;
      default: n2007 = n2006;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:88:16 */
  assign n2008 = n1995[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:980:33 */
  always @*
    case (n2003)
      3'b100: n2009 = di;
      3'b010: n2009 = n2008;
      3'b001: n2009 = n2008;
      default: n2009 = n2008;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:979:25 */
  assign n2010 = {n2009, n2007, n2005};
  /*# build/core_local_sources/CX4_compat.vhd:979:25 */
  assign n2011 = ss_wr ? n2010 : n1995;
  /*# build/core_local_sources/CX4_compat.vhd:992:26 */
  assign n2018 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:1002:53 */
  assign n2020 = rom_access | sram_access;
  /*# build/core_local_sources/CX4_compat.vhd:1003:59 */
  assign n2022 = bus_access_cnt == 3'b000;
  /*# build/core_local_sources/CX4_compat.vhd:1008:82 */
  assign n2024 = bus_access_cnt - 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:1002:33 */
  assign n2026 = n2032 ? 1'b0 : rom_access;
  /*# build/core_local_sources/CX4_compat.vhd:1002:33 */
  assign n2028 = n2033 ? 1'b0 : sram_access;
  /*# build/core_local_sources/CX4_compat.vhd:1002:33 */
  assign n2030 = n2034 ? 1'b0 : sram_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1003:41 */
  assign n2031 = n2022 ? bus_access_cnt : n2024;
  /*# build/core_local_sources/CX4_compat.vhd:1002:33 */
  assign n2032 = n2022 & n2020;
  /*# build/core_local_sources/CX4_compat.vhd:1002:33 */
  assign n2033 = n2022 & n2020;
  /*# build/core_local_sources/CX4_compat.vhd:1002:33 */
  assign n2034 = n2022 & n2020;
  /*# build/core_local_sources/CX4_compat.vhd:1002:33 */
  assign n2035 = n2020 ? n2031 : bus_access_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:1012:41 */
  assign n2037 = inst == 5'b00100;
  /*# build/core_local_sources/CX4_compat.vhd:1013:48 */
  assign n2038 = ir[10:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1015:67 */
  assign n2039 = rdb[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1016:62 */
  assign n2040 = ir[7:1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1016:75 */
  assign n2042 = n2040 == 7'b0010111;
  /*# build/core_local_sources/CX4_compat.vhd:1018:70 */
  assign n2043 = ir[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1018:74 */
  assign n2044 = ~n2043;
  /*# build/core_local_sources/CX4_compat.vhd:1020:105 */
  assign n2046 = ws1 - 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:1023:105 */
  assign n2048 = ws2 - 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:1016:57 */
  assign n2050 = n2056 ? 1'b1 : n2026;
  /*# build/core_local_sources/CX4_compat.vhd:1018:65 */
  assign n2052 = n2044 ? n2028 : 1'b1;
  /*# build/core_local_sources/CX4_compat.vhd:1018:65 */
  assign n2054 = n2044 ? n2030 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:1018:65 */
  assign n2055 = n2044 ? n2046 : n2048;
  /*# build/core_local_sources/CX4_compat.vhd:1016:57 */
  assign n2056 = n2044 & n2042;
  /*# build/core_local_sources/CX4_compat.vhd:1016:57 */
  assign n2057 = n2042 ? n2052 : n2028;
  /*# build/core_local_sources/CX4_compat.vhd:1016:57 */
  assign n2058 = n2042 ? n2054 : n2030;
  /*# build/core_local_sources/CX4_compat.vhd:1016:57 */
  assign n2059 = n2042 ? n2055 : n2035;
  /*# build/core_local_sources/CX4_compat.vhd:1016:57 */
  assign n2060 = n2042 ? mar : ext_bus_addr;
  /*# build/core_local_sources/CX4_compat.vhd:1014:49 */
  assign n2062 = n2038 == 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:1028:90 */
  assign n2063 = ir[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1028:68 */
  assign n2066 = 4'b1111 - n2063;
  /*# build/core_local_sources/CX4_compat.vhd:1027:49 */
  assign n2070 = n2038 == 3'b010;
  /*# build/core_local_sources/CX4_compat.vhd:1030:66 */
  assign n2071 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1029:49 */
  assign n2073 = n2038 == 3'b101;
  /*# build/core_local_sources/CX4_compat.vhd:1032:76 */
  assign n2074 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1032:72 */
  assign n2076 = {16'b0000000000000000, n2074};
  /*# build/core_local_sources/CX4_compat.vhd:1031:49 */
  assign n2078 = n2038 == 3'b110;
  /*# build/core_local_sources/CX4_compat.vhd:1013:41 */
  assign n2079 = {n2078, n2073, n2070, n2062};
  /*# build/core_local_sources/CX4_compat.vhd:1013:41 */
  always @*
    case (n2079)
      4'b1000: n2080 = n2076;
      4'b0100: n2080 = mar;
      4'b0010: n2080 = n3494;
      4'b0001: n2080 = mar;
      default: n2080 = mar;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1013:41 */
  always @*
    case (n2079)
      4'b1000: n2081 = mbr;
      4'b0100: n2081 = n2071;
      4'b0010: n2081 = mbr;
      4'b0001: n2081 = n2039;
      default: n2081 = mbr;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1013:41 */
  always @*
    case (n2079)
      4'b1000: n2082 = n2026;
      4'b0100: n2082 = n2026;
      4'b0010: n2082 = n2026;
      4'b0001: n2082 = n2050;
      default: n2082 = n2026;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1013:41 */
  always @*
    case (n2079)
      4'b1000: n2083 = n2028;
      4'b0100: n2083 = n2028;
      4'b0010: n2083 = n2028;
      4'b0001: n2083 = n2057;
      default: n2083 = n2028;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1013:41 */
  always @*
    case (n2079)
      4'b1000: n2084 = n2030;
      4'b0100: n2084 = n2030;
      4'b0010: n2084 = n2030;
      4'b0001: n2084 = n2058;
      default: n2084 = n2030;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1013:41 */
  always @*
    case (n2079)
      4'b1000: n2085 = n2035;
      4'b0100: n2085 = n2035;
      4'b0010: n2085 = n2035;
      4'b0001: n2085 = n2059;
      default: n2085 = n2035;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1013:41 */
  always @*
    case (n2079)
      4'b1000: n2086 = ext_bus_addr;
      4'b0100: n2086 = ext_bus_addr;
      4'b0010: n2086 = ext_bus_addr;
      4'b0001: n2086 = n2060;
      default: n2086 = ext_bus_addr;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1035:44 */
  assign n2088 = inst == 5'b00110;
  /*# build/core_local_sources/CX4_compat.vhd:1036:79 */
  assign n2090 = mar + 24'b000000000000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:1037:44 */
  assign n2092 = inst == 5'b10100;
  /*# build/core_local_sources/CX4_compat.vhd:1038:59 */
  assign n2094 = bus_access_cnt == 3'b000;
  /*# build/core_local_sources/CX4_compat.vhd:1038:41 */
  assign n2095 = n2094 ? bus_di : mbr;
  /*# build/core_local_sources/CX4_compat.vhd:1041:44 */
  assign n2097 = inst == 5'b10001;
  /*# build/core_local_sources/CX4_compat.vhd:1042:46 */
  assign n2098 = ir[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1042:50 */
  assign n2099 = ~n2098;
  /*# build/core_local_sources/CX4_compat.vhd:1042:62 */
  assign n2100 = ir[6:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1042:75 */
  assign n2102 = n2100 == 7'b0010011;
  /*# build/core_local_sources/CX4_compat.vhd:1042:56 */
  assign n2103 = n2102 & n2099;
  /*# build/core_local_sources/CX4_compat.vhd:1044:49 */
  assign n2104 = ir[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1044:53 */
  assign n2105 = ~n2104;
  /*# build/core_local_sources/CX4_compat.vhd:1044:65 */
  assign n2106 = ir[6:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1044:78 */
  assign n2108 = n2106 == 7'b0000011;
  /*# build/core_local_sources/CX4_compat.vhd:1044:59 */
  assign n2109 = n2108 & n2105;
  /*# build/core_local_sources/CX4_compat.vhd:1045:57 */
  assign n2110 = a[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1046:49 */
  assign n2111 = ir[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1046:65 */
  assign n2112 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1046:78 */
  assign n2114 = n2112 == 8'b00101111;
  /*# build/core_local_sources/CX4_compat.vhd:1046:59 */
  assign n2115 = n2114 & n2111;
  /*# build/core_local_sources/CX4_compat.vhd:1048:81 */
  assign n2117 = ws2 - 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:1046:41 */
  assign n2119 = n2115 ? 1'b1 : n2028;
  /*# build/core_local_sources/CX4_compat.vhd:1046:41 */
  assign n2121 = n2115 ? 1'b1 : n2030;
  /*# build/core_local_sources/CX4_compat.vhd:1046:41 */
  assign n2122 = n2115 ? n2117 : n2035;
  /*# build/core_local_sources/CX4_compat.vhd:1044:41 */
  assign n2123 = n2109 ? n2110 : mbr;
  /*# build/core_local_sources/CX4_compat.vhd:1044:41 */
  assign n2124 = n2109 ? n2028 : n2119;
  /*# build/core_local_sources/CX4_compat.vhd:1044:41 */
  assign n2125 = n2109 ? n2030 : n2121;
  /*# build/core_local_sources/CX4_compat.vhd:1044:41 */
  assign n2126 = n2109 ? n2035 : n2122;
  /*# build/core_local_sources/CX4_compat.vhd:1041:33 */
  assign n2127 = n2132 ? a : mar;
  /*# build/core_local_sources/CX4_compat.vhd:1042:41 */
  assign n2128 = n2103 ? mbr : n2123;
  /*# build/core_local_sources/CX4_compat.vhd:1042:41 */
  assign n2129 = n2103 ? n2028 : n2124;
  /*# build/core_local_sources/CX4_compat.vhd:1042:41 */
  assign n2130 = n2103 ? n2030 : n2125;
  /*# build/core_local_sources/CX4_compat.vhd:1042:41 */
  assign n2131 = n2103 ? n2035 : n2126;
  /*# build/core_local_sources/CX4_compat.vhd:1041:33 */
  assign n2132 = n2103 & n2097;
  /*# build/core_local_sources/CX4_compat.vhd:1041:33 */
  assign n2133 = n2097 ? n2128 : mbr;
  /*# build/core_local_sources/CX4_compat.vhd:1041:33 */
  assign n2134 = n2097 ? n2129 : n2028;
  /*# build/core_local_sources/CX4_compat.vhd:1041:33 */
  assign n2135 = n2097 ? n2130 : n2030;
  /*# build/core_local_sources/CX4_compat.vhd:1041:33 */
  assign n2136 = n2097 ? n2131 : n2035;
  /*# build/core_local_sources/CX4_compat.vhd:1037:33 */
  assign n2137 = n2092 ? mar : n2127;
  /*# build/core_local_sources/CX4_compat.vhd:1037:33 */
  assign n2138 = n2092 ? n2095 : n2133;
  /*# build/core_local_sources/CX4_compat.vhd:1037:33 */
  assign n2139 = n2092 ? n2028 : n2134;
  /*# build/core_local_sources/CX4_compat.vhd:1037:33 */
  assign n2140 = n2092 ? n2030 : n2135;
  /*# build/core_local_sources/CX4_compat.vhd:1037:33 */
  assign n2141 = n2092 ? n2035 : n2136;
  /*# build/core_local_sources/CX4_compat.vhd:1035:33 */
  assign n2142 = n2088 ? n2090 : n2137;
  /*# build/core_local_sources/CX4_compat.vhd:1035:33 */
  assign n2143 = n2088 ? mbr : n2138;
  /*# build/core_local_sources/CX4_compat.vhd:1035:33 */
  assign n2144 = n2088 ? n2028 : n2139;
  /*# build/core_local_sources/CX4_compat.vhd:1035:33 */
  assign n2145 = n2088 ? n2030 : n2140;
  /*# build/core_local_sources/CX4_compat.vhd:1035:33 */
  assign n2146 = n2088 ? n2035 : n2141;
  /*# build/core_local_sources/CX4_compat.vhd:1012:33 */
  assign n2147 = n2037 ? n2080 : n2142;
  /*# build/core_local_sources/CX4_compat.vhd:1012:33 */
  assign n2148 = n2037 ? n2081 : n2143;
  /*# build/core_local_sources/CX4_compat.vhd:1012:33 */
  assign n2149 = n2037 ? n2082 : n2026;
  /*# build/core_local_sources/CX4_compat.vhd:1012:33 */
  assign n2150 = n2037 ? n2083 : n2144;
  /*# build/core_local_sources/CX4_compat.vhd:1012:33 */
  assign n2151 = n2037 ? n2084 : n2145;
  /*# build/core_local_sources/CX4_compat.vhd:1012:33 */
  assign n2152 = n2037 ? n2085 : n2146;
  /*# build/core_local_sources/CX4_compat.vhd:1001:25 */
  assign n2153 = n2160 ? n2086 : ext_bus_addr;
  /*# build/core_local_sources/CX4_compat.vhd:1001:25 */
  assign n2154 = cpu_en ? n2147 : mar;
  /*# build/core_local_sources/CX4_compat.vhd:1001:25 */
  assign n2155 = cpu_en ? n2148 : mbr;
  /*# build/core_local_sources/CX4_compat.vhd:1001:25 */
  assign n2156 = cpu_en ? n2149 : rom_access;
  /*# build/core_local_sources/CX4_compat.vhd:1001:25 */
  assign n2157 = cpu_en ? n2150 : sram_access;
  /*# build/core_local_sources/CX4_compat.vhd:1001:25 */
  assign n2158 = cpu_en ? n2151 : sram_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1001:25 */
  assign n2159 = cpu_en ? n2152 : bus_access_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:1001:25 */
  assign n2160 = n2037 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1054:42 */
  assign n2161 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1056:66 */
  assign n2162 = di[3]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1057:66 */
  assign n2163 = di[4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1058:66 */
  assign n2164 = di[5]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1055:41 */
  assign n2166 = n2161 == 8'b00000101;
  /*# build/core_local_sources/CX4_compat.vhd:1059:94 */
  assign n2167 = di[2:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1059:41 */
  assign n2169 = n2161 == 8'b00000111;
  /*# build/core_local_sources/CX4_compat.vhd:1060:41 */
  assign n2171 = n2161 == 8'b00001001;
  /*# build/core_local_sources/CX4_compat.vhd:1061:41 */
  assign n2173 = n2161 == 8'b00101110;
  /*# build/core_local_sources/CX4_compat.vhd:1062:41 */
  assign n2175 = n2161 == 8'b00101111;
  /*# build/core_local_sources/CX4_compat.vhd:1063:41 */
  assign n2177 = n2161 == 8'b00110000;
  /*# build/core_local_sources/CX4_compat.vhd:1064:41 */
  assign n2179 = n2161 == 8'b00110001;
  /*# build/core_local_sources/CX4_compat.vhd:1065:41 */
  assign n2181 = n2161 == 8'b00110010;
  /*# build/core_local_sources/CX4_compat.vhd:1066:41 */
  assign n2183 = n2161 == 8'b00110011;
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  assign n2184 = {n2183, n2181, n2179, n2177, n2175, n2173, n2171, n2169, n2166};
  /*# build/core_local_sources/CX4_compat.vhd:98:16 */
  assign n2185 = n2154[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2186 = n2185;
      9'b010000000: n2186 = n2185;
      9'b001000000: n2186 = n2185;
      9'b000100000: n2186 = n2185;
      9'b000010000: n2186 = n2185;
      9'b000001000: n2186 = di;
      9'b000000100: n2186 = n2185;
      9'b000000010: n2186 = n2185;
      9'b000000001: n2186 = n2185;
      default: n2186 = n2185;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:98:16 */
  assign n2187 = n2154[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2188 = n2187;
      9'b010000000: n2188 = n2187;
      9'b001000000: n2188 = n2187;
      9'b000100000: n2188 = n2187;
      9'b000010000: n2188 = di;
      9'b000001000: n2188 = n2187;
      9'b000000100: n2188 = n2187;
      9'b000000010: n2188 = n2187;
      9'b000000001: n2188 = n2187;
      default: n2188 = n2187;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:98:16 */
  assign n2189 = n2154[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2190 = n2189;
      9'b010000000: n2190 = n2189;
      9'b001000000: n2190 = n2189;
      9'b000100000: n2190 = di;
      9'b000010000: n2190 = n2189;
      9'b000001000: n2190 = n2189;
      9'b000000100: n2190 = n2189;
      9'b000000010: n2190 = n2189;
      9'b000000001: n2190 = n2189;
      default: n2190 = n2189;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2191 = n2155;
      9'b010000000: n2191 = n2155;
      9'b001000000: n2191 = n2155;
      9'b000100000: n2191 = n2155;
      9'b000010000: n2191 = n2155;
      9'b000001000: n2191 = n2155;
      9'b000000100: n2191 = di;
      9'b000000010: n2191 = n2155;
      9'b000000001: n2191 = n2155;
      default: n2191 = n2155;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2192 = n2156;
      9'b010000000: n2192 = n2156;
      9'b001000000: n2192 = n2156;
      9'b000100000: n2192 = n2156;
      9'b000010000: n2192 = n2156;
      9'b000001000: n2192 = n2156;
      9'b000000100: n2192 = n2156;
      9'b000000010: n2192 = n2156;
      9'b000000001: n2192 = n2162;
      default: n2192 = n2156;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2193 = n2157;
      9'b010000000: n2193 = n2157;
      9'b001000000: n2193 = n2157;
      9'b000100000: n2193 = n2157;
      9'b000010000: n2193 = n2157;
      9'b000001000: n2193 = n2157;
      9'b000000100: n2193 = n2157;
      9'b000000010: n2193 = n2157;
      9'b000000001: n2193 = n2163;
      default: n2193 = n2157;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2194 = n2158;
      9'b010000000: n2194 = n2158;
      9'b001000000: n2194 = n2158;
      9'b000100000: n2194 = n2158;
      9'b000010000: n2194 = n2158;
      9'b000001000: n2194 = n2158;
      9'b000000100: n2194 = n2158;
      9'b000000010: n2194 = n2158;
      9'b000000001: n2194 = n2164;
      default: n2194 = n2158;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2195 = n2159;
      9'b010000000: n2195 = n2159;
      9'b001000000: n2195 = n2159;
      9'b000100000: n2195 = n2159;
      9'b000010000: n2195 = n2159;
      9'b000001000: n2195 = n2159;
      9'b000000100: n2195 = n2159;
      9'b000000010: n2195 = n2167;
      9'b000000001: n2195 = n2159;
      default: n2195 = n2159;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:152:16 */
  assign n2196 = n2153[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2197 = n2196;
      9'b010000000: n2197 = n2196;
      9'b001000000: n2197 = di;
      9'b000100000: n2197 = n2196;
      9'b000010000: n2197 = n2196;
      9'b000001000: n2197 = n2196;
      9'b000000100: n2197 = n2196;
      9'b000000010: n2197 = n2196;
      9'b000000001: n2197 = n2196;
      default: n2197 = n2196;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:152:16 */
  assign n2198 = n2153[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2199 = n2198;
      9'b010000000: n2199 = di;
      9'b001000000: n2199 = n2198;
      9'b000100000: n2199 = n2198;
      9'b000010000: n2199 = n2198;
      9'b000001000: n2199 = n2198;
      9'b000000100: n2199 = n2198;
      9'b000000010: n2199 = n2198;
      9'b000000001: n2199 = n2198;
      default: n2199 = n2198;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:152:16 */
  assign n2200 = n2153[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1054:33 */
  always @*
    case (n2184)
      9'b100000000: n2201 = di;
      9'b010000000: n2201 = n2200;
      9'b001000000: n2201 = n2200;
      9'b000100000: n2201 = n2200;
      9'b000010000: n2201 = n2200;
      9'b000001000: n2201 = n2200;
      9'b000000100: n2201 = n2200;
      9'b000000010: n2201 = n2200;
      9'b000000001: n2201 = n2200;
      default: n2201 = n2200;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2202 = {n2190, n2188, n2186};
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2203 = ss_wr ? n2202 : n2154;
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2204 = ss_wr ? n2191 : n2155;
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2205 = ss_wr ? n2192 : n2156;
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2206 = ss_wr ? n2193 : n2157;
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2207 = ss_wr ? n2194 : n2158;
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2208 = ss_wr ? n2195 : n2159;
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2209 = {n2201, n2199, n2197};
  /*# build/core_local_sources/CX4_compat.vhd:1053:25 */
  assign n2210 = ss_wr ? n2209 : n2153;
  /*# build/core_local_sources/CX4_compat.vhd:1075:26 */
  assign n2235 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:1079:41 */
  assign n2238 = inst == 5'b00100;
  /*# build/core_local_sources/CX4_compat.vhd:1080:48 */
  assign n2239 = ir[10:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1082:88 */
  assign n2240 = ir[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1082:66 */
  assign n2243 = 4'b1111 - n2240;
  /*# build/core_local_sources/CX4_compat.vhd:1081:49 */
  assign n2247 = n2239 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:1084:76 */
  assign n2248 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1084:72 */
  assign n2250 = {7'b0000000, n2248};
  /*# build/core_local_sources/CX4_compat.vhd:1083:49 */
  assign n2252 = n2239 == 3'b111;
  /*# build/core_local_sources/CX4_compat.vhd:1080:41 */
  assign n2253 = {n2252, n2247};
  /*# build/core_local_sources/CX4_compat.vhd:1080:41 */
  always @*
    case (n2253)
      2'b10: n2254 = n2250;
      2'b01: n2254 = n3496;
      default: n2254 = p;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1087:44 */
  assign n2256 = inst == 5'b01011;
  /*# build/core_local_sources/CX4_compat.vhd:1088:46 */
  assign n2257 = ir[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1088:50 */
  assign n2258 = ~n2257;
  /*# build/core_local_sources/CX4_compat.vhd:1089:68 */
  assign n2259 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1091:69 */
  assign n2260 = ir[6:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:102:16 */
  assign n2261 = p[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1088:41 */
  assign n2262 = n2258 ? n2259 : n2261;
  /*# build/core_local_sources/CX4_compat.vhd:102:16 */
  assign n2263 = p[14:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1088:41 */
  assign n2264 = n2258 ? n2263 : n2260;
  /*# build/core_local_sources/CX4_compat.vhd:1093:44 */
  assign n2266 = inst == 5'b10011;
  /*# build/core_local_sources/CX4_compat.vhd:1093:33 */
  assign n2268 = n2266 ? 15'b000000000000000 : p;
  /*# build/core_local_sources/CX4_compat.vhd:1087:33 */
  assign n2269 = {n2264, n2262};
  /*# build/core_local_sources/CX4_compat.vhd:1087:33 */
  assign n2270 = n2256 ? n2269 : n2268;
  /*# build/core_local_sources/CX4_compat.vhd:1079:33 */
  assign n2271 = n2238 ? n2254 : n2270;
  /*# build/core_local_sources/CX4_compat.vhd:1078:25 */
  assign n2272 = cpu_en ? n2271 : p;
  /*# build/core_local_sources/CX4_compat.vhd:1098:42 */
  assign n2273 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1099:41 */
  assign n2275 = n2273 == 8'b00001100;
  /*# build/core_local_sources/CX4_compat.vhd:1100:75 */
  assign n2276 = di[6:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1100:41 */
  assign n2278 = n2273 == 8'b00001101;
  /*# build/core_local_sources/CX4_compat.vhd:1098:33 */
  assign n2279 = {n2278, n2275};
  /*# build/core_local_sources/CX4_compat.vhd:102:16 */
  assign n2280 = n2272[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1098:33 */
  always @*
    case (n2279)
      2'b10: n2281 = n2280;
      2'b01: n2281 = di;
      default: n2281 = n2280;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:102:16 */
  assign n2282 = n2272[14:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1098:33 */
  always @*
    case (n2279)
      2'b10: n2283 = n2276;
      2'b01: n2283 = n2282;
      default: n2283 = n2282;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1097:25 */
  assign n2284 = {n2283, n2281};
  /*# build/core_local_sources/CX4_compat.vhd:1097:25 */
  assign n2285 = ss_wr ? n2284 : n2272;
  /*# build/core_local_sources/CX4_compat.vhd:1110:25 */
  assign n2294 = inst == 5'b00001;
  /*# build/core_local_sources/CX4_compat.vhd:1110:40 */
  assign n2296 = inst == 5'b00011;
  /*# build/core_local_sources/CX4_compat.vhd:1110:32 */
  assign n2297 = n2294 | n2296;
  /*# build/core_local_sources/CX4_compat.vhd:1111:32 */
  assign n2298 = ir[12:10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1112:33 */
  assign n2300 = n2298 == 3'b010;
  /*# build/core_local_sources/CX4_compat.vhd:1113:60 */
  assign n2301 = flags[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1113:33 */
  assign n2303 = n2298 == 3'b011;
  /*# build/core_local_sources/CX4_compat.vhd:1114:60 */
  assign n2304 = flags[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1114:33 */
  assign n2306 = n2298 == 3'b100;
  /*# build/core_local_sources/CX4_compat.vhd:1115:60 */
  assign n2307 = flags[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1115:33 */
  assign n2309 = n2298 == 3'b101;
  /*# build/core_local_sources/CX4_compat.vhd:1116:60 */
  assign n2310 = flags[3]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1116:33 */
  assign n2312 = n2298 == 3'b110;
  /*# build/core_local_sources/CX4_compat.vhd:1111:25 */
  assign n2313 = {n2312, n2309, n2306, n2303, n2300};
  /*# build/core_local_sources/CX4_compat.vhd:1111:25 */
  always @*
    case (n2313)
      5'b10000: n2316 = n2310;
      5'b01000: n2316 = n2307;
      5'b00100: n2316 = n2304;
      5'b00010: n2316 = n2301;
      5'b00001: n2316 = 1'b1;
      default: n2316 = 1'b0;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1119:28 */
  assign n2318 = inst == 5'b00010;
  /*# build/core_local_sources/CX4_compat.vhd:1120:32 */
  assign n2319 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1121:59 */
  assign n2320 = flags[3]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1121:79 */
  assign n2321 = ir[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1121:73 */
  assign n2322 = ~n2321;
  /*# build/core_local_sources/CX4_compat.vhd:1121:68 */
  assign n2323 = n2320 ^ n2322;
  /*# build/core_local_sources/CX4_compat.vhd:1121:33 */
  assign n2325 = n2319 == 2'b00;
  /*# build/core_local_sources/CX4_compat.vhd:1122:59 */
  assign n2326 = flags[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1122:79 */
  assign n2327 = ir[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1122:73 */
  assign n2328 = ~n2327;
  /*# build/core_local_sources/CX4_compat.vhd:1122:68 */
  assign n2329 = n2326 ^ n2328;
  /*# build/core_local_sources/CX4_compat.vhd:1122:33 */
  assign n2331 = n2319 == 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:1123:59 */
  assign n2332 = flags[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1123:79 */
  assign n2333 = ir[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1123:73 */
  assign n2334 = ~n2333;
  /*# build/core_local_sources/CX4_compat.vhd:1123:68 */
  assign n2335 = n2332 ^ n2334;
  /*# build/core_local_sources/CX4_compat.vhd:1123:33 */
  assign n2337 = n2319 == 2'b10;
  /*# build/core_local_sources/CX4_compat.vhd:1124:59 */
  assign n2338 = flags[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1124:79 */
  assign n2339 = ir[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1124:73 */
  assign n2340 = ~n2339;
  /*# build/core_local_sources/CX4_compat.vhd:1124:68 */
  assign n2341 = n2338 ^ n2340;
  /*# build/core_local_sources/CX4_compat.vhd:1124:33 */
  assign n2343 = n2319 == 2'b11;
  /*# build/core_local_sources/CX4_compat.vhd:1120:25 */
  assign n2344 = {n2343, n2337, n2331, n2325};
  /*# build/core_local_sources/CX4_compat.vhd:1120:25 */
  always @*
    case (n2344)
      4'b1000: n2346 = n2341;
      4'b0100: n2346 = n2335;
      4'b0010: n2346 = n2329;
      4'b0001: n2346 = n2323;
      default: n2346 = 1'b0;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1119:17 */
  assign n2348 = n2318 ? n2346 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:1110:17 */
  assign n2349 = n2297 ? n2316 : n2348;
  /*# build/core_local_sources/CX4_compat.vhd:1131:26 */
  assign n2350 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:1140:53 */
  assign n2352 = ~cpu_run;
  /*# build/core_local_sources/CX4_compat.vhd:1140:41 */
  assign n2353 = n2352 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:1141:58 */
  assign n2354 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1141:72 */
  assign n2356 = n2354 == 12'b111101001000;
  /*# build/core_local_sources/CX4_compat.vhd:1141:50 */
  assign n2357 = n2356 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1142:51 */
  assign n2358 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1143:61 */
  assign n2359 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1143:75 */
  assign n2361 = n2359 == 12'b111101001111;
  /*# build/core_local_sources/CX4_compat.vhd:1143:53 */
  assign n2362 = n2361 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1146:57 */
  assign n2363 = cache_page[31]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1146:85 */
  assign n2364 = cache_page[30:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1146:99 */
  assign n2365 = n2364 == rom_page;
  /*# build/core_local_sources/CX4_compat.vhd:1146:68 */
  assign n2366 = n2365 & n2363;
  /*# build/core_local_sources/CX4_compat.vhd:1148:60 */
  assign n2367 = cache_page[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1148:88 */
  assign n2368 = cache_page[14:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1148:102 */
  assign n2369 = n2368 == rom_page;
  /*# build/core_local_sources/CX4_compat.vhd:1148:71 */
  assign n2370 = n2369 & n2367;
  /*# build/core_local_sources/CX4_compat.vhd:1148:41 */
  assign n2372 = n2370 ? 1'b1 : bank;
  /*# build/core_local_sources/CX4_compat.vhd:1146:41 */
  assign n2374 = n2366 ? 1'b0 : n2372;
  /*# build/core_local_sources/CX4_compat.vhd:1152:61 */
  assign n2375 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1152:75 */
  assign n2377 = n2375 == 12'b111101010011;
  /*# build/core_local_sources/CX4_compat.vhd:1152:53 */
  assign n2378 = n2377 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1156:61 */
  assign n2379 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1156:75 */
  assign n2381 = n2379 == 12'b111101010001;
  /*# build/core_local_sources/CX4_compat.vhd:1156:53 */
  assign n2382 = n2381 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1157:46 */
  assign n2383 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1156:33 */
  assign n2385 = n2394 ? 1'b0 : irq;
  /*# build/core_local_sources/CX4_compat.vhd:1157:41 */
  assign n2387 = n2383 ? 1'b0 : irq_flag;
  /*# build/core_local_sources/CX4_compat.vhd:1161:61 */
  assign n2388 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1161:75 */
  assign n2390 = n2388 == 12'b111101011110;
  /*# build/core_local_sources/CX4_compat.vhd:1161:53 */
  assign n2391 = n2390 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1161:33 */
  assign n2393 = n2391 ? 1'b0 : irq_flag;
  /*# build/core_local_sources/CX4_compat.vhd:1156:33 */
  assign n2394 = n2383 & n2382;
  /*# build/core_local_sources/CX4_compat.vhd:1156:33 */
  assign n2395 = n2382 ? n2387 : n2393;
  /*# build/core_local_sources/CX4_compat.vhd:1152:33 */
  assign n2397 = n2378 ? 1'b0 : cpu_run;
  /*# build/core_local_sources/CX4_compat.vhd:1152:33 */
  assign n2398 = n2378 ? irq_en : n2385;
  /*# build/core_local_sources/CX4_compat.vhd:1152:33 */
  assign n2399 = n2378 ? irq_en : n2395;
  /*# build/core_local_sources/CX4_compat.vhd:1143:33 */
  assign n2400 = n2362 ? di : pc;
  /*# build/core_local_sources/CX4_compat.vhd:1143:33 */
  assign n2401 = n2362 ? n2374 : bank;
  /*# build/core_local_sources/CX4_compat.vhd:1143:33 */
  assign n2403 = n2362 ? 3'b000 : sp;
  /*# build/core_local_sources/CX4_compat.vhd:1143:33 */
  assign n2405 = n2362 ? 1'b1 : n2397;
  /*# build/core_local_sources/CX4_compat.vhd:1143:33 */
  assign n2406 = n2362 ? irq : n2398;
  /*# build/core_local_sources/CX4_compat.vhd:1143:33 */
  assign n2407 = n2362 ? irq_flag : n2399;
  /*# build/core_local_sources/CX4_compat.vhd:1141:33 */
  assign n2408 = n2357 ? pc : n2400;
  /*# build/core_local_sources/CX4_compat.vhd:1141:33 */
  assign n2409 = n2357 ? n2358 : n2401;
  /*# build/core_local_sources/CX4_compat.vhd:1141:33 */
  assign n2410 = n2357 ? sp : n2403;
  /*# build/core_local_sources/CX4_compat.vhd:1141:33 */
  assign n2411 = n2357 ? cpu_run : n2405;
  /*# build/core_local_sources/CX4_compat.vhd:1141:33 */
  assign n2412 = n2357 ? irq : n2406;
  /*# build/core_local_sources/CX4_compat.vhd:1141:33 */
  assign n2413 = n2357 ? irq_flag : n2407;
  /*# build/core_local_sources/CX4_compat.vhd:1165:74 */
  assign n2415 = pc + 8'b00000001;
  /*# build/core_local_sources/CX4_compat.vhd:1166:41 */
  assign n2417 = inst == 5'b00001;
  /*# build/core_local_sources/CX4_compat.vhd:1166:56 */
  assign n2419 = inst == 5'b00011;
  /*# build/core_local_sources/CX4_compat.vhd:1166:48 */
  assign n2420 = n2417 | n2419;
  /*# build/core_local_sources/CX4_compat.vhd:1167:49 */
  assign n2421 = ~cond;
  /*# build/core_local_sources/CX4_compat.vhd:1167:41 */
  assign n2422 = n2421 ? n2415 : pc;
  /*# build/core_local_sources/CX4_compat.vhd:1167:41 */
  assign n2425 = n2421 ? 2'b00 : 2'b10;
  /*# build/core_local_sources/CX4_compat.vhd:1174:57 */
  assign n2426 = {30'b0, extra_cycles};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:1174:57 */
  assign n2428 = n2426 == 32'b00000000000000000000000000000010;
  /*# build/core_local_sources/CX4_compat.vhd:1176:57 */
  assign n2430 = inst == 5'b00011;
  /*# build/core_local_sources/CX4_compat.vhd:1177:67 */
  assign n2433 = 3'b111 - sp;
  /*# build/core_local_sources/CX4_compat.vhd:1177:91 */
  assign n2435 = {bank, n2415};
  /*# build/core_local_sources/CX4_compat.vhd:1178:66 */
  assign n2438 = sp + 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2439 = n2530 ? n3531 : stack_ram;
  /*# build/core_local_sources/CX4_compat.vhd:1174:41 */
  assign n2440 = n2454 ? n2438 : sp;
  /*# build/core_local_sources/CX4_compat.vhd:1180:60 */
  assign n2441 = {30'b0, extra_cycles};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:1180:60 */
  assign n2443 = n2441 == 32'b00000000000000000000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:1182:57 */
  assign n2444 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1183:68 */
  assign n2445 = ir[9]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1183:62 */
  assign n2446 = bank ^ n2445;
  /*# build/core_local_sources/CX4_compat.vhd:1180:41 */
  assign n2447 = n2443 ? n2444 : n2422;
  /*# build/core_local_sources/CX4_compat.vhd:1180:41 */
  assign n2448 = n2443 ? n2446 : bank;
  /*# build/core_local_sources/CX4_compat.vhd:1180:41 */
  assign n2450 = n2443 ? 2'b00 : n2425;
  /*# build/core_local_sources/CX4_compat.vhd:1174:41 */
  assign n2451 = n2428 ? n2422 : n2447;
  /*# build/core_local_sources/CX4_compat.vhd:1174:41 */
  assign n2452 = n2428 ? bank : n2448;
  /*# build/core_local_sources/CX4_compat.vhd:1174:41 */
  assign n2453 = n2430 & n2428;
  /*# build/core_local_sources/CX4_compat.vhd:1174:41 */
  assign n2454 = n2430 & n2428;
  /*# build/core_local_sources/CX4_compat.vhd:1174:41 */
  assign n2456 = n2428 ? 2'b01 : n2450;
  /*# build/core_local_sources/CX4_compat.vhd:1186:44 */
  assign n2458 = inst == 5'b00010;
  /*# build/core_local_sources/CX4_compat.vhd:1187:49 */
  assign n2459 = ~cond;
  /*# build/core_local_sources/CX4_compat.vhd:1187:41 */
  assign n2460 = n2459 ? n2415 : pc;
  /*# build/core_local_sources/CX4_compat.vhd:1187:41 */
  assign n2463 = n2459 ? 2'b00 : 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:1194:57 */
  assign n2464 = {30'b0, extra_cycles};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:1194:57 */
  assign n2466 = n2464 == 32'b00000000000000000000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:1196:90 */
  assign n2468 = n2415 + 8'b00000001;
  /*# build/core_local_sources/CX4_compat.vhd:1194:41 */
  assign n2469 = n2466 ? n2468 : n2460;
  /*# build/core_local_sources/CX4_compat.vhd:1194:41 */
  assign n2471 = n2466 ? 2'b00 : n2463;
  /*# build/core_local_sources/CX4_compat.vhd:1199:44 */
  assign n2473 = inst == 5'b00101;
  /*# build/core_local_sources/CX4_compat.vhd:1202:57 */
  assign n2474 = {30'b0, extra_cycles};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:1202:57 */
  assign n2476 = n2474 == 32'b00000000000000000000000000000010;
  /*# build/core_local_sources/CX4_compat.vhd:1204:58 */
  assign n2478 = sp - 3'b001;
  /*# build/core_local_sources/CX4_compat.vhd:1205:60 */
  assign n2479 = {30'b0, extra_cycles};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:1205:60 */
  assign n2481 = n2479 == 32'b00000000000000000000000000000001;
  /*# build/core_local_sources/CX4_compat.vhd:1207:65 */
  assign n2484 = 3'b111 - sp;
  /*# build/core_local_sources/CX4_compat.vhd:1208:67 */
  assign n2489 = 3'b111 - sp;
  /*# build/core_local_sources/CX4_compat.vhd:1205:41 */
  assign n2492 = n2481 ? n3533 : pc;
  /*# build/core_local_sources/CX4_compat.vhd:1205:41 */
  assign n2493 = n2481 ? n3538 : bank;
  /*# build/core_local_sources/CX4_compat.vhd:1205:41 */
  assign n2496 = n2481 ? 2'b00 : 2'b10;
  /*# build/core_local_sources/CX4_compat.vhd:1202:41 */
  assign n2497 = n2476 ? pc : n2492;
  /*# build/core_local_sources/CX4_compat.vhd:1202:41 */
  assign n2498 = n2476 ? bank : n2493;
  /*# build/core_local_sources/CX4_compat.vhd:1199:33 */
  assign n2499 = n2511 ? n2478 : sp;
  /*# build/core_local_sources/CX4_compat.vhd:1202:41 */
  assign n2501 = n2476 ? 2'b01 : n2496;
  /*# build/core_local_sources/CX4_compat.vhd:1211:44 */
  assign n2504 = inst == 5'b10100;
  /*# build/core_local_sources/CX4_compat.vhd:1212:59 */
  assign n2506 = bus_access_cnt == 3'b000;
  /*# build/core_local_sources/CX4_compat.vhd:1212:41 */
  assign n2507 = n2506 ? n2415 : pc;
  /*# build/core_local_sources/CX4_compat.vhd:1211:33 */
  assign n2508 = n2504 ? n2507 : n2415;
  /*# build/core_local_sources/CX4_compat.vhd:1199:33 */
  assign n2509 = n2473 ? n2497 : n2508;
  /*# build/core_local_sources/CX4_compat.vhd:1199:33 */
  assign n2510 = n2473 ? n2498 : bank;
  /*# build/core_local_sources/CX4_compat.vhd:1199:33 */
  assign n2511 = n2476 & n2473;
  /*# build/core_local_sources/CX4_compat.vhd:1199:33 */
  assign n2512 = n2473 ? n2501 : extra_cycles;
  /*# build/core_local_sources/CX4_compat.vhd:1186:33 */
  assign n2513 = n2458 ? n2469 : n2509;
  /*# build/core_local_sources/CX4_compat.vhd:1186:33 */
  assign n2514 = n2458 ? bank : n2510;
  /*# build/core_local_sources/CX4_compat.vhd:1186:33 */
  assign n2515 = n2458 ? sp : n2499;
  /*# build/core_local_sources/CX4_compat.vhd:1186:33 */
  assign n2516 = n2458 ? n2471 : n2512;
  /*# build/core_local_sources/CX4_compat.vhd:1166:33 */
  assign n2517 = n2420 ? n2451 : n2513;
  /*# build/core_local_sources/CX4_compat.vhd:1166:33 */
  assign n2518 = n2420 ? n2452 : n2514;
  /*# build/core_local_sources/CX4_compat.vhd:1166:33 */
  assign n2519 = n2453 & n2420;
  /*# build/core_local_sources/CX4_compat.vhd:1166:33 */
  assign n2520 = n2420 ? n2440 : n2515;
  /*# build/core_local_sources/CX4_compat.vhd:1166:33 */
  assign n2521 = n2420 ? n2456 : n2516;
  /*# build/core_local_sources/CX4_compat.vhd:1219:41 */
  assign n2523 = inst == 5'b10101;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2525 = n2532 ? 1'b0 : cpu_run;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2526 = n2533 ? irq_en : irq;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2527 = n2534 ? irq_en : irq_flag;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2528 = cpu_en ? n2517 : pc;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2529 = cpu_en ? n2518 : bank;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2530 = n2519 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2531 = cpu_en ? n2520 : sp;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2532 = n2523 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2533 = n2523 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2534 = n2523 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1164:25 */
  assign n2535 = cpu_en ? n2521 : extra_cycles;
  /*# build/core_local_sources/CX4_compat.vhd:1140:25 */
  assign n2537 = n2353 ? n2408 : n2528;
  /*# build/core_local_sources/CX4_compat.vhd:1140:25 */
  assign n2538 = n2353 ? n2409 : n2529;
  /*# build/core_local_sources/CX4_compat.vhd:1140:25 */
  assign n2539 = n2353 ? stack_ram : n2439;
  /*# build/core_local_sources/CX4_compat.vhd:1140:25 */
  assign n2540 = n2353 ? n2410 : n2531;
  /*# build/core_local_sources/CX4_compat.vhd:1140:25 */
  assign n2541 = n2353 ? n2411 : n2525;
  /*# build/core_local_sources/CX4_compat.vhd:1140:25 */
  assign n2542 = n2353 ? n2412 : n2526;
  /*# build/core_local_sources/CX4_compat.vhd:1140:25 */
  assign n2543 = n2353 ? n2413 : n2527;
  /*# build/core_local_sources/CX4_compat.vhd:1140:25 */
  assign n2544 = n2353 ? extra_cycles : n2535;
  /*# build/core_local_sources/CX4_compat.vhd:1226:40 */
  assign n2546 = addr[7:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1226:53 */
  assign n2548 = n2546 == 4'b0001;
  /*# build/core_local_sources/CX4_compat.vhd:1227:48 */
  assign n2549 = addr[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1227:52 */
  assign n2550 = ~n2549;
  /*# build/core_local_sources/CX4_compat.vhd:1228:83 */
  assign n2551 = addr[3:1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:59 */
  assign n2554 = 3'b111 - n2551;
  /*# build/core_local_sources/CX4_compat.vhd:1230:83 */
  assign n2557 = addr[3:1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:59 */
  assign n2560 = 3'b111 - n2557;
  /*# build/core_local_sources/CX4_compat.vhd:1230:107 */
  assign n2562 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1227:41 */
  assign n2564 = n2550 ? n3581 : n3624;
  /*# build/core_local_sources/CX4_compat.vhd:1233:50 */
  assign n2565 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1235:70 */
  assign n2566 = di[4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1236:70 */
  assign n2567 = di[7]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1234:49 */
  assign n2569 = n2565 == 8'b00000011;
  /*# build/core_local_sources/CX4_compat.vhd:1237:49 */
  assign n2571 = n2565 == 8'b00000100;
  /*# build/core_local_sources/CX4_compat.vhd:1239:71 */
  assign n2572 = di[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1240:71 */
  assign n2573 = di[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1238:49 */
  assign n2575 = n2565 == 8'b00000101;
  /*# build/core_local_sources/CX4_compat.vhd:1242:74 */
  assign n2576 = di[2:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1245:62 */
  assign n2577 = di[6:5]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1245:75 */
  assign n2579 = n2577 == 2'b11;
  /*# build/core_local_sources/CX4_compat.vhd:1248:103 */
  assign n2580 = di[6:5]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1245:57 */
  assign n2583 = n2579 ? 2'b10 : n2580;
  /*# build/core_local_sources/CX4_compat.vhd:1241:49 */
  assign n2585 = n2565 == 8'b00000110;
  /*# build/core_local_sources/CX4_compat.vhd:1233:41 */
  assign n2586 = {n2585, n2575, n2571, n2569};
  /*# build/core_local_sources/CX4_compat.vhd:1233:41 */
  always @*
    case (n2586)
      4'b1000: n2587 = n2537;
      4'b0100: n2587 = n2537;
      4'b0010: n2587 = di;
      4'b0001: n2587 = n2537;
      default: n2587 = n2537;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1233:41 */
  always @*
    case (n2586)
      4'b1000: n2588 = n2538;
      4'b0100: n2588 = n2538;
      4'b0010: n2588 = n2538;
      4'b0001: n2588 = n2567;
      default: n2588 = n2538;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1233:41 */
  always @*
    case (n2586)
      4'b1000: n2589 = n2576;
      4'b0100: n2589 = n2540;
      4'b0010: n2589 = n2540;
      4'b0001: n2589 = n2540;
      default: n2589 = n2540;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1233:41 */
  always @*
    case (n2586)
      4'b1000: n2590 = n2541;
      4'b0100: n2590 = n2541;
      4'b0010: n2590 = n2541;
      4'b0001: n2590 = n2566;
      default: n2590 = n2541;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1233:41 */
  always @*
    case (n2586)
      4'b1000: n2591 = n2542;
      4'b0100: n2591 = n2572;
      4'b0010: n2591 = n2542;
      4'b0001: n2591 = n2542;
      default: n2591 = n2542;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1233:41 */
  always @*
    case (n2586)
      4'b1000: n2592 = n2543;
      4'b0100: n2592 = n2573;
      4'b0010: n2592 = n2543;
      4'b0001: n2592 = n2543;
      default: n2592 = n2543;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1233:41 */
  always @*
    case (n2586)
      4'b1000: n2593 = n2583;
      4'b0100: n2593 = n2544;
      4'b0010: n2593 = n2544;
      4'b0001: n2593 = n2544;
      default: n2593 = n2544;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1226:33 */
  assign n2594 = n2548 ? n2537 : n2587;
  /*# build/core_local_sources/CX4_compat.vhd:1226:33 */
  assign n2595 = n2548 ? n2538 : n2588;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2596 = n2604 ? n2564 : n2539;
  /*# build/core_local_sources/CX4_compat.vhd:1226:33 */
  assign n2597 = n2548 ? n2540 : n2589;
  /*# build/core_local_sources/CX4_compat.vhd:1226:33 */
  assign n2598 = n2548 ? n2541 : n2590;
  /*# build/core_local_sources/CX4_compat.vhd:1226:33 */
  assign n2599 = n2548 ? n2542 : n2591;
  /*# build/core_local_sources/CX4_compat.vhd:1226:33 */
  assign n2600 = n2548 ? n2543 : n2592;
  /*# build/core_local_sources/CX4_compat.vhd:1226:33 */
  assign n2601 = n2548 ? n2544 : n2593;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2602 = ss_wr ? n2594 : n2537;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2603 = ss_wr ? n2595 : n2538;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2604 = n2548 & ss_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2605 = ss_wr ? n2597 : n2540;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2606 = ss_wr ? n2598 : n2541;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2607 = ss_wr ? n2599 : n2542;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2608 = ss_wr ? n2600 : n2543;
  /*# build/core_local_sources/CX4_compat.vhd:1225:25 */
  assign n2609 = ss_wr ? n2601 : n2544;
  /*# build/core_local_sources/CX4_compat.vhd:1257:18 */
  assign n2636 = ~irq;
  /*# build/core_local_sources/CX4_compat.vhd:1261:26 */
  assign n2639 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:1265:41 */
  assign n2642 = inst == 5'b10001;
  /*# build/core_local_sources/CX4_compat.vhd:1265:54 */
  assign n2643 = ir[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1265:58 */
  assign n2644 = ~n2643;
  /*# build/core_local_sources/CX4_compat.vhd:1265:48 */
  assign n2645 = n2644 & n2642;
  /*# build/core_local_sources/CX4_compat.vhd:1265:70 */
  assign n2646 = ir[6:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1265:83 */
  assign n2648 = n2646 == 7'b0011100;
  /*# build/core_local_sources/CX4_compat.vhd:1265:64 */
  assign n2649 = n2648 & n2645;
  /*# build/core_local_sources/CX4_compat.vhd:1266:49 */
  assign n2650 = a[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1264:25 */
  assign n2651 = n2652 ? n2650 : dpr;
  /*# build/core_local_sources/CX4_compat.vhd:1264:25 */
  assign n2652 = n2649 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1270:42 */
  assign n2653 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1271:41 */
  assign n2655 = n2653 == 8'b00001010;
  /*# build/core_local_sources/CX4_compat.vhd:1272:77 */
  assign n2656 = di[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1272:41 */
  assign n2658 = n2653 == 8'b00001011;
  /*# build/core_local_sources/CX4_compat.vhd:1270:33 */
  assign n2659 = {n2658, n2655};
  /*# build/core_local_sources/CX4_compat.vhd:101:16 */
  assign n2660 = n2651[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1270:33 */
  always @*
    case (n2659)
      2'b10: n2661 = n2660;
      2'b01: n2661 = di;
      default: n2661 = n2660;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:101:16 */
  assign n2662 = n2651[11:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1270:33 */
  always @*
    case (n2659)
      2'b10: n2663 = n2656;
      2'b01: n2663 = n2662;
      default: n2663 = n2662;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1269:25 */
  assign n2664 = {n2663, n2661};
  /*# build/core_local_sources/CX4_compat.vhd:1269:25 */
  assign n2665 = ss_wr ? n2664 : n2651;
  /*# build/core_local_sources/CX4_compat.vhd:1281:26 */
  assign n2672 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:1284:53 */
  assign n2674 = ~cpu_run;
  /*# build/core_local_sources/CX4_compat.vhd:1284:41 */
  assign n2675 = n2674 & enable;
  /*# build/core_local_sources/CX4_compat.vhd:1285:58 */
  assign n2676 = addr[11:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1285:72 */
  assign n2678 = n2676 == 4'b1111;
  /*# build/core_local_sources/CX4_compat.vhd:1285:50 */
  assign n2679 = n2678 & mmio_wr;
  /*# build/core_local_sources/CX4_compat.vhd:1286:50 */
  assign n2680 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1287:49 */
  assign n2682 = n2680 == 8'b10000000;
  /*# build/core_local_sources/CX4_compat.vhd:1288:49 */
  assign n2684 = n2680 == 8'b10000001;
  /*# build/core_local_sources/CX4_compat.vhd:1289:49 */
  assign n2686 = n2680 == 8'b10000010;
  /*# build/core_local_sources/CX4_compat.vhd:1290:49 */
  assign n2688 = n2680 == 8'b10000011;
  /*# build/core_local_sources/CX4_compat.vhd:1291:49 */
  assign n2690 = n2680 == 8'b10000100;
  /*# build/core_local_sources/CX4_compat.vhd:1292:49 */
  assign n2692 = n2680 == 8'b10000101;
  /*# build/core_local_sources/CX4_compat.vhd:1293:49 */
  assign n2694 = n2680 == 8'b10000110;
  /*# build/core_local_sources/CX4_compat.vhd:1294:49 */
  assign n2696 = n2680 == 8'b10000111;
  /*# build/core_local_sources/CX4_compat.vhd:1295:49 */
  assign n2698 = n2680 == 8'b10001000;
  /*# build/core_local_sources/CX4_compat.vhd:1296:49 */
  assign n2700 = n2680 == 8'b10001001;
  /*# build/core_local_sources/CX4_compat.vhd:1297:49 */
  assign n2702 = n2680 == 8'b10001010;
  /*# build/core_local_sources/CX4_compat.vhd:1298:49 */
  assign n2704 = n2680 == 8'b10001011;
  /*# build/core_local_sources/CX4_compat.vhd:1299:49 */
  assign n2706 = n2680 == 8'b10001100;
  /*# build/core_local_sources/CX4_compat.vhd:1300:49 */
  assign n2708 = n2680 == 8'b10001101;
  /*# build/core_local_sources/CX4_compat.vhd:1301:49 */
  assign n2710 = n2680 == 8'b10001110;
  /*# build/core_local_sources/CX4_compat.vhd:1302:49 */
  assign n2712 = n2680 == 8'b10001111;
  /*# build/core_local_sources/CX4_compat.vhd:1303:49 */
  assign n2714 = n2680 == 8'b10010000;
  /*# build/core_local_sources/CX4_compat.vhd:1304:49 */
  assign n2716 = n2680 == 8'b10010001;
  /*# build/core_local_sources/CX4_compat.vhd:1305:49 */
  assign n2718 = n2680 == 8'b10010010;
  /*# build/core_local_sources/CX4_compat.vhd:1306:49 */
  assign n2720 = n2680 == 8'b10010011;
  /*# build/core_local_sources/CX4_compat.vhd:1307:49 */
  assign n2722 = n2680 == 8'b10010100;
  /*# build/core_local_sources/CX4_compat.vhd:1308:49 */
  assign n2724 = n2680 == 8'b10010101;
  /*# build/core_local_sources/CX4_compat.vhd:1309:49 */
  assign n2726 = n2680 == 8'b10010110;
  /*# build/core_local_sources/CX4_compat.vhd:1310:49 */
  assign n2728 = n2680 == 8'b10010111;
  /*# build/core_local_sources/CX4_compat.vhd:1311:49 */
  assign n2730 = n2680 == 8'b10011000;
  /*# build/core_local_sources/CX4_compat.vhd:1312:49 */
  assign n2732 = n2680 == 8'b10011001;
  /*# build/core_local_sources/CX4_compat.vhd:1313:49 */
  assign n2734 = n2680 == 8'b10011010;
  /*# build/core_local_sources/CX4_compat.vhd:1314:49 */
  assign n2736 = n2680 == 8'b10011011;
  /*# build/core_local_sources/CX4_compat.vhd:1315:49 */
  assign n2738 = n2680 == 8'b10011100;
  /*# build/core_local_sources/CX4_compat.vhd:1316:49 */
  assign n2740 = n2680 == 8'b10011101;
  /*# build/core_local_sources/CX4_compat.vhd:1317:49 */
  assign n2742 = n2680 == 8'b10011110;
  /*# build/core_local_sources/CX4_compat.vhd:1318:49 */
  assign n2744 = n2680 == 8'b10011111;
  /*# build/core_local_sources/CX4_compat.vhd:1319:49 */
  assign n2746 = n2680 == 8'b10100000;
  /*# build/core_local_sources/CX4_compat.vhd:1320:49 */
  assign n2748 = n2680 == 8'b10100001;
  /*# build/core_local_sources/CX4_compat.vhd:1321:49 */
  assign n2750 = n2680 == 8'b10100010;
  /*# build/core_local_sources/CX4_compat.vhd:1322:49 */
  assign n2752 = n2680 == 8'b10100011;
  /*# build/core_local_sources/CX4_compat.vhd:1323:49 */
  assign n2754 = n2680 == 8'b10100100;
  /*# build/core_local_sources/CX4_compat.vhd:1324:49 */
  assign n2756 = n2680 == 8'b10100101;
  /*# build/core_local_sources/CX4_compat.vhd:1325:49 */
  assign n2758 = n2680 == 8'b10100110;
  /*# build/core_local_sources/CX4_compat.vhd:1326:49 */
  assign n2760 = n2680 == 8'b10100111;
  /*# build/core_local_sources/CX4_compat.vhd:1327:49 */
  assign n2762 = n2680 == 8'b10101000;
  /*# build/core_local_sources/CX4_compat.vhd:1328:49 */
  assign n2764 = n2680 == 8'b10101001;
  /*# build/core_local_sources/CX4_compat.vhd:1329:49 */
  assign n2766 = n2680 == 8'b10101010;
  /*# build/core_local_sources/CX4_compat.vhd:1330:49 */
  assign n2768 = n2680 == 8'b10101011;
  /*# build/core_local_sources/CX4_compat.vhd:1331:49 */
  assign n2770 = n2680 == 8'b10101100;
  /*# build/core_local_sources/CX4_compat.vhd:1332:49 */
  assign n2772 = n2680 == 8'b10101101;
  /*# build/core_local_sources/CX4_compat.vhd:1333:49 */
  assign n2774 = n2680 == 8'b10101110;
  /*# build/core_local_sources/CX4_compat.vhd:1334:49 */
  assign n2776 = n2680 == 8'b10101111;
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  assign n2777 = {n2776, n2774, n2772, n2770, n2768, n2766, n2764, n2762, n2760, n2758, n2756, n2754, n2752, n2750, n2748, n2746, n2744, n2742, n2740, n2738, n2736, n2734, n2732, n2730, n2728, n2726, n2724, n2722, n2720, n2718, n2716, n2714, n2712, n2710, n2708, n2706, n2704, n2702, n2700, n2698, n2696, n2694, n2692, n2690, n2688, n2686, n2684, n2682};
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2778 = gpr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2779 = n2778;
      48'b010000000000000000000000000000000000000000000000: n2779 = n2778;
      48'b001000000000000000000000000000000000000000000000: n2779 = di;
      48'b000100000000000000000000000000000000000000000000: n2779 = n2778;
      48'b000010000000000000000000000000000000000000000000: n2779 = n2778;
      48'b000001000000000000000000000000000000000000000000: n2779 = n2778;
      48'b000000100000000000000000000000000000000000000000: n2779 = n2778;
      48'b000000010000000000000000000000000000000000000000: n2779 = n2778;
      48'b000000001000000000000000000000000000000000000000: n2779 = n2778;
      48'b000000000100000000000000000000000000000000000000: n2779 = n2778;
      48'b000000000010000000000000000000000000000000000000: n2779 = n2778;
      48'b000000000001000000000000000000000000000000000000: n2779 = n2778;
      48'b000000000000100000000000000000000000000000000000: n2779 = n2778;
      48'b000000000000010000000000000000000000000000000000: n2779 = n2778;
      48'b000000000000001000000000000000000000000000000000: n2779 = n2778;
      48'b000000000000000100000000000000000000000000000000: n2779 = n2778;
      48'b000000000000000010000000000000000000000000000000: n2779 = n2778;
      48'b000000000000000001000000000000000000000000000000: n2779 = n2778;
      48'b000000000000000000100000000000000000000000000000: n2779 = n2778;
      48'b000000000000000000010000000000000000000000000000: n2779 = n2778;
      48'b000000000000000000001000000000000000000000000000: n2779 = n2778;
      48'b000000000000000000000100000000000000000000000000: n2779 = n2778;
      48'b000000000000000000000010000000000000000000000000: n2779 = n2778;
      48'b000000000000000000000001000000000000000000000000: n2779 = n2778;
      48'b000000000000000000000000100000000000000000000000: n2779 = n2778;
      48'b000000000000000000000000010000000000000000000000: n2779 = n2778;
      48'b000000000000000000000000001000000000000000000000: n2779 = n2778;
      48'b000000000000000000000000000100000000000000000000: n2779 = n2778;
      48'b000000000000000000000000000010000000000000000000: n2779 = n2778;
      48'b000000000000000000000000000001000000000000000000: n2779 = n2778;
      48'b000000000000000000000000000000100000000000000000: n2779 = n2778;
      48'b000000000000000000000000000000010000000000000000: n2779 = n2778;
      48'b000000000000000000000000000000001000000000000000: n2779 = n2778;
      48'b000000000000000000000000000000000100000000000000: n2779 = n2778;
      48'b000000000000000000000000000000000010000000000000: n2779 = n2778;
      48'b000000000000000000000000000000000001000000000000: n2779 = n2778;
      48'b000000000000000000000000000000000000100000000000: n2779 = n2778;
      48'b000000000000000000000000000000000000010000000000: n2779 = n2778;
      48'b000000000000000000000000000000000000001000000000: n2779 = n2778;
      48'b000000000000000000000000000000000000000100000000: n2779 = n2778;
      48'b000000000000000000000000000000000000000010000000: n2779 = n2778;
      48'b000000000000000000000000000000000000000001000000: n2779 = n2778;
      48'b000000000000000000000000000000000000000000100000: n2779 = n2778;
      48'b000000000000000000000000000000000000000000010000: n2779 = n2778;
      48'b000000000000000000000000000000000000000000001000: n2779 = n2778;
      48'b000000000000000000000000000000000000000000000100: n2779 = n2778;
      48'b000000000000000000000000000000000000000000000010: n2779 = n2778;
      48'b000000000000000000000000000000000000000000000001: n2779 = n2778;
      default: n2779 = n2778;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2780 = gpr[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2781 = n2780;
      48'b010000000000000000000000000000000000000000000000: n2781 = di;
      48'b001000000000000000000000000000000000000000000000: n2781 = n2780;
      48'b000100000000000000000000000000000000000000000000: n2781 = n2780;
      48'b000010000000000000000000000000000000000000000000: n2781 = n2780;
      48'b000001000000000000000000000000000000000000000000: n2781 = n2780;
      48'b000000100000000000000000000000000000000000000000: n2781 = n2780;
      48'b000000010000000000000000000000000000000000000000: n2781 = n2780;
      48'b000000001000000000000000000000000000000000000000: n2781 = n2780;
      48'b000000000100000000000000000000000000000000000000: n2781 = n2780;
      48'b000000000010000000000000000000000000000000000000: n2781 = n2780;
      48'b000000000001000000000000000000000000000000000000: n2781 = n2780;
      48'b000000000000100000000000000000000000000000000000: n2781 = n2780;
      48'b000000000000010000000000000000000000000000000000: n2781 = n2780;
      48'b000000000000001000000000000000000000000000000000: n2781 = n2780;
      48'b000000000000000100000000000000000000000000000000: n2781 = n2780;
      48'b000000000000000010000000000000000000000000000000: n2781 = n2780;
      48'b000000000000000001000000000000000000000000000000: n2781 = n2780;
      48'b000000000000000000100000000000000000000000000000: n2781 = n2780;
      48'b000000000000000000010000000000000000000000000000: n2781 = n2780;
      48'b000000000000000000001000000000000000000000000000: n2781 = n2780;
      48'b000000000000000000000100000000000000000000000000: n2781 = n2780;
      48'b000000000000000000000010000000000000000000000000: n2781 = n2780;
      48'b000000000000000000000001000000000000000000000000: n2781 = n2780;
      48'b000000000000000000000000100000000000000000000000: n2781 = n2780;
      48'b000000000000000000000000010000000000000000000000: n2781 = n2780;
      48'b000000000000000000000000001000000000000000000000: n2781 = n2780;
      48'b000000000000000000000000000100000000000000000000: n2781 = n2780;
      48'b000000000000000000000000000010000000000000000000: n2781 = n2780;
      48'b000000000000000000000000000001000000000000000000: n2781 = n2780;
      48'b000000000000000000000000000000100000000000000000: n2781 = n2780;
      48'b000000000000000000000000000000010000000000000000: n2781 = n2780;
      48'b000000000000000000000000000000001000000000000000: n2781 = n2780;
      48'b000000000000000000000000000000000100000000000000: n2781 = n2780;
      48'b000000000000000000000000000000000010000000000000: n2781 = n2780;
      48'b000000000000000000000000000000000001000000000000: n2781 = n2780;
      48'b000000000000000000000000000000000000100000000000: n2781 = n2780;
      48'b000000000000000000000000000000000000010000000000: n2781 = n2780;
      48'b000000000000000000000000000000000000001000000000: n2781 = n2780;
      48'b000000000000000000000000000000000000000100000000: n2781 = n2780;
      48'b000000000000000000000000000000000000000010000000: n2781 = n2780;
      48'b000000000000000000000000000000000000000001000000: n2781 = n2780;
      48'b000000000000000000000000000000000000000000100000: n2781 = n2780;
      48'b000000000000000000000000000000000000000000010000: n2781 = n2780;
      48'b000000000000000000000000000000000000000000001000: n2781 = n2780;
      48'b000000000000000000000000000000000000000000000100: n2781 = n2780;
      48'b000000000000000000000000000000000000000000000010: n2781 = n2780;
      48'b000000000000000000000000000000000000000000000001: n2781 = n2780;
      default: n2781 = n2780;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2782 = gpr[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2783 = di;
      48'b010000000000000000000000000000000000000000000000: n2783 = n2782;
      48'b001000000000000000000000000000000000000000000000: n2783 = n2782;
      48'b000100000000000000000000000000000000000000000000: n2783 = n2782;
      48'b000010000000000000000000000000000000000000000000: n2783 = n2782;
      48'b000001000000000000000000000000000000000000000000: n2783 = n2782;
      48'b000000100000000000000000000000000000000000000000: n2783 = n2782;
      48'b000000010000000000000000000000000000000000000000: n2783 = n2782;
      48'b000000001000000000000000000000000000000000000000: n2783 = n2782;
      48'b000000000100000000000000000000000000000000000000: n2783 = n2782;
      48'b000000000010000000000000000000000000000000000000: n2783 = n2782;
      48'b000000000001000000000000000000000000000000000000: n2783 = n2782;
      48'b000000000000100000000000000000000000000000000000: n2783 = n2782;
      48'b000000000000010000000000000000000000000000000000: n2783 = n2782;
      48'b000000000000001000000000000000000000000000000000: n2783 = n2782;
      48'b000000000000000100000000000000000000000000000000: n2783 = n2782;
      48'b000000000000000010000000000000000000000000000000: n2783 = n2782;
      48'b000000000000000001000000000000000000000000000000: n2783 = n2782;
      48'b000000000000000000100000000000000000000000000000: n2783 = n2782;
      48'b000000000000000000010000000000000000000000000000: n2783 = n2782;
      48'b000000000000000000001000000000000000000000000000: n2783 = n2782;
      48'b000000000000000000000100000000000000000000000000: n2783 = n2782;
      48'b000000000000000000000010000000000000000000000000: n2783 = n2782;
      48'b000000000000000000000001000000000000000000000000: n2783 = n2782;
      48'b000000000000000000000000100000000000000000000000: n2783 = n2782;
      48'b000000000000000000000000010000000000000000000000: n2783 = n2782;
      48'b000000000000000000000000001000000000000000000000: n2783 = n2782;
      48'b000000000000000000000000000100000000000000000000: n2783 = n2782;
      48'b000000000000000000000000000010000000000000000000: n2783 = n2782;
      48'b000000000000000000000000000001000000000000000000: n2783 = n2782;
      48'b000000000000000000000000000000100000000000000000: n2783 = n2782;
      48'b000000000000000000000000000000010000000000000000: n2783 = n2782;
      48'b000000000000000000000000000000001000000000000000: n2783 = n2782;
      48'b000000000000000000000000000000000100000000000000: n2783 = n2782;
      48'b000000000000000000000000000000000010000000000000: n2783 = n2782;
      48'b000000000000000000000000000000000001000000000000: n2783 = n2782;
      48'b000000000000000000000000000000000000100000000000: n2783 = n2782;
      48'b000000000000000000000000000000000000010000000000: n2783 = n2782;
      48'b000000000000000000000000000000000000001000000000: n2783 = n2782;
      48'b000000000000000000000000000000000000000100000000: n2783 = n2782;
      48'b000000000000000000000000000000000000000010000000: n2783 = n2782;
      48'b000000000000000000000000000000000000000001000000: n2783 = n2782;
      48'b000000000000000000000000000000000000000000100000: n2783 = n2782;
      48'b000000000000000000000000000000000000000000010000: n2783 = n2782;
      48'b000000000000000000000000000000000000000000001000: n2783 = n2782;
      48'b000000000000000000000000000000000000000000000100: n2783 = n2782;
      48'b000000000000000000000000000000000000000000000010: n2783 = n2782;
      48'b000000000000000000000000000000000000000000000001: n2783 = n2782;
      default: n2783 = n2782;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2784 = gpr[31:24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2785 = n2784;
      48'b010000000000000000000000000000000000000000000000: n2785 = n2784;
      48'b001000000000000000000000000000000000000000000000: n2785 = n2784;
      48'b000100000000000000000000000000000000000000000000: n2785 = n2784;
      48'b000010000000000000000000000000000000000000000000: n2785 = n2784;
      48'b000001000000000000000000000000000000000000000000: n2785 = di;
      48'b000000100000000000000000000000000000000000000000: n2785 = n2784;
      48'b000000010000000000000000000000000000000000000000: n2785 = n2784;
      48'b000000001000000000000000000000000000000000000000: n2785 = n2784;
      48'b000000000100000000000000000000000000000000000000: n2785 = n2784;
      48'b000000000010000000000000000000000000000000000000: n2785 = n2784;
      48'b000000000001000000000000000000000000000000000000: n2785 = n2784;
      48'b000000000000100000000000000000000000000000000000: n2785 = n2784;
      48'b000000000000010000000000000000000000000000000000: n2785 = n2784;
      48'b000000000000001000000000000000000000000000000000: n2785 = n2784;
      48'b000000000000000100000000000000000000000000000000: n2785 = n2784;
      48'b000000000000000010000000000000000000000000000000: n2785 = n2784;
      48'b000000000000000001000000000000000000000000000000: n2785 = n2784;
      48'b000000000000000000100000000000000000000000000000: n2785 = n2784;
      48'b000000000000000000010000000000000000000000000000: n2785 = n2784;
      48'b000000000000000000001000000000000000000000000000: n2785 = n2784;
      48'b000000000000000000000100000000000000000000000000: n2785 = n2784;
      48'b000000000000000000000010000000000000000000000000: n2785 = n2784;
      48'b000000000000000000000001000000000000000000000000: n2785 = n2784;
      48'b000000000000000000000000100000000000000000000000: n2785 = n2784;
      48'b000000000000000000000000010000000000000000000000: n2785 = n2784;
      48'b000000000000000000000000001000000000000000000000: n2785 = n2784;
      48'b000000000000000000000000000100000000000000000000: n2785 = n2784;
      48'b000000000000000000000000000010000000000000000000: n2785 = n2784;
      48'b000000000000000000000000000001000000000000000000: n2785 = n2784;
      48'b000000000000000000000000000000100000000000000000: n2785 = n2784;
      48'b000000000000000000000000000000010000000000000000: n2785 = n2784;
      48'b000000000000000000000000000000001000000000000000: n2785 = n2784;
      48'b000000000000000000000000000000000100000000000000: n2785 = n2784;
      48'b000000000000000000000000000000000010000000000000: n2785 = n2784;
      48'b000000000000000000000000000000000001000000000000: n2785 = n2784;
      48'b000000000000000000000000000000000000100000000000: n2785 = n2784;
      48'b000000000000000000000000000000000000010000000000: n2785 = n2784;
      48'b000000000000000000000000000000000000001000000000: n2785 = n2784;
      48'b000000000000000000000000000000000000000100000000: n2785 = n2784;
      48'b000000000000000000000000000000000000000010000000: n2785 = n2784;
      48'b000000000000000000000000000000000000000001000000: n2785 = n2784;
      48'b000000000000000000000000000000000000000000100000: n2785 = n2784;
      48'b000000000000000000000000000000000000000000010000: n2785 = n2784;
      48'b000000000000000000000000000000000000000000001000: n2785 = n2784;
      48'b000000000000000000000000000000000000000000000100: n2785 = n2784;
      48'b000000000000000000000000000000000000000000000010: n2785 = n2784;
      48'b000000000000000000000000000000000000000000000001: n2785 = n2784;
      default: n2785 = n2784;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2786 = gpr[39:32]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2787 = n2786;
      48'b010000000000000000000000000000000000000000000000: n2787 = n2786;
      48'b001000000000000000000000000000000000000000000000: n2787 = n2786;
      48'b000100000000000000000000000000000000000000000000: n2787 = n2786;
      48'b000010000000000000000000000000000000000000000000: n2787 = di;
      48'b000001000000000000000000000000000000000000000000: n2787 = n2786;
      48'b000000100000000000000000000000000000000000000000: n2787 = n2786;
      48'b000000010000000000000000000000000000000000000000: n2787 = n2786;
      48'b000000001000000000000000000000000000000000000000: n2787 = n2786;
      48'b000000000100000000000000000000000000000000000000: n2787 = n2786;
      48'b000000000010000000000000000000000000000000000000: n2787 = n2786;
      48'b000000000001000000000000000000000000000000000000: n2787 = n2786;
      48'b000000000000100000000000000000000000000000000000: n2787 = n2786;
      48'b000000000000010000000000000000000000000000000000: n2787 = n2786;
      48'b000000000000001000000000000000000000000000000000: n2787 = n2786;
      48'b000000000000000100000000000000000000000000000000: n2787 = n2786;
      48'b000000000000000010000000000000000000000000000000: n2787 = n2786;
      48'b000000000000000001000000000000000000000000000000: n2787 = n2786;
      48'b000000000000000000100000000000000000000000000000: n2787 = n2786;
      48'b000000000000000000010000000000000000000000000000: n2787 = n2786;
      48'b000000000000000000001000000000000000000000000000: n2787 = n2786;
      48'b000000000000000000000100000000000000000000000000: n2787 = n2786;
      48'b000000000000000000000010000000000000000000000000: n2787 = n2786;
      48'b000000000000000000000001000000000000000000000000: n2787 = n2786;
      48'b000000000000000000000000100000000000000000000000: n2787 = n2786;
      48'b000000000000000000000000010000000000000000000000: n2787 = n2786;
      48'b000000000000000000000000001000000000000000000000: n2787 = n2786;
      48'b000000000000000000000000000100000000000000000000: n2787 = n2786;
      48'b000000000000000000000000000010000000000000000000: n2787 = n2786;
      48'b000000000000000000000000000001000000000000000000: n2787 = n2786;
      48'b000000000000000000000000000000100000000000000000: n2787 = n2786;
      48'b000000000000000000000000000000010000000000000000: n2787 = n2786;
      48'b000000000000000000000000000000001000000000000000: n2787 = n2786;
      48'b000000000000000000000000000000000100000000000000: n2787 = n2786;
      48'b000000000000000000000000000000000010000000000000: n2787 = n2786;
      48'b000000000000000000000000000000000001000000000000: n2787 = n2786;
      48'b000000000000000000000000000000000000100000000000: n2787 = n2786;
      48'b000000000000000000000000000000000000010000000000: n2787 = n2786;
      48'b000000000000000000000000000000000000001000000000: n2787 = n2786;
      48'b000000000000000000000000000000000000000100000000: n2787 = n2786;
      48'b000000000000000000000000000000000000000010000000: n2787 = n2786;
      48'b000000000000000000000000000000000000000001000000: n2787 = n2786;
      48'b000000000000000000000000000000000000000000100000: n2787 = n2786;
      48'b000000000000000000000000000000000000000000010000: n2787 = n2786;
      48'b000000000000000000000000000000000000000000001000: n2787 = n2786;
      48'b000000000000000000000000000000000000000000000100: n2787 = n2786;
      48'b000000000000000000000000000000000000000000000010: n2787 = n2786;
      48'b000000000000000000000000000000000000000000000001: n2787 = n2786;
      default: n2787 = n2786;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2788 = gpr[47:40]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2789 = n2788;
      48'b010000000000000000000000000000000000000000000000: n2789 = n2788;
      48'b001000000000000000000000000000000000000000000000: n2789 = n2788;
      48'b000100000000000000000000000000000000000000000000: n2789 = di;
      48'b000010000000000000000000000000000000000000000000: n2789 = n2788;
      48'b000001000000000000000000000000000000000000000000: n2789 = n2788;
      48'b000000100000000000000000000000000000000000000000: n2789 = n2788;
      48'b000000010000000000000000000000000000000000000000: n2789 = n2788;
      48'b000000001000000000000000000000000000000000000000: n2789 = n2788;
      48'b000000000100000000000000000000000000000000000000: n2789 = n2788;
      48'b000000000010000000000000000000000000000000000000: n2789 = n2788;
      48'b000000000001000000000000000000000000000000000000: n2789 = n2788;
      48'b000000000000100000000000000000000000000000000000: n2789 = n2788;
      48'b000000000000010000000000000000000000000000000000: n2789 = n2788;
      48'b000000000000001000000000000000000000000000000000: n2789 = n2788;
      48'b000000000000000100000000000000000000000000000000: n2789 = n2788;
      48'b000000000000000010000000000000000000000000000000: n2789 = n2788;
      48'b000000000000000001000000000000000000000000000000: n2789 = n2788;
      48'b000000000000000000100000000000000000000000000000: n2789 = n2788;
      48'b000000000000000000010000000000000000000000000000: n2789 = n2788;
      48'b000000000000000000001000000000000000000000000000: n2789 = n2788;
      48'b000000000000000000000100000000000000000000000000: n2789 = n2788;
      48'b000000000000000000000010000000000000000000000000: n2789 = n2788;
      48'b000000000000000000000001000000000000000000000000: n2789 = n2788;
      48'b000000000000000000000000100000000000000000000000: n2789 = n2788;
      48'b000000000000000000000000010000000000000000000000: n2789 = n2788;
      48'b000000000000000000000000001000000000000000000000: n2789 = n2788;
      48'b000000000000000000000000000100000000000000000000: n2789 = n2788;
      48'b000000000000000000000000000010000000000000000000: n2789 = n2788;
      48'b000000000000000000000000000001000000000000000000: n2789 = n2788;
      48'b000000000000000000000000000000100000000000000000: n2789 = n2788;
      48'b000000000000000000000000000000010000000000000000: n2789 = n2788;
      48'b000000000000000000000000000000001000000000000000: n2789 = n2788;
      48'b000000000000000000000000000000000100000000000000: n2789 = n2788;
      48'b000000000000000000000000000000000010000000000000: n2789 = n2788;
      48'b000000000000000000000000000000000001000000000000: n2789 = n2788;
      48'b000000000000000000000000000000000000100000000000: n2789 = n2788;
      48'b000000000000000000000000000000000000010000000000: n2789 = n2788;
      48'b000000000000000000000000000000000000001000000000: n2789 = n2788;
      48'b000000000000000000000000000000000000000100000000: n2789 = n2788;
      48'b000000000000000000000000000000000000000010000000: n2789 = n2788;
      48'b000000000000000000000000000000000000000001000000: n2789 = n2788;
      48'b000000000000000000000000000000000000000000100000: n2789 = n2788;
      48'b000000000000000000000000000000000000000000010000: n2789 = n2788;
      48'b000000000000000000000000000000000000000000001000: n2789 = n2788;
      48'b000000000000000000000000000000000000000000000100: n2789 = n2788;
      48'b000000000000000000000000000000000000000000000010: n2789 = n2788;
      48'b000000000000000000000000000000000000000000000001: n2789 = n2788;
      default: n2789 = n2788;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2790 = gpr[55:48]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2791 = n2790;
      48'b010000000000000000000000000000000000000000000000: n2791 = n2790;
      48'b001000000000000000000000000000000000000000000000: n2791 = n2790;
      48'b000100000000000000000000000000000000000000000000: n2791 = n2790;
      48'b000010000000000000000000000000000000000000000000: n2791 = n2790;
      48'b000001000000000000000000000000000000000000000000: n2791 = n2790;
      48'b000000100000000000000000000000000000000000000000: n2791 = n2790;
      48'b000000010000000000000000000000000000000000000000: n2791 = n2790;
      48'b000000001000000000000000000000000000000000000000: n2791 = di;
      48'b000000000100000000000000000000000000000000000000: n2791 = n2790;
      48'b000000000010000000000000000000000000000000000000: n2791 = n2790;
      48'b000000000001000000000000000000000000000000000000: n2791 = n2790;
      48'b000000000000100000000000000000000000000000000000: n2791 = n2790;
      48'b000000000000010000000000000000000000000000000000: n2791 = n2790;
      48'b000000000000001000000000000000000000000000000000: n2791 = n2790;
      48'b000000000000000100000000000000000000000000000000: n2791 = n2790;
      48'b000000000000000010000000000000000000000000000000: n2791 = n2790;
      48'b000000000000000001000000000000000000000000000000: n2791 = n2790;
      48'b000000000000000000100000000000000000000000000000: n2791 = n2790;
      48'b000000000000000000010000000000000000000000000000: n2791 = n2790;
      48'b000000000000000000001000000000000000000000000000: n2791 = n2790;
      48'b000000000000000000000100000000000000000000000000: n2791 = n2790;
      48'b000000000000000000000010000000000000000000000000: n2791 = n2790;
      48'b000000000000000000000001000000000000000000000000: n2791 = n2790;
      48'b000000000000000000000000100000000000000000000000: n2791 = n2790;
      48'b000000000000000000000000010000000000000000000000: n2791 = n2790;
      48'b000000000000000000000000001000000000000000000000: n2791 = n2790;
      48'b000000000000000000000000000100000000000000000000: n2791 = n2790;
      48'b000000000000000000000000000010000000000000000000: n2791 = n2790;
      48'b000000000000000000000000000001000000000000000000: n2791 = n2790;
      48'b000000000000000000000000000000100000000000000000: n2791 = n2790;
      48'b000000000000000000000000000000010000000000000000: n2791 = n2790;
      48'b000000000000000000000000000000001000000000000000: n2791 = n2790;
      48'b000000000000000000000000000000000100000000000000: n2791 = n2790;
      48'b000000000000000000000000000000000010000000000000: n2791 = n2790;
      48'b000000000000000000000000000000000001000000000000: n2791 = n2790;
      48'b000000000000000000000000000000000000100000000000: n2791 = n2790;
      48'b000000000000000000000000000000000000010000000000: n2791 = n2790;
      48'b000000000000000000000000000000000000001000000000: n2791 = n2790;
      48'b000000000000000000000000000000000000000100000000: n2791 = n2790;
      48'b000000000000000000000000000000000000000010000000: n2791 = n2790;
      48'b000000000000000000000000000000000000000001000000: n2791 = n2790;
      48'b000000000000000000000000000000000000000000100000: n2791 = n2790;
      48'b000000000000000000000000000000000000000000010000: n2791 = n2790;
      48'b000000000000000000000000000000000000000000001000: n2791 = n2790;
      48'b000000000000000000000000000000000000000000000100: n2791 = n2790;
      48'b000000000000000000000000000000000000000000000010: n2791 = n2790;
      48'b000000000000000000000000000000000000000000000001: n2791 = n2790;
      default: n2791 = n2790;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2792 = gpr[63:56]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2793 = n2792;
      48'b010000000000000000000000000000000000000000000000: n2793 = n2792;
      48'b001000000000000000000000000000000000000000000000: n2793 = n2792;
      48'b000100000000000000000000000000000000000000000000: n2793 = n2792;
      48'b000010000000000000000000000000000000000000000000: n2793 = n2792;
      48'b000001000000000000000000000000000000000000000000: n2793 = n2792;
      48'b000000100000000000000000000000000000000000000000: n2793 = n2792;
      48'b000000010000000000000000000000000000000000000000: n2793 = di;
      48'b000000001000000000000000000000000000000000000000: n2793 = n2792;
      48'b000000000100000000000000000000000000000000000000: n2793 = n2792;
      48'b000000000010000000000000000000000000000000000000: n2793 = n2792;
      48'b000000000001000000000000000000000000000000000000: n2793 = n2792;
      48'b000000000000100000000000000000000000000000000000: n2793 = n2792;
      48'b000000000000010000000000000000000000000000000000: n2793 = n2792;
      48'b000000000000001000000000000000000000000000000000: n2793 = n2792;
      48'b000000000000000100000000000000000000000000000000: n2793 = n2792;
      48'b000000000000000010000000000000000000000000000000: n2793 = n2792;
      48'b000000000000000001000000000000000000000000000000: n2793 = n2792;
      48'b000000000000000000100000000000000000000000000000: n2793 = n2792;
      48'b000000000000000000010000000000000000000000000000: n2793 = n2792;
      48'b000000000000000000001000000000000000000000000000: n2793 = n2792;
      48'b000000000000000000000100000000000000000000000000: n2793 = n2792;
      48'b000000000000000000000010000000000000000000000000: n2793 = n2792;
      48'b000000000000000000000001000000000000000000000000: n2793 = n2792;
      48'b000000000000000000000000100000000000000000000000: n2793 = n2792;
      48'b000000000000000000000000010000000000000000000000: n2793 = n2792;
      48'b000000000000000000000000001000000000000000000000: n2793 = n2792;
      48'b000000000000000000000000000100000000000000000000: n2793 = n2792;
      48'b000000000000000000000000000010000000000000000000: n2793 = n2792;
      48'b000000000000000000000000000001000000000000000000: n2793 = n2792;
      48'b000000000000000000000000000000100000000000000000: n2793 = n2792;
      48'b000000000000000000000000000000010000000000000000: n2793 = n2792;
      48'b000000000000000000000000000000001000000000000000: n2793 = n2792;
      48'b000000000000000000000000000000000100000000000000: n2793 = n2792;
      48'b000000000000000000000000000000000010000000000000: n2793 = n2792;
      48'b000000000000000000000000000000000001000000000000: n2793 = n2792;
      48'b000000000000000000000000000000000000100000000000: n2793 = n2792;
      48'b000000000000000000000000000000000000010000000000: n2793 = n2792;
      48'b000000000000000000000000000000000000001000000000: n2793 = n2792;
      48'b000000000000000000000000000000000000000100000000: n2793 = n2792;
      48'b000000000000000000000000000000000000000010000000: n2793 = n2792;
      48'b000000000000000000000000000000000000000001000000: n2793 = n2792;
      48'b000000000000000000000000000000000000000000100000: n2793 = n2792;
      48'b000000000000000000000000000000000000000000010000: n2793 = n2792;
      48'b000000000000000000000000000000000000000000001000: n2793 = n2792;
      48'b000000000000000000000000000000000000000000000100: n2793 = n2792;
      48'b000000000000000000000000000000000000000000000010: n2793 = n2792;
      48'b000000000000000000000000000000000000000000000001: n2793 = n2792;
      default: n2793 = n2792;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2794 = gpr[71:64]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2795 = n2794;
      48'b010000000000000000000000000000000000000000000000: n2795 = n2794;
      48'b001000000000000000000000000000000000000000000000: n2795 = n2794;
      48'b000100000000000000000000000000000000000000000000: n2795 = n2794;
      48'b000010000000000000000000000000000000000000000000: n2795 = n2794;
      48'b000001000000000000000000000000000000000000000000: n2795 = n2794;
      48'b000000100000000000000000000000000000000000000000: n2795 = di;
      48'b000000010000000000000000000000000000000000000000: n2795 = n2794;
      48'b000000001000000000000000000000000000000000000000: n2795 = n2794;
      48'b000000000100000000000000000000000000000000000000: n2795 = n2794;
      48'b000000000010000000000000000000000000000000000000: n2795 = n2794;
      48'b000000000001000000000000000000000000000000000000: n2795 = n2794;
      48'b000000000000100000000000000000000000000000000000: n2795 = n2794;
      48'b000000000000010000000000000000000000000000000000: n2795 = n2794;
      48'b000000000000001000000000000000000000000000000000: n2795 = n2794;
      48'b000000000000000100000000000000000000000000000000: n2795 = n2794;
      48'b000000000000000010000000000000000000000000000000: n2795 = n2794;
      48'b000000000000000001000000000000000000000000000000: n2795 = n2794;
      48'b000000000000000000100000000000000000000000000000: n2795 = n2794;
      48'b000000000000000000010000000000000000000000000000: n2795 = n2794;
      48'b000000000000000000001000000000000000000000000000: n2795 = n2794;
      48'b000000000000000000000100000000000000000000000000: n2795 = n2794;
      48'b000000000000000000000010000000000000000000000000: n2795 = n2794;
      48'b000000000000000000000001000000000000000000000000: n2795 = n2794;
      48'b000000000000000000000000100000000000000000000000: n2795 = n2794;
      48'b000000000000000000000000010000000000000000000000: n2795 = n2794;
      48'b000000000000000000000000001000000000000000000000: n2795 = n2794;
      48'b000000000000000000000000000100000000000000000000: n2795 = n2794;
      48'b000000000000000000000000000010000000000000000000: n2795 = n2794;
      48'b000000000000000000000000000001000000000000000000: n2795 = n2794;
      48'b000000000000000000000000000000100000000000000000: n2795 = n2794;
      48'b000000000000000000000000000000010000000000000000: n2795 = n2794;
      48'b000000000000000000000000000000001000000000000000: n2795 = n2794;
      48'b000000000000000000000000000000000100000000000000: n2795 = n2794;
      48'b000000000000000000000000000000000010000000000000: n2795 = n2794;
      48'b000000000000000000000000000000000001000000000000: n2795 = n2794;
      48'b000000000000000000000000000000000000100000000000: n2795 = n2794;
      48'b000000000000000000000000000000000000010000000000: n2795 = n2794;
      48'b000000000000000000000000000000000000001000000000: n2795 = n2794;
      48'b000000000000000000000000000000000000000100000000: n2795 = n2794;
      48'b000000000000000000000000000000000000000010000000: n2795 = n2794;
      48'b000000000000000000000000000000000000000001000000: n2795 = n2794;
      48'b000000000000000000000000000000000000000000100000: n2795 = n2794;
      48'b000000000000000000000000000000000000000000010000: n2795 = n2794;
      48'b000000000000000000000000000000000000000000001000: n2795 = n2794;
      48'b000000000000000000000000000000000000000000000100: n2795 = n2794;
      48'b000000000000000000000000000000000000000000000010: n2795 = n2794;
      48'b000000000000000000000000000000000000000000000001: n2795 = n2794;
      default: n2795 = n2794;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2796 = gpr[79:72]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2797 = n2796;
      48'b010000000000000000000000000000000000000000000000: n2797 = n2796;
      48'b001000000000000000000000000000000000000000000000: n2797 = n2796;
      48'b000100000000000000000000000000000000000000000000: n2797 = n2796;
      48'b000010000000000000000000000000000000000000000000: n2797 = n2796;
      48'b000001000000000000000000000000000000000000000000: n2797 = n2796;
      48'b000000100000000000000000000000000000000000000000: n2797 = n2796;
      48'b000000010000000000000000000000000000000000000000: n2797 = n2796;
      48'b000000001000000000000000000000000000000000000000: n2797 = n2796;
      48'b000000000100000000000000000000000000000000000000: n2797 = n2796;
      48'b000000000010000000000000000000000000000000000000: n2797 = n2796;
      48'b000000000001000000000000000000000000000000000000: n2797 = di;
      48'b000000000000100000000000000000000000000000000000: n2797 = n2796;
      48'b000000000000010000000000000000000000000000000000: n2797 = n2796;
      48'b000000000000001000000000000000000000000000000000: n2797 = n2796;
      48'b000000000000000100000000000000000000000000000000: n2797 = n2796;
      48'b000000000000000010000000000000000000000000000000: n2797 = n2796;
      48'b000000000000000001000000000000000000000000000000: n2797 = n2796;
      48'b000000000000000000100000000000000000000000000000: n2797 = n2796;
      48'b000000000000000000010000000000000000000000000000: n2797 = n2796;
      48'b000000000000000000001000000000000000000000000000: n2797 = n2796;
      48'b000000000000000000000100000000000000000000000000: n2797 = n2796;
      48'b000000000000000000000010000000000000000000000000: n2797 = n2796;
      48'b000000000000000000000001000000000000000000000000: n2797 = n2796;
      48'b000000000000000000000000100000000000000000000000: n2797 = n2796;
      48'b000000000000000000000000010000000000000000000000: n2797 = n2796;
      48'b000000000000000000000000001000000000000000000000: n2797 = n2796;
      48'b000000000000000000000000000100000000000000000000: n2797 = n2796;
      48'b000000000000000000000000000010000000000000000000: n2797 = n2796;
      48'b000000000000000000000000000001000000000000000000: n2797 = n2796;
      48'b000000000000000000000000000000100000000000000000: n2797 = n2796;
      48'b000000000000000000000000000000010000000000000000: n2797 = n2796;
      48'b000000000000000000000000000000001000000000000000: n2797 = n2796;
      48'b000000000000000000000000000000000100000000000000: n2797 = n2796;
      48'b000000000000000000000000000000000010000000000000: n2797 = n2796;
      48'b000000000000000000000000000000000001000000000000: n2797 = n2796;
      48'b000000000000000000000000000000000000100000000000: n2797 = n2796;
      48'b000000000000000000000000000000000000010000000000: n2797 = n2796;
      48'b000000000000000000000000000000000000001000000000: n2797 = n2796;
      48'b000000000000000000000000000000000000000100000000: n2797 = n2796;
      48'b000000000000000000000000000000000000000010000000: n2797 = n2796;
      48'b000000000000000000000000000000000000000001000000: n2797 = n2796;
      48'b000000000000000000000000000000000000000000100000: n2797 = n2796;
      48'b000000000000000000000000000000000000000000010000: n2797 = n2796;
      48'b000000000000000000000000000000000000000000001000: n2797 = n2796;
      48'b000000000000000000000000000000000000000000000100: n2797 = n2796;
      48'b000000000000000000000000000000000000000000000010: n2797 = n2796;
      48'b000000000000000000000000000000000000000000000001: n2797 = n2796;
      default: n2797 = n2796;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2798 = gpr[87:80]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2799 = n2798;
      48'b010000000000000000000000000000000000000000000000: n2799 = n2798;
      48'b001000000000000000000000000000000000000000000000: n2799 = n2798;
      48'b000100000000000000000000000000000000000000000000: n2799 = n2798;
      48'b000010000000000000000000000000000000000000000000: n2799 = n2798;
      48'b000001000000000000000000000000000000000000000000: n2799 = n2798;
      48'b000000100000000000000000000000000000000000000000: n2799 = n2798;
      48'b000000010000000000000000000000000000000000000000: n2799 = n2798;
      48'b000000001000000000000000000000000000000000000000: n2799 = n2798;
      48'b000000000100000000000000000000000000000000000000: n2799 = n2798;
      48'b000000000010000000000000000000000000000000000000: n2799 = di;
      48'b000000000001000000000000000000000000000000000000: n2799 = n2798;
      48'b000000000000100000000000000000000000000000000000: n2799 = n2798;
      48'b000000000000010000000000000000000000000000000000: n2799 = n2798;
      48'b000000000000001000000000000000000000000000000000: n2799 = n2798;
      48'b000000000000000100000000000000000000000000000000: n2799 = n2798;
      48'b000000000000000010000000000000000000000000000000: n2799 = n2798;
      48'b000000000000000001000000000000000000000000000000: n2799 = n2798;
      48'b000000000000000000100000000000000000000000000000: n2799 = n2798;
      48'b000000000000000000010000000000000000000000000000: n2799 = n2798;
      48'b000000000000000000001000000000000000000000000000: n2799 = n2798;
      48'b000000000000000000000100000000000000000000000000: n2799 = n2798;
      48'b000000000000000000000010000000000000000000000000: n2799 = n2798;
      48'b000000000000000000000001000000000000000000000000: n2799 = n2798;
      48'b000000000000000000000000100000000000000000000000: n2799 = n2798;
      48'b000000000000000000000000010000000000000000000000: n2799 = n2798;
      48'b000000000000000000000000001000000000000000000000: n2799 = n2798;
      48'b000000000000000000000000000100000000000000000000: n2799 = n2798;
      48'b000000000000000000000000000010000000000000000000: n2799 = n2798;
      48'b000000000000000000000000000001000000000000000000: n2799 = n2798;
      48'b000000000000000000000000000000100000000000000000: n2799 = n2798;
      48'b000000000000000000000000000000010000000000000000: n2799 = n2798;
      48'b000000000000000000000000000000001000000000000000: n2799 = n2798;
      48'b000000000000000000000000000000000100000000000000: n2799 = n2798;
      48'b000000000000000000000000000000000010000000000000: n2799 = n2798;
      48'b000000000000000000000000000000000001000000000000: n2799 = n2798;
      48'b000000000000000000000000000000000000100000000000: n2799 = n2798;
      48'b000000000000000000000000000000000000010000000000: n2799 = n2798;
      48'b000000000000000000000000000000000000001000000000: n2799 = n2798;
      48'b000000000000000000000000000000000000000100000000: n2799 = n2798;
      48'b000000000000000000000000000000000000000010000000: n2799 = n2798;
      48'b000000000000000000000000000000000000000001000000: n2799 = n2798;
      48'b000000000000000000000000000000000000000000100000: n2799 = n2798;
      48'b000000000000000000000000000000000000000000010000: n2799 = n2798;
      48'b000000000000000000000000000000000000000000001000: n2799 = n2798;
      48'b000000000000000000000000000000000000000000000100: n2799 = n2798;
      48'b000000000000000000000000000000000000000000000010: n2799 = n2798;
      48'b000000000000000000000000000000000000000000000001: n2799 = n2798;
      default: n2799 = n2798;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2800 = gpr[95:88]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2801 = n2800;
      48'b010000000000000000000000000000000000000000000000: n2801 = n2800;
      48'b001000000000000000000000000000000000000000000000: n2801 = n2800;
      48'b000100000000000000000000000000000000000000000000: n2801 = n2800;
      48'b000010000000000000000000000000000000000000000000: n2801 = n2800;
      48'b000001000000000000000000000000000000000000000000: n2801 = n2800;
      48'b000000100000000000000000000000000000000000000000: n2801 = n2800;
      48'b000000010000000000000000000000000000000000000000: n2801 = n2800;
      48'b000000001000000000000000000000000000000000000000: n2801 = n2800;
      48'b000000000100000000000000000000000000000000000000: n2801 = di;
      48'b000000000010000000000000000000000000000000000000: n2801 = n2800;
      48'b000000000001000000000000000000000000000000000000: n2801 = n2800;
      48'b000000000000100000000000000000000000000000000000: n2801 = n2800;
      48'b000000000000010000000000000000000000000000000000: n2801 = n2800;
      48'b000000000000001000000000000000000000000000000000: n2801 = n2800;
      48'b000000000000000100000000000000000000000000000000: n2801 = n2800;
      48'b000000000000000010000000000000000000000000000000: n2801 = n2800;
      48'b000000000000000001000000000000000000000000000000: n2801 = n2800;
      48'b000000000000000000100000000000000000000000000000: n2801 = n2800;
      48'b000000000000000000010000000000000000000000000000: n2801 = n2800;
      48'b000000000000000000001000000000000000000000000000: n2801 = n2800;
      48'b000000000000000000000100000000000000000000000000: n2801 = n2800;
      48'b000000000000000000000010000000000000000000000000: n2801 = n2800;
      48'b000000000000000000000001000000000000000000000000: n2801 = n2800;
      48'b000000000000000000000000100000000000000000000000: n2801 = n2800;
      48'b000000000000000000000000010000000000000000000000: n2801 = n2800;
      48'b000000000000000000000000001000000000000000000000: n2801 = n2800;
      48'b000000000000000000000000000100000000000000000000: n2801 = n2800;
      48'b000000000000000000000000000010000000000000000000: n2801 = n2800;
      48'b000000000000000000000000000001000000000000000000: n2801 = n2800;
      48'b000000000000000000000000000000100000000000000000: n2801 = n2800;
      48'b000000000000000000000000000000010000000000000000: n2801 = n2800;
      48'b000000000000000000000000000000001000000000000000: n2801 = n2800;
      48'b000000000000000000000000000000000100000000000000: n2801 = n2800;
      48'b000000000000000000000000000000000010000000000000: n2801 = n2800;
      48'b000000000000000000000000000000000001000000000000: n2801 = n2800;
      48'b000000000000000000000000000000000000100000000000: n2801 = n2800;
      48'b000000000000000000000000000000000000010000000000: n2801 = n2800;
      48'b000000000000000000000000000000000000001000000000: n2801 = n2800;
      48'b000000000000000000000000000000000000000100000000: n2801 = n2800;
      48'b000000000000000000000000000000000000000010000000: n2801 = n2800;
      48'b000000000000000000000000000000000000000001000000: n2801 = n2800;
      48'b000000000000000000000000000000000000000000100000: n2801 = n2800;
      48'b000000000000000000000000000000000000000000010000: n2801 = n2800;
      48'b000000000000000000000000000000000000000000001000: n2801 = n2800;
      48'b000000000000000000000000000000000000000000000100: n2801 = n2800;
      48'b000000000000000000000000000000000000000000000010: n2801 = n2800;
      48'b000000000000000000000000000000000000000000000001: n2801 = n2800;
      default: n2801 = n2800;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2802 = gpr[103:96]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2803 = n2802;
      48'b010000000000000000000000000000000000000000000000: n2803 = n2802;
      48'b001000000000000000000000000000000000000000000000: n2803 = n2802;
      48'b000100000000000000000000000000000000000000000000: n2803 = n2802;
      48'b000010000000000000000000000000000000000000000000: n2803 = n2802;
      48'b000001000000000000000000000000000000000000000000: n2803 = n2802;
      48'b000000100000000000000000000000000000000000000000: n2803 = n2802;
      48'b000000010000000000000000000000000000000000000000: n2803 = n2802;
      48'b000000001000000000000000000000000000000000000000: n2803 = n2802;
      48'b000000000100000000000000000000000000000000000000: n2803 = n2802;
      48'b000000000010000000000000000000000000000000000000: n2803 = n2802;
      48'b000000000001000000000000000000000000000000000000: n2803 = n2802;
      48'b000000000000100000000000000000000000000000000000: n2803 = n2802;
      48'b000000000000010000000000000000000000000000000000: n2803 = n2802;
      48'b000000000000001000000000000000000000000000000000: n2803 = di;
      48'b000000000000000100000000000000000000000000000000: n2803 = n2802;
      48'b000000000000000010000000000000000000000000000000: n2803 = n2802;
      48'b000000000000000001000000000000000000000000000000: n2803 = n2802;
      48'b000000000000000000100000000000000000000000000000: n2803 = n2802;
      48'b000000000000000000010000000000000000000000000000: n2803 = n2802;
      48'b000000000000000000001000000000000000000000000000: n2803 = n2802;
      48'b000000000000000000000100000000000000000000000000: n2803 = n2802;
      48'b000000000000000000000010000000000000000000000000: n2803 = n2802;
      48'b000000000000000000000001000000000000000000000000: n2803 = n2802;
      48'b000000000000000000000000100000000000000000000000: n2803 = n2802;
      48'b000000000000000000000000010000000000000000000000: n2803 = n2802;
      48'b000000000000000000000000001000000000000000000000: n2803 = n2802;
      48'b000000000000000000000000000100000000000000000000: n2803 = n2802;
      48'b000000000000000000000000000010000000000000000000: n2803 = n2802;
      48'b000000000000000000000000000001000000000000000000: n2803 = n2802;
      48'b000000000000000000000000000000100000000000000000: n2803 = n2802;
      48'b000000000000000000000000000000010000000000000000: n2803 = n2802;
      48'b000000000000000000000000000000001000000000000000: n2803 = n2802;
      48'b000000000000000000000000000000000100000000000000: n2803 = n2802;
      48'b000000000000000000000000000000000010000000000000: n2803 = n2802;
      48'b000000000000000000000000000000000001000000000000: n2803 = n2802;
      48'b000000000000000000000000000000000000100000000000: n2803 = n2802;
      48'b000000000000000000000000000000000000010000000000: n2803 = n2802;
      48'b000000000000000000000000000000000000001000000000: n2803 = n2802;
      48'b000000000000000000000000000000000000000100000000: n2803 = n2802;
      48'b000000000000000000000000000000000000000010000000: n2803 = n2802;
      48'b000000000000000000000000000000000000000001000000: n2803 = n2802;
      48'b000000000000000000000000000000000000000000100000: n2803 = n2802;
      48'b000000000000000000000000000000000000000000010000: n2803 = n2802;
      48'b000000000000000000000000000000000000000000001000: n2803 = n2802;
      48'b000000000000000000000000000000000000000000000100: n2803 = n2802;
      48'b000000000000000000000000000000000000000000000010: n2803 = n2802;
      48'b000000000000000000000000000000000000000000000001: n2803 = n2802;
      default: n2803 = n2802;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2804 = gpr[111:104]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2805 = n2804;
      48'b010000000000000000000000000000000000000000000000: n2805 = n2804;
      48'b001000000000000000000000000000000000000000000000: n2805 = n2804;
      48'b000100000000000000000000000000000000000000000000: n2805 = n2804;
      48'b000010000000000000000000000000000000000000000000: n2805 = n2804;
      48'b000001000000000000000000000000000000000000000000: n2805 = n2804;
      48'b000000100000000000000000000000000000000000000000: n2805 = n2804;
      48'b000000010000000000000000000000000000000000000000: n2805 = n2804;
      48'b000000001000000000000000000000000000000000000000: n2805 = n2804;
      48'b000000000100000000000000000000000000000000000000: n2805 = n2804;
      48'b000000000010000000000000000000000000000000000000: n2805 = n2804;
      48'b000000000001000000000000000000000000000000000000: n2805 = n2804;
      48'b000000000000100000000000000000000000000000000000: n2805 = n2804;
      48'b000000000000010000000000000000000000000000000000: n2805 = di;
      48'b000000000000001000000000000000000000000000000000: n2805 = n2804;
      48'b000000000000000100000000000000000000000000000000: n2805 = n2804;
      48'b000000000000000010000000000000000000000000000000: n2805 = n2804;
      48'b000000000000000001000000000000000000000000000000: n2805 = n2804;
      48'b000000000000000000100000000000000000000000000000: n2805 = n2804;
      48'b000000000000000000010000000000000000000000000000: n2805 = n2804;
      48'b000000000000000000001000000000000000000000000000: n2805 = n2804;
      48'b000000000000000000000100000000000000000000000000: n2805 = n2804;
      48'b000000000000000000000010000000000000000000000000: n2805 = n2804;
      48'b000000000000000000000001000000000000000000000000: n2805 = n2804;
      48'b000000000000000000000000100000000000000000000000: n2805 = n2804;
      48'b000000000000000000000000010000000000000000000000: n2805 = n2804;
      48'b000000000000000000000000001000000000000000000000: n2805 = n2804;
      48'b000000000000000000000000000100000000000000000000: n2805 = n2804;
      48'b000000000000000000000000000010000000000000000000: n2805 = n2804;
      48'b000000000000000000000000000001000000000000000000: n2805 = n2804;
      48'b000000000000000000000000000000100000000000000000: n2805 = n2804;
      48'b000000000000000000000000000000010000000000000000: n2805 = n2804;
      48'b000000000000000000000000000000001000000000000000: n2805 = n2804;
      48'b000000000000000000000000000000000100000000000000: n2805 = n2804;
      48'b000000000000000000000000000000000010000000000000: n2805 = n2804;
      48'b000000000000000000000000000000000001000000000000: n2805 = n2804;
      48'b000000000000000000000000000000000000100000000000: n2805 = n2804;
      48'b000000000000000000000000000000000000010000000000: n2805 = n2804;
      48'b000000000000000000000000000000000000001000000000: n2805 = n2804;
      48'b000000000000000000000000000000000000000100000000: n2805 = n2804;
      48'b000000000000000000000000000000000000000010000000: n2805 = n2804;
      48'b000000000000000000000000000000000000000001000000: n2805 = n2804;
      48'b000000000000000000000000000000000000000000100000: n2805 = n2804;
      48'b000000000000000000000000000000000000000000010000: n2805 = n2804;
      48'b000000000000000000000000000000000000000000001000: n2805 = n2804;
      48'b000000000000000000000000000000000000000000000100: n2805 = n2804;
      48'b000000000000000000000000000000000000000000000010: n2805 = n2804;
      48'b000000000000000000000000000000000000000000000001: n2805 = n2804;
      default: n2805 = n2804;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2806 = gpr[119:112]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2807 = n2806;
      48'b010000000000000000000000000000000000000000000000: n2807 = n2806;
      48'b001000000000000000000000000000000000000000000000: n2807 = n2806;
      48'b000100000000000000000000000000000000000000000000: n2807 = n2806;
      48'b000010000000000000000000000000000000000000000000: n2807 = n2806;
      48'b000001000000000000000000000000000000000000000000: n2807 = n2806;
      48'b000000100000000000000000000000000000000000000000: n2807 = n2806;
      48'b000000010000000000000000000000000000000000000000: n2807 = n2806;
      48'b000000001000000000000000000000000000000000000000: n2807 = n2806;
      48'b000000000100000000000000000000000000000000000000: n2807 = n2806;
      48'b000000000010000000000000000000000000000000000000: n2807 = n2806;
      48'b000000000001000000000000000000000000000000000000: n2807 = n2806;
      48'b000000000000100000000000000000000000000000000000: n2807 = di;
      48'b000000000000010000000000000000000000000000000000: n2807 = n2806;
      48'b000000000000001000000000000000000000000000000000: n2807 = n2806;
      48'b000000000000000100000000000000000000000000000000: n2807 = n2806;
      48'b000000000000000010000000000000000000000000000000: n2807 = n2806;
      48'b000000000000000001000000000000000000000000000000: n2807 = n2806;
      48'b000000000000000000100000000000000000000000000000: n2807 = n2806;
      48'b000000000000000000010000000000000000000000000000: n2807 = n2806;
      48'b000000000000000000001000000000000000000000000000: n2807 = n2806;
      48'b000000000000000000000100000000000000000000000000: n2807 = n2806;
      48'b000000000000000000000010000000000000000000000000: n2807 = n2806;
      48'b000000000000000000000001000000000000000000000000: n2807 = n2806;
      48'b000000000000000000000000100000000000000000000000: n2807 = n2806;
      48'b000000000000000000000000010000000000000000000000: n2807 = n2806;
      48'b000000000000000000000000001000000000000000000000: n2807 = n2806;
      48'b000000000000000000000000000100000000000000000000: n2807 = n2806;
      48'b000000000000000000000000000010000000000000000000: n2807 = n2806;
      48'b000000000000000000000000000001000000000000000000: n2807 = n2806;
      48'b000000000000000000000000000000100000000000000000: n2807 = n2806;
      48'b000000000000000000000000000000010000000000000000: n2807 = n2806;
      48'b000000000000000000000000000000001000000000000000: n2807 = n2806;
      48'b000000000000000000000000000000000100000000000000: n2807 = n2806;
      48'b000000000000000000000000000000000010000000000000: n2807 = n2806;
      48'b000000000000000000000000000000000001000000000000: n2807 = n2806;
      48'b000000000000000000000000000000000000100000000000: n2807 = n2806;
      48'b000000000000000000000000000000000000010000000000: n2807 = n2806;
      48'b000000000000000000000000000000000000001000000000: n2807 = n2806;
      48'b000000000000000000000000000000000000000100000000: n2807 = n2806;
      48'b000000000000000000000000000000000000000010000000: n2807 = n2806;
      48'b000000000000000000000000000000000000000001000000: n2807 = n2806;
      48'b000000000000000000000000000000000000000000100000: n2807 = n2806;
      48'b000000000000000000000000000000000000000000010000: n2807 = n2806;
      48'b000000000000000000000000000000000000000000001000: n2807 = n2806;
      48'b000000000000000000000000000000000000000000000100: n2807 = n2806;
      48'b000000000000000000000000000000000000000000000010: n2807 = n2806;
      48'b000000000000000000000000000000000000000000000001: n2807 = n2806;
      default: n2807 = n2806;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2808 = gpr[127:120]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2809 = n2808;
      48'b010000000000000000000000000000000000000000000000: n2809 = n2808;
      48'b001000000000000000000000000000000000000000000000: n2809 = n2808;
      48'b000100000000000000000000000000000000000000000000: n2809 = n2808;
      48'b000010000000000000000000000000000000000000000000: n2809 = n2808;
      48'b000001000000000000000000000000000000000000000000: n2809 = n2808;
      48'b000000100000000000000000000000000000000000000000: n2809 = n2808;
      48'b000000010000000000000000000000000000000000000000: n2809 = n2808;
      48'b000000001000000000000000000000000000000000000000: n2809 = n2808;
      48'b000000000100000000000000000000000000000000000000: n2809 = n2808;
      48'b000000000010000000000000000000000000000000000000: n2809 = n2808;
      48'b000000000001000000000000000000000000000000000000: n2809 = n2808;
      48'b000000000000100000000000000000000000000000000000: n2809 = n2808;
      48'b000000000000010000000000000000000000000000000000: n2809 = n2808;
      48'b000000000000001000000000000000000000000000000000: n2809 = n2808;
      48'b000000000000000100000000000000000000000000000000: n2809 = n2808;
      48'b000000000000000010000000000000000000000000000000: n2809 = n2808;
      48'b000000000000000001000000000000000000000000000000: n2809 = di;
      48'b000000000000000000100000000000000000000000000000: n2809 = n2808;
      48'b000000000000000000010000000000000000000000000000: n2809 = n2808;
      48'b000000000000000000001000000000000000000000000000: n2809 = n2808;
      48'b000000000000000000000100000000000000000000000000: n2809 = n2808;
      48'b000000000000000000000010000000000000000000000000: n2809 = n2808;
      48'b000000000000000000000001000000000000000000000000: n2809 = n2808;
      48'b000000000000000000000000100000000000000000000000: n2809 = n2808;
      48'b000000000000000000000000010000000000000000000000: n2809 = n2808;
      48'b000000000000000000000000001000000000000000000000: n2809 = n2808;
      48'b000000000000000000000000000100000000000000000000: n2809 = n2808;
      48'b000000000000000000000000000010000000000000000000: n2809 = n2808;
      48'b000000000000000000000000000001000000000000000000: n2809 = n2808;
      48'b000000000000000000000000000000100000000000000000: n2809 = n2808;
      48'b000000000000000000000000000000010000000000000000: n2809 = n2808;
      48'b000000000000000000000000000000001000000000000000: n2809 = n2808;
      48'b000000000000000000000000000000000100000000000000: n2809 = n2808;
      48'b000000000000000000000000000000000010000000000000: n2809 = n2808;
      48'b000000000000000000000000000000000001000000000000: n2809 = n2808;
      48'b000000000000000000000000000000000000100000000000: n2809 = n2808;
      48'b000000000000000000000000000000000000010000000000: n2809 = n2808;
      48'b000000000000000000000000000000000000001000000000: n2809 = n2808;
      48'b000000000000000000000000000000000000000100000000: n2809 = n2808;
      48'b000000000000000000000000000000000000000010000000: n2809 = n2808;
      48'b000000000000000000000000000000000000000001000000: n2809 = n2808;
      48'b000000000000000000000000000000000000000000100000: n2809 = n2808;
      48'b000000000000000000000000000000000000000000010000: n2809 = n2808;
      48'b000000000000000000000000000000000000000000001000: n2809 = n2808;
      48'b000000000000000000000000000000000000000000000100: n2809 = n2808;
      48'b000000000000000000000000000000000000000000000010: n2809 = n2808;
      48'b000000000000000000000000000000000000000000000001: n2809 = n2808;
      default: n2809 = n2808;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2810 = gpr[135:128]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2811 = n2810;
      48'b010000000000000000000000000000000000000000000000: n2811 = n2810;
      48'b001000000000000000000000000000000000000000000000: n2811 = n2810;
      48'b000100000000000000000000000000000000000000000000: n2811 = n2810;
      48'b000010000000000000000000000000000000000000000000: n2811 = n2810;
      48'b000001000000000000000000000000000000000000000000: n2811 = n2810;
      48'b000000100000000000000000000000000000000000000000: n2811 = n2810;
      48'b000000010000000000000000000000000000000000000000: n2811 = n2810;
      48'b000000001000000000000000000000000000000000000000: n2811 = n2810;
      48'b000000000100000000000000000000000000000000000000: n2811 = n2810;
      48'b000000000010000000000000000000000000000000000000: n2811 = n2810;
      48'b000000000001000000000000000000000000000000000000: n2811 = n2810;
      48'b000000000000100000000000000000000000000000000000: n2811 = n2810;
      48'b000000000000010000000000000000000000000000000000: n2811 = n2810;
      48'b000000000000001000000000000000000000000000000000: n2811 = n2810;
      48'b000000000000000100000000000000000000000000000000: n2811 = n2810;
      48'b000000000000000010000000000000000000000000000000: n2811 = di;
      48'b000000000000000001000000000000000000000000000000: n2811 = n2810;
      48'b000000000000000000100000000000000000000000000000: n2811 = n2810;
      48'b000000000000000000010000000000000000000000000000: n2811 = n2810;
      48'b000000000000000000001000000000000000000000000000: n2811 = n2810;
      48'b000000000000000000000100000000000000000000000000: n2811 = n2810;
      48'b000000000000000000000010000000000000000000000000: n2811 = n2810;
      48'b000000000000000000000001000000000000000000000000: n2811 = n2810;
      48'b000000000000000000000000100000000000000000000000: n2811 = n2810;
      48'b000000000000000000000000010000000000000000000000: n2811 = n2810;
      48'b000000000000000000000000001000000000000000000000: n2811 = n2810;
      48'b000000000000000000000000000100000000000000000000: n2811 = n2810;
      48'b000000000000000000000000000010000000000000000000: n2811 = n2810;
      48'b000000000000000000000000000001000000000000000000: n2811 = n2810;
      48'b000000000000000000000000000000100000000000000000: n2811 = n2810;
      48'b000000000000000000000000000000010000000000000000: n2811 = n2810;
      48'b000000000000000000000000000000001000000000000000: n2811 = n2810;
      48'b000000000000000000000000000000000100000000000000: n2811 = n2810;
      48'b000000000000000000000000000000000010000000000000: n2811 = n2810;
      48'b000000000000000000000000000000000001000000000000: n2811 = n2810;
      48'b000000000000000000000000000000000000100000000000: n2811 = n2810;
      48'b000000000000000000000000000000000000010000000000: n2811 = n2810;
      48'b000000000000000000000000000000000000001000000000: n2811 = n2810;
      48'b000000000000000000000000000000000000000100000000: n2811 = n2810;
      48'b000000000000000000000000000000000000000010000000: n2811 = n2810;
      48'b000000000000000000000000000000000000000001000000: n2811 = n2810;
      48'b000000000000000000000000000000000000000000100000: n2811 = n2810;
      48'b000000000000000000000000000000000000000000010000: n2811 = n2810;
      48'b000000000000000000000000000000000000000000001000: n2811 = n2810;
      48'b000000000000000000000000000000000000000000000100: n2811 = n2810;
      48'b000000000000000000000000000000000000000000000010: n2811 = n2810;
      48'b000000000000000000000000000000000000000000000001: n2811 = n2810;
      default: n2811 = n2810;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2812 = gpr[143:136]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2813 = n2812;
      48'b010000000000000000000000000000000000000000000000: n2813 = n2812;
      48'b001000000000000000000000000000000000000000000000: n2813 = n2812;
      48'b000100000000000000000000000000000000000000000000: n2813 = n2812;
      48'b000010000000000000000000000000000000000000000000: n2813 = n2812;
      48'b000001000000000000000000000000000000000000000000: n2813 = n2812;
      48'b000000100000000000000000000000000000000000000000: n2813 = n2812;
      48'b000000010000000000000000000000000000000000000000: n2813 = n2812;
      48'b000000001000000000000000000000000000000000000000: n2813 = n2812;
      48'b000000000100000000000000000000000000000000000000: n2813 = n2812;
      48'b000000000010000000000000000000000000000000000000: n2813 = n2812;
      48'b000000000001000000000000000000000000000000000000: n2813 = n2812;
      48'b000000000000100000000000000000000000000000000000: n2813 = n2812;
      48'b000000000000010000000000000000000000000000000000: n2813 = n2812;
      48'b000000000000001000000000000000000000000000000000: n2813 = n2812;
      48'b000000000000000100000000000000000000000000000000: n2813 = di;
      48'b000000000000000010000000000000000000000000000000: n2813 = n2812;
      48'b000000000000000001000000000000000000000000000000: n2813 = n2812;
      48'b000000000000000000100000000000000000000000000000: n2813 = n2812;
      48'b000000000000000000010000000000000000000000000000: n2813 = n2812;
      48'b000000000000000000001000000000000000000000000000: n2813 = n2812;
      48'b000000000000000000000100000000000000000000000000: n2813 = n2812;
      48'b000000000000000000000010000000000000000000000000: n2813 = n2812;
      48'b000000000000000000000001000000000000000000000000: n2813 = n2812;
      48'b000000000000000000000000100000000000000000000000: n2813 = n2812;
      48'b000000000000000000000000010000000000000000000000: n2813 = n2812;
      48'b000000000000000000000000001000000000000000000000: n2813 = n2812;
      48'b000000000000000000000000000100000000000000000000: n2813 = n2812;
      48'b000000000000000000000000000010000000000000000000: n2813 = n2812;
      48'b000000000000000000000000000001000000000000000000: n2813 = n2812;
      48'b000000000000000000000000000000100000000000000000: n2813 = n2812;
      48'b000000000000000000000000000000010000000000000000: n2813 = n2812;
      48'b000000000000000000000000000000001000000000000000: n2813 = n2812;
      48'b000000000000000000000000000000000100000000000000: n2813 = n2812;
      48'b000000000000000000000000000000000010000000000000: n2813 = n2812;
      48'b000000000000000000000000000000000001000000000000: n2813 = n2812;
      48'b000000000000000000000000000000000000100000000000: n2813 = n2812;
      48'b000000000000000000000000000000000000010000000000: n2813 = n2812;
      48'b000000000000000000000000000000000000001000000000: n2813 = n2812;
      48'b000000000000000000000000000000000000000100000000: n2813 = n2812;
      48'b000000000000000000000000000000000000000010000000: n2813 = n2812;
      48'b000000000000000000000000000000000000000001000000: n2813 = n2812;
      48'b000000000000000000000000000000000000000000100000: n2813 = n2812;
      48'b000000000000000000000000000000000000000000010000: n2813 = n2812;
      48'b000000000000000000000000000000000000000000001000: n2813 = n2812;
      48'b000000000000000000000000000000000000000000000100: n2813 = n2812;
      48'b000000000000000000000000000000000000000000000010: n2813 = n2812;
      48'b000000000000000000000000000000000000000000000001: n2813 = n2812;
      default: n2813 = n2812;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2814 = gpr[151:144]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2815 = n2814;
      48'b010000000000000000000000000000000000000000000000: n2815 = n2814;
      48'b001000000000000000000000000000000000000000000000: n2815 = n2814;
      48'b000100000000000000000000000000000000000000000000: n2815 = n2814;
      48'b000010000000000000000000000000000000000000000000: n2815 = n2814;
      48'b000001000000000000000000000000000000000000000000: n2815 = n2814;
      48'b000000100000000000000000000000000000000000000000: n2815 = n2814;
      48'b000000010000000000000000000000000000000000000000: n2815 = n2814;
      48'b000000001000000000000000000000000000000000000000: n2815 = n2814;
      48'b000000000100000000000000000000000000000000000000: n2815 = n2814;
      48'b000000000010000000000000000000000000000000000000: n2815 = n2814;
      48'b000000000001000000000000000000000000000000000000: n2815 = n2814;
      48'b000000000000100000000000000000000000000000000000: n2815 = n2814;
      48'b000000000000010000000000000000000000000000000000: n2815 = n2814;
      48'b000000000000001000000000000000000000000000000000: n2815 = n2814;
      48'b000000000000000100000000000000000000000000000000: n2815 = n2814;
      48'b000000000000000010000000000000000000000000000000: n2815 = n2814;
      48'b000000000000000001000000000000000000000000000000: n2815 = n2814;
      48'b000000000000000000100000000000000000000000000000: n2815 = n2814;
      48'b000000000000000000010000000000000000000000000000: n2815 = n2814;
      48'b000000000000000000001000000000000000000000000000: n2815 = di;
      48'b000000000000000000000100000000000000000000000000: n2815 = n2814;
      48'b000000000000000000000010000000000000000000000000: n2815 = n2814;
      48'b000000000000000000000001000000000000000000000000: n2815 = n2814;
      48'b000000000000000000000000100000000000000000000000: n2815 = n2814;
      48'b000000000000000000000000010000000000000000000000: n2815 = n2814;
      48'b000000000000000000000000001000000000000000000000: n2815 = n2814;
      48'b000000000000000000000000000100000000000000000000: n2815 = n2814;
      48'b000000000000000000000000000010000000000000000000: n2815 = n2814;
      48'b000000000000000000000000000001000000000000000000: n2815 = n2814;
      48'b000000000000000000000000000000100000000000000000: n2815 = n2814;
      48'b000000000000000000000000000000010000000000000000: n2815 = n2814;
      48'b000000000000000000000000000000001000000000000000: n2815 = n2814;
      48'b000000000000000000000000000000000100000000000000: n2815 = n2814;
      48'b000000000000000000000000000000000010000000000000: n2815 = n2814;
      48'b000000000000000000000000000000000001000000000000: n2815 = n2814;
      48'b000000000000000000000000000000000000100000000000: n2815 = n2814;
      48'b000000000000000000000000000000000000010000000000: n2815 = n2814;
      48'b000000000000000000000000000000000000001000000000: n2815 = n2814;
      48'b000000000000000000000000000000000000000100000000: n2815 = n2814;
      48'b000000000000000000000000000000000000000010000000: n2815 = n2814;
      48'b000000000000000000000000000000000000000001000000: n2815 = n2814;
      48'b000000000000000000000000000000000000000000100000: n2815 = n2814;
      48'b000000000000000000000000000000000000000000010000: n2815 = n2814;
      48'b000000000000000000000000000000000000000000001000: n2815 = n2814;
      48'b000000000000000000000000000000000000000000000100: n2815 = n2814;
      48'b000000000000000000000000000000000000000000000010: n2815 = n2814;
      48'b000000000000000000000000000000000000000000000001: n2815 = n2814;
      default: n2815 = n2814;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2816 = gpr[159:152]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2817 = n2816;
      48'b010000000000000000000000000000000000000000000000: n2817 = n2816;
      48'b001000000000000000000000000000000000000000000000: n2817 = n2816;
      48'b000100000000000000000000000000000000000000000000: n2817 = n2816;
      48'b000010000000000000000000000000000000000000000000: n2817 = n2816;
      48'b000001000000000000000000000000000000000000000000: n2817 = n2816;
      48'b000000100000000000000000000000000000000000000000: n2817 = n2816;
      48'b000000010000000000000000000000000000000000000000: n2817 = n2816;
      48'b000000001000000000000000000000000000000000000000: n2817 = n2816;
      48'b000000000100000000000000000000000000000000000000: n2817 = n2816;
      48'b000000000010000000000000000000000000000000000000: n2817 = n2816;
      48'b000000000001000000000000000000000000000000000000: n2817 = n2816;
      48'b000000000000100000000000000000000000000000000000: n2817 = n2816;
      48'b000000000000010000000000000000000000000000000000: n2817 = n2816;
      48'b000000000000001000000000000000000000000000000000: n2817 = n2816;
      48'b000000000000000100000000000000000000000000000000: n2817 = n2816;
      48'b000000000000000010000000000000000000000000000000: n2817 = n2816;
      48'b000000000000000001000000000000000000000000000000: n2817 = n2816;
      48'b000000000000000000100000000000000000000000000000: n2817 = n2816;
      48'b000000000000000000010000000000000000000000000000: n2817 = di;
      48'b000000000000000000001000000000000000000000000000: n2817 = n2816;
      48'b000000000000000000000100000000000000000000000000: n2817 = n2816;
      48'b000000000000000000000010000000000000000000000000: n2817 = n2816;
      48'b000000000000000000000001000000000000000000000000: n2817 = n2816;
      48'b000000000000000000000000100000000000000000000000: n2817 = n2816;
      48'b000000000000000000000000010000000000000000000000: n2817 = n2816;
      48'b000000000000000000000000001000000000000000000000: n2817 = n2816;
      48'b000000000000000000000000000100000000000000000000: n2817 = n2816;
      48'b000000000000000000000000000010000000000000000000: n2817 = n2816;
      48'b000000000000000000000000000001000000000000000000: n2817 = n2816;
      48'b000000000000000000000000000000100000000000000000: n2817 = n2816;
      48'b000000000000000000000000000000010000000000000000: n2817 = n2816;
      48'b000000000000000000000000000000001000000000000000: n2817 = n2816;
      48'b000000000000000000000000000000000100000000000000: n2817 = n2816;
      48'b000000000000000000000000000000000010000000000000: n2817 = n2816;
      48'b000000000000000000000000000000000001000000000000: n2817 = n2816;
      48'b000000000000000000000000000000000000100000000000: n2817 = n2816;
      48'b000000000000000000000000000000000000010000000000: n2817 = n2816;
      48'b000000000000000000000000000000000000001000000000: n2817 = n2816;
      48'b000000000000000000000000000000000000000100000000: n2817 = n2816;
      48'b000000000000000000000000000000000000000010000000: n2817 = n2816;
      48'b000000000000000000000000000000000000000001000000: n2817 = n2816;
      48'b000000000000000000000000000000000000000000100000: n2817 = n2816;
      48'b000000000000000000000000000000000000000000010000: n2817 = n2816;
      48'b000000000000000000000000000000000000000000001000: n2817 = n2816;
      48'b000000000000000000000000000000000000000000000100: n2817 = n2816;
      48'b000000000000000000000000000000000000000000000010: n2817 = n2816;
      48'b000000000000000000000000000000000000000000000001: n2817 = n2816;
      default: n2817 = n2816;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2818 = gpr[167:160]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2819 = n2818;
      48'b010000000000000000000000000000000000000000000000: n2819 = n2818;
      48'b001000000000000000000000000000000000000000000000: n2819 = n2818;
      48'b000100000000000000000000000000000000000000000000: n2819 = n2818;
      48'b000010000000000000000000000000000000000000000000: n2819 = n2818;
      48'b000001000000000000000000000000000000000000000000: n2819 = n2818;
      48'b000000100000000000000000000000000000000000000000: n2819 = n2818;
      48'b000000010000000000000000000000000000000000000000: n2819 = n2818;
      48'b000000001000000000000000000000000000000000000000: n2819 = n2818;
      48'b000000000100000000000000000000000000000000000000: n2819 = n2818;
      48'b000000000010000000000000000000000000000000000000: n2819 = n2818;
      48'b000000000001000000000000000000000000000000000000: n2819 = n2818;
      48'b000000000000100000000000000000000000000000000000: n2819 = n2818;
      48'b000000000000010000000000000000000000000000000000: n2819 = n2818;
      48'b000000000000001000000000000000000000000000000000: n2819 = n2818;
      48'b000000000000000100000000000000000000000000000000: n2819 = n2818;
      48'b000000000000000010000000000000000000000000000000: n2819 = n2818;
      48'b000000000000000001000000000000000000000000000000: n2819 = n2818;
      48'b000000000000000000100000000000000000000000000000: n2819 = di;
      48'b000000000000000000010000000000000000000000000000: n2819 = n2818;
      48'b000000000000000000001000000000000000000000000000: n2819 = n2818;
      48'b000000000000000000000100000000000000000000000000: n2819 = n2818;
      48'b000000000000000000000010000000000000000000000000: n2819 = n2818;
      48'b000000000000000000000001000000000000000000000000: n2819 = n2818;
      48'b000000000000000000000000100000000000000000000000: n2819 = n2818;
      48'b000000000000000000000000010000000000000000000000: n2819 = n2818;
      48'b000000000000000000000000001000000000000000000000: n2819 = n2818;
      48'b000000000000000000000000000100000000000000000000: n2819 = n2818;
      48'b000000000000000000000000000010000000000000000000: n2819 = n2818;
      48'b000000000000000000000000000001000000000000000000: n2819 = n2818;
      48'b000000000000000000000000000000100000000000000000: n2819 = n2818;
      48'b000000000000000000000000000000010000000000000000: n2819 = n2818;
      48'b000000000000000000000000000000001000000000000000: n2819 = n2818;
      48'b000000000000000000000000000000000100000000000000: n2819 = n2818;
      48'b000000000000000000000000000000000010000000000000: n2819 = n2818;
      48'b000000000000000000000000000000000001000000000000: n2819 = n2818;
      48'b000000000000000000000000000000000000100000000000: n2819 = n2818;
      48'b000000000000000000000000000000000000010000000000: n2819 = n2818;
      48'b000000000000000000000000000000000000001000000000: n2819 = n2818;
      48'b000000000000000000000000000000000000000100000000: n2819 = n2818;
      48'b000000000000000000000000000000000000000010000000: n2819 = n2818;
      48'b000000000000000000000000000000000000000001000000: n2819 = n2818;
      48'b000000000000000000000000000000000000000000100000: n2819 = n2818;
      48'b000000000000000000000000000000000000000000010000: n2819 = n2818;
      48'b000000000000000000000000000000000000000000001000: n2819 = n2818;
      48'b000000000000000000000000000000000000000000000100: n2819 = n2818;
      48'b000000000000000000000000000000000000000000000010: n2819 = n2818;
      48'b000000000000000000000000000000000000000000000001: n2819 = n2818;
      default: n2819 = n2818;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2820 = gpr[175:168]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2821 = n2820;
      48'b010000000000000000000000000000000000000000000000: n2821 = n2820;
      48'b001000000000000000000000000000000000000000000000: n2821 = n2820;
      48'b000100000000000000000000000000000000000000000000: n2821 = n2820;
      48'b000010000000000000000000000000000000000000000000: n2821 = n2820;
      48'b000001000000000000000000000000000000000000000000: n2821 = n2820;
      48'b000000100000000000000000000000000000000000000000: n2821 = n2820;
      48'b000000010000000000000000000000000000000000000000: n2821 = n2820;
      48'b000000001000000000000000000000000000000000000000: n2821 = n2820;
      48'b000000000100000000000000000000000000000000000000: n2821 = n2820;
      48'b000000000010000000000000000000000000000000000000: n2821 = n2820;
      48'b000000000001000000000000000000000000000000000000: n2821 = n2820;
      48'b000000000000100000000000000000000000000000000000: n2821 = n2820;
      48'b000000000000010000000000000000000000000000000000: n2821 = n2820;
      48'b000000000000001000000000000000000000000000000000: n2821 = n2820;
      48'b000000000000000100000000000000000000000000000000: n2821 = n2820;
      48'b000000000000000010000000000000000000000000000000: n2821 = n2820;
      48'b000000000000000001000000000000000000000000000000: n2821 = n2820;
      48'b000000000000000000100000000000000000000000000000: n2821 = n2820;
      48'b000000000000000000010000000000000000000000000000: n2821 = n2820;
      48'b000000000000000000001000000000000000000000000000: n2821 = n2820;
      48'b000000000000000000000100000000000000000000000000: n2821 = n2820;
      48'b000000000000000000000010000000000000000000000000: n2821 = n2820;
      48'b000000000000000000000001000000000000000000000000: n2821 = di;
      48'b000000000000000000000000100000000000000000000000: n2821 = n2820;
      48'b000000000000000000000000010000000000000000000000: n2821 = n2820;
      48'b000000000000000000000000001000000000000000000000: n2821 = n2820;
      48'b000000000000000000000000000100000000000000000000: n2821 = n2820;
      48'b000000000000000000000000000010000000000000000000: n2821 = n2820;
      48'b000000000000000000000000000001000000000000000000: n2821 = n2820;
      48'b000000000000000000000000000000100000000000000000: n2821 = n2820;
      48'b000000000000000000000000000000010000000000000000: n2821 = n2820;
      48'b000000000000000000000000000000001000000000000000: n2821 = n2820;
      48'b000000000000000000000000000000000100000000000000: n2821 = n2820;
      48'b000000000000000000000000000000000010000000000000: n2821 = n2820;
      48'b000000000000000000000000000000000001000000000000: n2821 = n2820;
      48'b000000000000000000000000000000000000100000000000: n2821 = n2820;
      48'b000000000000000000000000000000000000010000000000: n2821 = n2820;
      48'b000000000000000000000000000000000000001000000000: n2821 = n2820;
      48'b000000000000000000000000000000000000000100000000: n2821 = n2820;
      48'b000000000000000000000000000000000000000010000000: n2821 = n2820;
      48'b000000000000000000000000000000000000000001000000: n2821 = n2820;
      48'b000000000000000000000000000000000000000000100000: n2821 = n2820;
      48'b000000000000000000000000000000000000000000010000: n2821 = n2820;
      48'b000000000000000000000000000000000000000000001000: n2821 = n2820;
      48'b000000000000000000000000000000000000000000000100: n2821 = n2820;
      48'b000000000000000000000000000000000000000000000010: n2821 = n2820;
      48'b000000000000000000000000000000000000000000000001: n2821 = n2820;
      default: n2821 = n2820;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2822 = gpr[183:176]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2823 = n2822;
      48'b010000000000000000000000000000000000000000000000: n2823 = n2822;
      48'b001000000000000000000000000000000000000000000000: n2823 = n2822;
      48'b000100000000000000000000000000000000000000000000: n2823 = n2822;
      48'b000010000000000000000000000000000000000000000000: n2823 = n2822;
      48'b000001000000000000000000000000000000000000000000: n2823 = n2822;
      48'b000000100000000000000000000000000000000000000000: n2823 = n2822;
      48'b000000010000000000000000000000000000000000000000: n2823 = n2822;
      48'b000000001000000000000000000000000000000000000000: n2823 = n2822;
      48'b000000000100000000000000000000000000000000000000: n2823 = n2822;
      48'b000000000010000000000000000000000000000000000000: n2823 = n2822;
      48'b000000000001000000000000000000000000000000000000: n2823 = n2822;
      48'b000000000000100000000000000000000000000000000000: n2823 = n2822;
      48'b000000000000010000000000000000000000000000000000: n2823 = n2822;
      48'b000000000000001000000000000000000000000000000000: n2823 = n2822;
      48'b000000000000000100000000000000000000000000000000: n2823 = n2822;
      48'b000000000000000010000000000000000000000000000000: n2823 = n2822;
      48'b000000000000000001000000000000000000000000000000: n2823 = n2822;
      48'b000000000000000000100000000000000000000000000000: n2823 = n2822;
      48'b000000000000000000010000000000000000000000000000: n2823 = n2822;
      48'b000000000000000000001000000000000000000000000000: n2823 = n2822;
      48'b000000000000000000000100000000000000000000000000: n2823 = n2822;
      48'b000000000000000000000010000000000000000000000000: n2823 = di;
      48'b000000000000000000000001000000000000000000000000: n2823 = n2822;
      48'b000000000000000000000000100000000000000000000000: n2823 = n2822;
      48'b000000000000000000000000010000000000000000000000: n2823 = n2822;
      48'b000000000000000000000000001000000000000000000000: n2823 = n2822;
      48'b000000000000000000000000000100000000000000000000: n2823 = n2822;
      48'b000000000000000000000000000010000000000000000000: n2823 = n2822;
      48'b000000000000000000000000000001000000000000000000: n2823 = n2822;
      48'b000000000000000000000000000000100000000000000000: n2823 = n2822;
      48'b000000000000000000000000000000010000000000000000: n2823 = n2822;
      48'b000000000000000000000000000000001000000000000000: n2823 = n2822;
      48'b000000000000000000000000000000000100000000000000: n2823 = n2822;
      48'b000000000000000000000000000000000010000000000000: n2823 = n2822;
      48'b000000000000000000000000000000000001000000000000: n2823 = n2822;
      48'b000000000000000000000000000000000000100000000000: n2823 = n2822;
      48'b000000000000000000000000000000000000010000000000: n2823 = n2822;
      48'b000000000000000000000000000000000000001000000000: n2823 = n2822;
      48'b000000000000000000000000000000000000000100000000: n2823 = n2822;
      48'b000000000000000000000000000000000000000010000000: n2823 = n2822;
      48'b000000000000000000000000000000000000000001000000: n2823 = n2822;
      48'b000000000000000000000000000000000000000000100000: n2823 = n2822;
      48'b000000000000000000000000000000000000000000010000: n2823 = n2822;
      48'b000000000000000000000000000000000000000000001000: n2823 = n2822;
      48'b000000000000000000000000000000000000000000000100: n2823 = n2822;
      48'b000000000000000000000000000000000000000000000010: n2823 = n2822;
      48'b000000000000000000000000000000000000000000000001: n2823 = n2822;
      default: n2823 = n2822;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2824 = gpr[191:184]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2825 = n2824;
      48'b010000000000000000000000000000000000000000000000: n2825 = n2824;
      48'b001000000000000000000000000000000000000000000000: n2825 = n2824;
      48'b000100000000000000000000000000000000000000000000: n2825 = n2824;
      48'b000010000000000000000000000000000000000000000000: n2825 = n2824;
      48'b000001000000000000000000000000000000000000000000: n2825 = n2824;
      48'b000000100000000000000000000000000000000000000000: n2825 = n2824;
      48'b000000010000000000000000000000000000000000000000: n2825 = n2824;
      48'b000000001000000000000000000000000000000000000000: n2825 = n2824;
      48'b000000000100000000000000000000000000000000000000: n2825 = n2824;
      48'b000000000010000000000000000000000000000000000000: n2825 = n2824;
      48'b000000000001000000000000000000000000000000000000: n2825 = n2824;
      48'b000000000000100000000000000000000000000000000000: n2825 = n2824;
      48'b000000000000010000000000000000000000000000000000: n2825 = n2824;
      48'b000000000000001000000000000000000000000000000000: n2825 = n2824;
      48'b000000000000000100000000000000000000000000000000: n2825 = n2824;
      48'b000000000000000010000000000000000000000000000000: n2825 = n2824;
      48'b000000000000000001000000000000000000000000000000: n2825 = n2824;
      48'b000000000000000000100000000000000000000000000000: n2825 = n2824;
      48'b000000000000000000010000000000000000000000000000: n2825 = n2824;
      48'b000000000000000000001000000000000000000000000000: n2825 = n2824;
      48'b000000000000000000000100000000000000000000000000: n2825 = di;
      48'b000000000000000000000010000000000000000000000000: n2825 = n2824;
      48'b000000000000000000000001000000000000000000000000: n2825 = n2824;
      48'b000000000000000000000000100000000000000000000000: n2825 = n2824;
      48'b000000000000000000000000010000000000000000000000: n2825 = n2824;
      48'b000000000000000000000000001000000000000000000000: n2825 = n2824;
      48'b000000000000000000000000000100000000000000000000: n2825 = n2824;
      48'b000000000000000000000000000010000000000000000000: n2825 = n2824;
      48'b000000000000000000000000000001000000000000000000: n2825 = n2824;
      48'b000000000000000000000000000000100000000000000000: n2825 = n2824;
      48'b000000000000000000000000000000010000000000000000: n2825 = n2824;
      48'b000000000000000000000000000000001000000000000000: n2825 = n2824;
      48'b000000000000000000000000000000000100000000000000: n2825 = n2824;
      48'b000000000000000000000000000000000010000000000000: n2825 = n2824;
      48'b000000000000000000000000000000000001000000000000: n2825 = n2824;
      48'b000000000000000000000000000000000000100000000000: n2825 = n2824;
      48'b000000000000000000000000000000000000010000000000: n2825 = n2824;
      48'b000000000000000000000000000000000000001000000000: n2825 = n2824;
      48'b000000000000000000000000000000000000000100000000: n2825 = n2824;
      48'b000000000000000000000000000000000000000010000000: n2825 = n2824;
      48'b000000000000000000000000000000000000000001000000: n2825 = n2824;
      48'b000000000000000000000000000000000000000000100000: n2825 = n2824;
      48'b000000000000000000000000000000000000000000010000: n2825 = n2824;
      48'b000000000000000000000000000000000000000000001000: n2825 = n2824;
      48'b000000000000000000000000000000000000000000000100: n2825 = n2824;
      48'b000000000000000000000000000000000000000000000010: n2825 = n2824;
      48'b000000000000000000000000000000000000000000000001: n2825 = n2824;
      default: n2825 = n2824;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2826 = gpr[199:192]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2827 = n2826;
      48'b010000000000000000000000000000000000000000000000: n2827 = n2826;
      48'b001000000000000000000000000000000000000000000000: n2827 = n2826;
      48'b000100000000000000000000000000000000000000000000: n2827 = n2826;
      48'b000010000000000000000000000000000000000000000000: n2827 = n2826;
      48'b000001000000000000000000000000000000000000000000: n2827 = n2826;
      48'b000000100000000000000000000000000000000000000000: n2827 = n2826;
      48'b000000010000000000000000000000000000000000000000: n2827 = n2826;
      48'b000000001000000000000000000000000000000000000000: n2827 = n2826;
      48'b000000000100000000000000000000000000000000000000: n2827 = n2826;
      48'b000000000010000000000000000000000000000000000000: n2827 = n2826;
      48'b000000000001000000000000000000000000000000000000: n2827 = n2826;
      48'b000000000000100000000000000000000000000000000000: n2827 = n2826;
      48'b000000000000010000000000000000000000000000000000: n2827 = n2826;
      48'b000000000000001000000000000000000000000000000000: n2827 = n2826;
      48'b000000000000000100000000000000000000000000000000: n2827 = n2826;
      48'b000000000000000010000000000000000000000000000000: n2827 = n2826;
      48'b000000000000000001000000000000000000000000000000: n2827 = n2826;
      48'b000000000000000000100000000000000000000000000000: n2827 = n2826;
      48'b000000000000000000010000000000000000000000000000: n2827 = n2826;
      48'b000000000000000000001000000000000000000000000000: n2827 = n2826;
      48'b000000000000000000000100000000000000000000000000: n2827 = n2826;
      48'b000000000000000000000010000000000000000000000000: n2827 = n2826;
      48'b000000000000000000000001000000000000000000000000: n2827 = n2826;
      48'b000000000000000000000000100000000000000000000000: n2827 = n2826;
      48'b000000000000000000000000010000000000000000000000: n2827 = n2826;
      48'b000000000000000000000000001000000000000000000000: n2827 = di;
      48'b000000000000000000000000000100000000000000000000: n2827 = n2826;
      48'b000000000000000000000000000010000000000000000000: n2827 = n2826;
      48'b000000000000000000000000000001000000000000000000: n2827 = n2826;
      48'b000000000000000000000000000000100000000000000000: n2827 = n2826;
      48'b000000000000000000000000000000010000000000000000: n2827 = n2826;
      48'b000000000000000000000000000000001000000000000000: n2827 = n2826;
      48'b000000000000000000000000000000000100000000000000: n2827 = n2826;
      48'b000000000000000000000000000000000010000000000000: n2827 = n2826;
      48'b000000000000000000000000000000000001000000000000: n2827 = n2826;
      48'b000000000000000000000000000000000000100000000000: n2827 = n2826;
      48'b000000000000000000000000000000000000010000000000: n2827 = n2826;
      48'b000000000000000000000000000000000000001000000000: n2827 = n2826;
      48'b000000000000000000000000000000000000000100000000: n2827 = n2826;
      48'b000000000000000000000000000000000000000010000000: n2827 = n2826;
      48'b000000000000000000000000000000000000000001000000: n2827 = n2826;
      48'b000000000000000000000000000000000000000000100000: n2827 = n2826;
      48'b000000000000000000000000000000000000000000010000: n2827 = n2826;
      48'b000000000000000000000000000000000000000000001000: n2827 = n2826;
      48'b000000000000000000000000000000000000000000000100: n2827 = n2826;
      48'b000000000000000000000000000000000000000000000010: n2827 = n2826;
      48'b000000000000000000000000000000000000000000000001: n2827 = n2826;
      default: n2827 = n2826;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2828 = gpr[207:200]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2829 = n2828;
      48'b010000000000000000000000000000000000000000000000: n2829 = n2828;
      48'b001000000000000000000000000000000000000000000000: n2829 = n2828;
      48'b000100000000000000000000000000000000000000000000: n2829 = n2828;
      48'b000010000000000000000000000000000000000000000000: n2829 = n2828;
      48'b000001000000000000000000000000000000000000000000: n2829 = n2828;
      48'b000000100000000000000000000000000000000000000000: n2829 = n2828;
      48'b000000010000000000000000000000000000000000000000: n2829 = n2828;
      48'b000000001000000000000000000000000000000000000000: n2829 = n2828;
      48'b000000000100000000000000000000000000000000000000: n2829 = n2828;
      48'b000000000010000000000000000000000000000000000000: n2829 = n2828;
      48'b000000000001000000000000000000000000000000000000: n2829 = n2828;
      48'b000000000000100000000000000000000000000000000000: n2829 = n2828;
      48'b000000000000010000000000000000000000000000000000: n2829 = n2828;
      48'b000000000000001000000000000000000000000000000000: n2829 = n2828;
      48'b000000000000000100000000000000000000000000000000: n2829 = n2828;
      48'b000000000000000010000000000000000000000000000000: n2829 = n2828;
      48'b000000000000000001000000000000000000000000000000: n2829 = n2828;
      48'b000000000000000000100000000000000000000000000000: n2829 = n2828;
      48'b000000000000000000010000000000000000000000000000: n2829 = n2828;
      48'b000000000000000000001000000000000000000000000000: n2829 = n2828;
      48'b000000000000000000000100000000000000000000000000: n2829 = n2828;
      48'b000000000000000000000010000000000000000000000000: n2829 = n2828;
      48'b000000000000000000000001000000000000000000000000: n2829 = n2828;
      48'b000000000000000000000000100000000000000000000000: n2829 = n2828;
      48'b000000000000000000000000010000000000000000000000: n2829 = di;
      48'b000000000000000000000000001000000000000000000000: n2829 = n2828;
      48'b000000000000000000000000000100000000000000000000: n2829 = n2828;
      48'b000000000000000000000000000010000000000000000000: n2829 = n2828;
      48'b000000000000000000000000000001000000000000000000: n2829 = n2828;
      48'b000000000000000000000000000000100000000000000000: n2829 = n2828;
      48'b000000000000000000000000000000010000000000000000: n2829 = n2828;
      48'b000000000000000000000000000000001000000000000000: n2829 = n2828;
      48'b000000000000000000000000000000000100000000000000: n2829 = n2828;
      48'b000000000000000000000000000000000010000000000000: n2829 = n2828;
      48'b000000000000000000000000000000000001000000000000: n2829 = n2828;
      48'b000000000000000000000000000000000000100000000000: n2829 = n2828;
      48'b000000000000000000000000000000000000010000000000: n2829 = n2828;
      48'b000000000000000000000000000000000000001000000000: n2829 = n2828;
      48'b000000000000000000000000000000000000000100000000: n2829 = n2828;
      48'b000000000000000000000000000000000000000010000000: n2829 = n2828;
      48'b000000000000000000000000000000000000000001000000: n2829 = n2828;
      48'b000000000000000000000000000000000000000000100000: n2829 = n2828;
      48'b000000000000000000000000000000000000000000010000: n2829 = n2828;
      48'b000000000000000000000000000000000000000000001000: n2829 = n2828;
      48'b000000000000000000000000000000000000000000000100: n2829 = n2828;
      48'b000000000000000000000000000000000000000000000010: n2829 = n2828;
      48'b000000000000000000000000000000000000000000000001: n2829 = n2828;
      default: n2829 = n2828;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2830 = gpr[215:208]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2831 = n2830;
      48'b010000000000000000000000000000000000000000000000: n2831 = n2830;
      48'b001000000000000000000000000000000000000000000000: n2831 = n2830;
      48'b000100000000000000000000000000000000000000000000: n2831 = n2830;
      48'b000010000000000000000000000000000000000000000000: n2831 = n2830;
      48'b000001000000000000000000000000000000000000000000: n2831 = n2830;
      48'b000000100000000000000000000000000000000000000000: n2831 = n2830;
      48'b000000010000000000000000000000000000000000000000: n2831 = n2830;
      48'b000000001000000000000000000000000000000000000000: n2831 = n2830;
      48'b000000000100000000000000000000000000000000000000: n2831 = n2830;
      48'b000000000010000000000000000000000000000000000000: n2831 = n2830;
      48'b000000000001000000000000000000000000000000000000: n2831 = n2830;
      48'b000000000000100000000000000000000000000000000000: n2831 = n2830;
      48'b000000000000010000000000000000000000000000000000: n2831 = n2830;
      48'b000000000000001000000000000000000000000000000000: n2831 = n2830;
      48'b000000000000000100000000000000000000000000000000: n2831 = n2830;
      48'b000000000000000010000000000000000000000000000000: n2831 = n2830;
      48'b000000000000000001000000000000000000000000000000: n2831 = n2830;
      48'b000000000000000000100000000000000000000000000000: n2831 = n2830;
      48'b000000000000000000010000000000000000000000000000: n2831 = n2830;
      48'b000000000000000000001000000000000000000000000000: n2831 = n2830;
      48'b000000000000000000000100000000000000000000000000: n2831 = n2830;
      48'b000000000000000000000010000000000000000000000000: n2831 = n2830;
      48'b000000000000000000000001000000000000000000000000: n2831 = n2830;
      48'b000000000000000000000000100000000000000000000000: n2831 = di;
      48'b000000000000000000000000010000000000000000000000: n2831 = n2830;
      48'b000000000000000000000000001000000000000000000000: n2831 = n2830;
      48'b000000000000000000000000000100000000000000000000: n2831 = n2830;
      48'b000000000000000000000000000010000000000000000000: n2831 = n2830;
      48'b000000000000000000000000000001000000000000000000: n2831 = n2830;
      48'b000000000000000000000000000000100000000000000000: n2831 = n2830;
      48'b000000000000000000000000000000010000000000000000: n2831 = n2830;
      48'b000000000000000000000000000000001000000000000000: n2831 = n2830;
      48'b000000000000000000000000000000000100000000000000: n2831 = n2830;
      48'b000000000000000000000000000000000010000000000000: n2831 = n2830;
      48'b000000000000000000000000000000000001000000000000: n2831 = n2830;
      48'b000000000000000000000000000000000000100000000000: n2831 = n2830;
      48'b000000000000000000000000000000000000010000000000: n2831 = n2830;
      48'b000000000000000000000000000000000000001000000000: n2831 = n2830;
      48'b000000000000000000000000000000000000000100000000: n2831 = n2830;
      48'b000000000000000000000000000000000000000010000000: n2831 = n2830;
      48'b000000000000000000000000000000000000000001000000: n2831 = n2830;
      48'b000000000000000000000000000000000000000000100000: n2831 = n2830;
      48'b000000000000000000000000000000000000000000010000: n2831 = n2830;
      48'b000000000000000000000000000000000000000000001000: n2831 = n2830;
      48'b000000000000000000000000000000000000000000000100: n2831 = n2830;
      48'b000000000000000000000000000000000000000000000010: n2831 = n2830;
      48'b000000000000000000000000000000000000000000000001: n2831 = n2830;
      default: n2831 = n2830;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2832 = gpr[223:216]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2833 = n2832;
      48'b010000000000000000000000000000000000000000000000: n2833 = n2832;
      48'b001000000000000000000000000000000000000000000000: n2833 = n2832;
      48'b000100000000000000000000000000000000000000000000: n2833 = n2832;
      48'b000010000000000000000000000000000000000000000000: n2833 = n2832;
      48'b000001000000000000000000000000000000000000000000: n2833 = n2832;
      48'b000000100000000000000000000000000000000000000000: n2833 = n2832;
      48'b000000010000000000000000000000000000000000000000: n2833 = n2832;
      48'b000000001000000000000000000000000000000000000000: n2833 = n2832;
      48'b000000000100000000000000000000000000000000000000: n2833 = n2832;
      48'b000000000010000000000000000000000000000000000000: n2833 = n2832;
      48'b000000000001000000000000000000000000000000000000: n2833 = n2832;
      48'b000000000000100000000000000000000000000000000000: n2833 = n2832;
      48'b000000000000010000000000000000000000000000000000: n2833 = n2832;
      48'b000000000000001000000000000000000000000000000000: n2833 = n2832;
      48'b000000000000000100000000000000000000000000000000: n2833 = n2832;
      48'b000000000000000010000000000000000000000000000000: n2833 = n2832;
      48'b000000000000000001000000000000000000000000000000: n2833 = n2832;
      48'b000000000000000000100000000000000000000000000000: n2833 = n2832;
      48'b000000000000000000010000000000000000000000000000: n2833 = n2832;
      48'b000000000000000000001000000000000000000000000000: n2833 = n2832;
      48'b000000000000000000000100000000000000000000000000: n2833 = n2832;
      48'b000000000000000000000010000000000000000000000000: n2833 = n2832;
      48'b000000000000000000000001000000000000000000000000: n2833 = n2832;
      48'b000000000000000000000000100000000000000000000000: n2833 = n2832;
      48'b000000000000000000000000010000000000000000000000: n2833 = n2832;
      48'b000000000000000000000000001000000000000000000000: n2833 = n2832;
      48'b000000000000000000000000000100000000000000000000: n2833 = n2832;
      48'b000000000000000000000000000010000000000000000000: n2833 = n2832;
      48'b000000000000000000000000000001000000000000000000: n2833 = di;
      48'b000000000000000000000000000000100000000000000000: n2833 = n2832;
      48'b000000000000000000000000000000010000000000000000: n2833 = n2832;
      48'b000000000000000000000000000000001000000000000000: n2833 = n2832;
      48'b000000000000000000000000000000000100000000000000: n2833 = n2832;
      48'b000000000000000000000000000000000010000000000000: n2833 = n2832;
      48'b000000000000000000000000000000000001000000000000: n2833 = n2832;
      48'b000000000000000000000000000000000000100000000000: n2833 = n2832;
      48'b000000000000000000000000000000000000010000000000: n2833 = n2832;
      48'b000000000000000000000000000000000000001000000000: n2833 = n2832;
      48'b000000000000000000000000000000000000000100000000: n2833 = n2832;
      48'b000000000000000000000000000000000000000010000000: n2833 = n2832;
      48'b000000000000000000000000000000000000000001000000: n2833 = n2832;
      48'b000000000000000000000000000000000000000000100000: n2833 = n2832;
      48'b000000000000000000000000000000000000000000010000: n2833 = n2832;
      48'b000000000000000000000000000000000000000000001000: n2833 = n2832;
      48'b000000000000000000000000000000000000000000000100: n2833 = n2832;
      48'b000000000000000000000000000000000000000000000010: n2833 = n2832;
      48'b000000000000000000000000000000000000000000000001: n2833 = n2832;
      default: n2833 = n2832;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2834 = gpr[231:224]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2835 = n2834;
      48'b010000000000000000000000000000000000000000000000: n2835 = n2834;
      48'b001000000000000000000000000000000000000000000000: n2835 = n2834;
      48'b000100000000000000000000000000000000000000000000: n2835 = n2834;
      48'b000010000000000000000000000000000000000000000000: n2835 = n2834;
      48'b000001000000000000000000000000000000000000000000: n2835 = n2834;
      48'b000000100000000000000000000000000000000000000000: n2835 = n2834;
      48'b000000010000000000000000000000000000000000000000: n2835 = n2834;
      48'b000000001000000000000000000000000000000000000000: n2835 = n2834;
      48'b000000000100000000000000000000000000000000000000: n2835 = n2834;
      48'b000000000010000000000000000000000000000000000000: n2835 = n2834;
      48'b000000000001000000000000000000000000000000000000: n2835 = n2834;
      48'b000000000000100000000000000000000000000000000000: n2835 = n2834;
      48'b000000000000010000000000000000000000000000000000: n2835 = n2834;
      48'b000000000000001000000000000000000000000000000000: n2835 = n2834;
      48'b000000000000000100000000000000000000000000000000: n2835 = n2834;
      48'b000000000000000010000000000000000000000000000000: n2835 = n2834;
      48'b000000000000000001000000000000000000000000000000: n2835 = n2834;
      48'b000000000000000000100000000000000000000000000000: n2835 = n2834;
      48'b000000000000000000010000000000000000000000000000: n2835 = n2834;
      48'b000000000000000000001000000000000000000000000000: n2835 = n2834;
      48'b000000000000000000000100000000000000000000000000: n2835 = n2834;
      48'b000000000000000000000010000000000000000000000000: n2835 = n2834;
      48'b000000000000000000000001000000000000000000000000: n2835 = n2834;
      48'b000000000000000000000000100000000000000000000000: n2835 = n2834;
      48'b000000000000000000000000010000000000000000000000: n2835 = n2834;
      48'b000000000000000000000000001000000000000000000000: n2835 = n2834;
      48'b000000000000000000000000000100000000000000000000: n2835 = n2834;
      48'b000000000000000000000000000010000000000000000000: n2835 = di;
      48'b000000000000000000000000000001000000000000000000: n2835 = n2834;
      48'b000000000000000000000000000000100000000000000000: n2835 = n2834;
      48'b000000000000000000000000000000010000000000000000: n2835 = n2834;
      48'b000000000000000000000000000000001000000000000000: n2835 = n2834;
      48'b000000000000000000000000000000000100000000000000: n2835 = n2834;
      48'b000000000000000000000000000000000010000000000000: n2835 = n2834;
      48'b000000000000000000000000000000000001000000000000: n2835 = n2834;
      48'b000000000000000000000000000000000000100000000000: n2835 = n2834;
      48'b000000000000000000000000000000000000010000000000: n2835 = n2834;
      48'b000000000000000000000000000000000000001000000000: n2835 = n2834;
      48'b000000000000000000000000000000000000000100000000: n2835 = n2834;
      48'b000000000000000000000000000000000000000010000000: n2835 = n2834;
      48'b000000000000000000000000000000000000000001000000: n2835 = n2834;
      48'b000000000000000000000000000000000000000000100000: n2835 = n2834;
      48'b000000000000000000000000000000000000000000010000: n2835 = n2834;
      48'b000000000000000000000000000000000000000000001000: n2835 = n2834;
      48'b000000000000000000000000000000000000000000000100: n2835 = n2834;
      48'b000000000000000000000000000000000000000000000010: n2835 = n2834;
      48'b000000000000000000000000000000000000000000000001: n2835 = n2834;
      default: n2835 = n2834;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2836 = gpr[239:232]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2837 = n2836;
      48'b010000000000000000000000000000000000000000000000: n2837 = n2836;
      48'b001000000000000000000000000000000000000000000000: n2837 = n2836;
      48'b000100000000000000000000000000000000000000000000: n2837 = n2836;
      48'b000010000000000000000000000000000000000000000000: n2837 = n2836;
      48'b000001000000000000000000000000000000000000000000: n2837 = n2836;
      48'b000000100000000000000000000000000000000000000000: n2837 = n2836;
      48'b000000010000000000000000000000000000000000000000: n2837 = n2836;
      48'b000000001000000000000000000000000000000000000000: n2837 = n2836;
      48'b000000000100000000000000000000000000000000000000: n2837 = n2836;
      48'b000000000010000000000000000000000000000000000000: n2837 = n2836;
      48'b000000000001000000000000000000000000000000000000: n2837 = n2836;
      48'b000000000000100000000000000000000000000000000000: n2837 = n2836;
      48'b000000000000010000000000000000000000000000000000: n2837 = n2836;
      48'b000000000000001000000000000000000000000000000000: n2837 = n2836;
      48'b000000000000000100000000000000000000000000000000: n2837 = n2836;
      48'b000000000000000010000000000000000000000000000000: n2837 = n2836;
      48'b000000000000000001000000000000000000000000000000: n2837 = n2836;
      48'b000000000000000000100000000000000000000000000000: n2837 = n2836;
      48'b000000000000000000010000000000000000000000000000: n2837 = n2836;
      48'b000000000000000000001000000000000000000000000000: n2837 = n2836;
      48'b000000000000000000000100000000000000000000000000: n2837 = n2836;
      48'b000000000000000000000010000000000000000000000000: n2837 = n2836;
      48'b000000000000000000000001000000000000000000000000: n2837 = n2836;
      48'b000000000000000000000000100000000000000000000000: n2837 = n2836;
      48'b000000000000000000000000010000000000000000000000: n2837 = n2836;
      48'b000000000000000000000000001000000000000000000000: n2837 = n2836;
      48'b000000000000000000000000000100000000000000000000: n2837 = di;
      48'b000000000000000000000000000010000000000000000000: n2837 = n2836;
      48'b000000000000000000000000000001000000000000000000: n2837 = n2836;
      48'b000000000000000000000000000000100000000000000000: n2837 = n2836;
      48'b000000000000000000000000000000010000000000000000: n2837 = n2836;
      48'b000000000000000000000000000000001000000000000000: n2837 = n2836;
      48'b000000000000000000000000000000000100000000000000: n2837 = n2836;
      48'b000000000000000000000000000000000010000000000000: n2837 = n2836;
      48'b000000000000000000000000000000000001000000000000: n2837 = n2836;
      48'b000000000000000000000000000000000000100000000000: n2837 = n2836;
      48'b000000000000000000000000000000000000010000000000: n2837 = n2836;
      48'b000000000000000000000000000000000000001000000000: n2837 = n2836;
      48'b000000000000000000000000000000000000000100000000: n2837 = n2836;
      48'b000000000000000000000000000000000000000010000000: n2837 = n2836;
      48'b000000000000000000000000000000000000000001000000: n2837 = n2836;
      48'b000000000000000000000000000000000000000000100000: n2837 = n2836;
      48'b000000000000000000000000000000000000000000010000: n2837 = n2836;
      48'b000000000000000000000000000000000000000000001000: n2837 = n2836;
      48'b000000000000000000000000000000000000000000000100: n2837 = n2836;
      48'b000000000000000000000000000000000000000000000010: n2837 = n2836;
      48'b000000000000000000000000000000000000000000000001: n2837 = n2836;
      default: n2837 = n2836;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2838 = gpr[247:240]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2839 = n2838;
      48'b010000000000000000000000000000000000000000000000: n2839 = n2838;
      48'b001000000000000000000000000000000000000000000000: n2839 = n2838;
      48'b000100000000000000000000000000000000000000000000: n2839 = n2838;
      48'b000010000000000000000000000000000000000000000000: n2839 = n2838;
      48'b000001000000000000000000000000000000000000000000: n2839 = n2838;
      48'b000000100000000000000000000000000000000000000000: n2839 = n2838;
      48'b000000010000000000000000000000000000000000000000: n2839 = n2838;
      48'b000000001000000000000000000000000000000000000000: n2839 = n2838;
      48'b000000000100000000000000000000000000000000000000: n2839 = n2838;
      48'b000000000010000000000000000000000000000000000000: n2839 = n2838;
      48'b000000000001000000000000000000000000000000000000: n2839 = n2838;
      48'b000000000000100000000000000000000000000000000000: n2839 = n2838;
      48'b000000000000010000000000000000000000000000000000: n2839 = n2838;
      48'b000000000000001000000000000000000000000000000000: n2839 = n2838;
      48'b000000000000000100000000000000000000000000000000: n2839 = n2838;
      48'b000000000000000010000000000000000000000000000000: n2839 = n2838;
      48'b000000000000000001000000000000000000000000000000: n2839 = n2838;
      48'b000000000000000000100000000000000000000000000000: n2839 = n2838;
      48'b000000000000000000010000000000000000000000000000: n2839 = n2838;
      48'b000000000000000000001000000000000000000000000000: n2839 = n2838;
      48'b000000000000000000000100000000000000000000000000: n2839 = n2838;
      48'b000000000000000000000010000000000000000000000000: n2839 = n2838;
      48'b000000000000000000000001000000000000000000000000: n2839 = n2838;
      48'b000000000000000000000000100000000000000000000000: n2839 = n2838;
      48'b000000000000000000000000010000000000000000000000: n2839 = n2838;
      48'b000000000000000000000000001000000000000000000000: n2839 = n2838;
      48'b000000000000000000000000000100000000000000000000: n2839 = n2838;
      48'b000000000000000000000000000010000000000000000000: n2839 = n2838;
      48'b000000000000000000000000000001000000000000000000: n2839 = n2838;
      48'b000000000000000000000000000000100000000000000000: n2839 = n2838;
      48'b000000000000000000000000000000010000000000000000: n2839 = n2838;
      48'b000000000000000000000000000000001000000000000000: n2839 = di;
      48'b000000000000000000000000000000000100000000000000: n2839 = n2838;
      48'b000000000000000000000000000000000010000000000000: n2839 = n2838;
      48'b000000000000000000000000000000000001000000000000: n2839 = n2838;
      48'b000000000000000000000000000000000000100000000000: n2839 = n2838;
      48'b000000000000000000000000000000000000010000000000: n2839 = n2838;
      48'b000000000000000000000000000000000000001000000000: n2839 = n2838;
      48'b000000000000000000000000000000000000000100000000: n2839 = n2838;
      48'b000000000000000000000000000000000000000010000000: n2839 = n2838;
      48'b000000000000000000000000000000000000000001000000: n2839 = n2838;
      48'b000000000000000000000000000000000000000000100000: n2839 = n2838;
      48'b000000000000000000000000000000000000000000010000: n2839 = n2838;
      48'b000000000000000000000000000000000000000000001000: n2839 = n2838;
      48'b000000000000000000000000000000000000000000000100: n2839 = n2838;
      48'b000000000000000000000000000000000000000000000010: n2839 = n2838;
      48'b000000000000000000000000000000000000000000000001: n2839 = n2838;
      default: n2839 = n2838;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2840 = gpr[255:248]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2841 = n2840;
      48'b010000000000000000000000000000000000000000000000: n2841 = n2840;
      48'b001000000000000000000000000000000000000000000000: n2841 = n2840;
      48'b000100000000000000000000000000000000000000000000: n2841 = n2840;
      48'b000010000000000000000000000000000000000000000000: n2841 = n2840;
      48'b000001000000000000000000000000000000000000000000: n2841 = n2840;
      48'b000000100000000000000000000000000000000000000000: n2841 = n2840;
      48'b000000010000000000000000000000000000000000000000: n2841 = n2840;
      48'b000000001000000000000000000000000000000000000000: n2841 = n2840;
      48'b000000000100000000000000000000000000000000000000: n2841 = n2840;
      48'b000000000010000000000000000000000000000000000000: n2841 = n2840;
      48'b000000000001000000000000000000000000000000000000: n2841 = n2840;
      48'b000000000000100000000000000000000000000000000000: n2841 = n2840;
      48'b000000000000010000000000000000000000000000000000: n2841 = n2840;
      48'b000000000000001000000000000000000000000000000000: n2841 = n2840;
      48'b000000000000000100000000000000000000000000000000: n2841 = n2840;
      48'b000000000000000010000000000000000000000000000000: n2841 = n2840;
      48'b000000000000000001000000000000000000000000000000: n2841 = n2840;
      48'b000000000000000000100000000000000000000000000000: n2841 = n2840;
      48'b000000000000000000010000000000000000000000000000: n2841 = n2840;
      48'b000000000000000000001000000000000000000000000000: n2841 = n2840;
      48'b000000000000000000000100000000000000000000000000: n2841 = n2840;
      48'b000000000000000000000010000000000000000000000000: n2841 = n2840;
      48'b000000000000000000000001000000000000000000000000: n2841 = n2840;
      48'b000000000000000000000000100000000000000000000000: n2841 = n2840;
      48'b000000000000000000000000010000000000000000000000: n2841 = n2840;
      48'b000000000000000000000000001000000000000000000000: n2841 = n2840;
      48'b000000000000000000000000000100000000000000000000: n2841 = n2840;
      48'b000000000000000000000000000010000000000000000000: n2841 = n2840;
      48'b000000000000000000000000000001000000000000000000: n2841 = n2840;
      48'b000000000000000000000000000000100000000000000000: n2841 = n2840;
      48'b000000000000000000000000000000010000000000000000: n2841 = di;
      48'b000000000000000000000000000000001000000000000000: n2841 = n2840;
      48'b000000000000000000000000000000000100000000000000: n2841 = n2840;
      48'b000000000000000000000000000000000010000000000000: n2841 = n2840;
      48'b000000000000000000000000000000000001000000000000: n2841 = n2840;
      48'b000000000000000000000000000000000000100000000000: n2841 = n2840;
      48'b000000000000000000000000000000000000010000000000: n2841 = n2840;
      48'b000000000000000000000000000000000000001000000000: n2841 = n2840;
      48'b000000000000000000000000000000000000000100000000: n2841 = n2840;
      48'b000000000000000000000000000000000000000010000000: n2841 = n2840;
      48'b000000000000000000000000000000000000000001000000: n2841 = n2840;
      48'b000000000000000000000000000000000000000000100000: n2841 = n2840;
      48'b000000000000000000000000000000000000000000010000: n2841 = n2840;
      48'b000000000000000000000000000000000000000000001000: n2841 = n2840;
      48'b000000000000000000000000000000000000000000000100: n2841 = n2840;
      48'b000000000000000000000000000000000000000000000010: n2841 = n2840;
      48'b000000000000000000000000000000000000000000000001: n2841 = n2840;
      default: n2841 = n2840;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2842 = gpr[263:256]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2843 = n2842;
      48'b010000000000000000000000000000000000000000000000: n2843 = n2842;
      48'b001000000000000000000000000000000000000000000000: n2843 = n2842;
      48'b000100000000000000000000000000000000000000000000: n2843 = n2842;
      48'b000010000000000000000000000000000000000000000000: n2843 = n2842;
      48'b000001000000000000000000000000000000000000000000: n2843 = n2842;
      48'b000000100000000000000000000000000000000000000000: n2843 = n2842;
      48'b000000010000000000000000000000000000000000000000: n2843 = n2842;
      48'b000000001000000000000000000000000000000000000000: n2843 = n2842;
      48'b000000000100000000000000000000000000000000000000: n2843 = n2842;
      48'b000000000010000000000000000000000000000000000000: n2843 = n2842;
      48'b000000000001000000000000000000000000000000000000: n2843 = n2842;
      48'b000000000000100000000000000000000000000000000000: n2843 = n2842;
      48'b000000000000010000000000000000000000000000000000: n2843 = n2842;
      48'b000000000000001000000000000000000000000000000000: n2843 = n2842;
      48'b000000000000000100000000000000000000000000000000: n2843 = n2842;
      48'b000000000000000010000000000000000000000000000000: n2843 = n2842;
      48'b000000000000000001000000000000000000000000000000: n2843 = n2842;
      48'b000000000000000000100000000000000000000000000000: n2843 = n2842;
      48'b000000000000000000010000000000000000000000000000: n2843 = n2842;
      48'b000000000000000000001000000000000000000000000000: n2843 = n2842;
      48'b000000000000000000000100000000000000000000000000: n2843 = n2842;
      48'b000000000000000000000010000000000000000000000000: n2843 = n2842;
      48'b000000000000000000000001000000000000000000000000: n2843 = n2842;
      48'b000000000000000000000000100000000000000000000000: n2843 = n2842;
      48'b000000000000000000000000010000000000000000000000: n2843 = n2842;
      48'b000000000000000000000000001000000000000000000000: n2843 = n2842;
      48'b000000000000000000000000000100000000000000000000: n2843 = n2842;
      48'b000000000000000000000000000010000000000000000000: n2843 = n2842;
      48'b000000000000000000000000000001000000000000000000: n2843 = n2842;
      48'b000000000000000000000000000000100000000000000000: n2843 = di;
      48'b000000000000000000000000000000010000000000000000: n2843 = n2842;
      48'b000000000000000000000000000000001000000000000000: n2843 = n2842;
      48'b000000000000000000000000000000000100000000000000: n2843 = n2842;
      48'b000000000000000000000000000000000010000000000000: n2843 = n2842;
      48'b000000000000000000000000000000000001000000000000: n2843 = n2842;
      48'b000000000000000000000000000000000000100000000000: n2843 = n2842;
      48'b000000000000000000000000000000000000010000000000: n2843 = n2842;
      48'b000000000000000000000000000000000000001000000000: n2843 = n2842;
      48'b000000000000000000000000000000000000000100000000: n2843 = n2842;
      48'b000000000000000000000000000000000000000010000000: n2843 = n2842;
      48'b000000000000000000000000000000000000000001000000: n2843 = n2842;
      48'b000000000000000000000000000000000000000000100000: n2843 = n2842;
      48'b000000000000000000000000000000000000000000010000: n2843 = n2842;
      48'b000000000000000000000000000000000000000000001000: n2843 = n2842;
      48'b000000000000000000000000000000000000000000000100: n2843 = n2842;
      48'b000000000000000000000000000000000000000000000010: n2843 = n2842;
      48'b000000000000000000000000000000000000000000000001: n2843 = n2842;
      default: n2843 = n2842;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2844 = gpr[271:264]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2845 = n2844;
      48'b010000000000000000000000000000000000000000000000: n2845 = n2844;
      48'b001000000000000000000000000000000000000000000000: n2845 = n2844;
      48'b000100000000000000000000000000000000000000000000: n2845 = n2844;
      48'b000010000000000000000000000000000000000000000000: n2845 = n2844;
      48'b000001000000000000000000000000000000000000000000: n2845 = n2844;
      48'b000000100000000000000000000000000000000000000000: n2845 = n2844;
      48'b000000010000000000000000000000000000000000000000: n2845 = n2844;
      48'b000000001000000000000000000000000000000000000000: n2845 = n2844;
      48'b000000000100000000000000000000000000000000000000: n2845 = n2844;
      48'b000000000010000000000000000000000000000000000000: n2845 = n2844;
      48'b000000000001000000000000000000000000000000000000: n2845 = n2844;
      48'b000000000000100000000000000000000000000000000000: n2845 = n2844;
      48'b000000000000010000000000000000000000000000000000: n2845 = n2844;
      48'b000000000000001000000000000000000000000000000000: n2845 = n2844;
      48'b000000000000000100000000000000000000000000000000: n2845 = n2844;
      48'b000000000000000010000000000000000000000000000000: n2845 = n2844;
      48'b000000000000000001000000000000000000000000000000: n2845 = n2844;
      48'b000000000000000000100000000000000000000000000000: n2845 = n2844;
      48'b000000000000000000010000000000000000000000000000: n2845 = n2844;
      48'b000000000000000000001000000000000000000000000000: n2845 = n2844;
      48'b000000000000000000000100000000000000000000000000: n2845 = n2844;
      48'b000000000000000000000010000000000000000000000000: n2845 = n2844;
      48'b000000000000000000000001000000000000000000000000: n2845 = n2844;
      48'b000000000000000000000000100000000000000000000000: n2845 = n2844;
      48'b000000000000000000000000010000000000000000000000: n2845 = n2844;
      48'b000000000000000000000000001000000000000000000000: n2845 = n2844;
      48'b000000000000000000000000000100000000000000000000: n2845 = n2844;
      48'b000000000000000000000000000010000000000000000000: n2845 = n2844;
      48'b000000000000000000000000000001000000000000000000: n2845 = n2844;
      48'b000000000000000000000000000000100000000000000000: n2845 = n2844;
      48'b000000000000000000000000000000010000000000000000: n2845 = n2844;
      48'b000000000000000000000000000000001000000000000000: n2845 = n2844;
      48'b000000000000000000000000000000000100000000000000: n2845 = n2844;
      48'b000000000000000000000000000000000010000000000000: n2845 = n2844;
      48'b000000000000000000000000000000000001000000000000: n2845 = di;
      48'b000000000000000000000000000000000000100000000000: n2845 = n2844;
      48'b000000000000000000000000000000000000010000000000: n2845 = n2844;
      48'b000000000000000000000000000000000000001000000000: n2845 = n2844;
      48'b000000000000000000000000000000000000000100000000: n2845 = n2844;
      48'b000000000000000000000000000000000000000010000000: n2845 = n2844;
      48'b000000000000000000000000000000000000000001000000: n2845 = n2844;
      48'b000000000000000000000000000000000000000000100000: n2845 = n2844;
      48'b000000000000000000000000000000000000000000010000: n2845 = n2844;
      48'b000000000000000000000000000000000000000000001000: n2845 = n2844;
      48'b000000000000000000000000000000000000000000000100: n2845 = n2844;
      48'b000000000000000000000000000000000000000000000010: n2845 = n2844;
      48'b000000000000000000000000000000000000000000000001: n2845 = n2844;
      default: n2845 = n2844;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2846 = gpr[279:272]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2847 = n2846;
      48'b010000000000000000000000000000000000000000000000: n2847 = n2846;
      48'b001000000000000000000000000000000000000000000000: n2847 = n2846;
      48'b000100000000000000000000000000000000000000000000: n2847 = n2846;
      48'b000010000000000000000000000000000000000000000000: n2847 = n2846;
      48'b000001000000000000000000000000000000000000000000: n2847 = n2846;
      48'b000000100000000000000000000000000000000000000000: n2847 = n2846;
      48'b000000010000000000000000000000000000000000000000: n2847 = n2846;
      48'b000000001000000000000000000000000000000000000000: n2847 = n2846;
      48'b000000000100000000000000000000000000000000000000: n2847 = n2846;
      48'b000000000010000000000000000000000000000000000000: n2847 = n2846;
      48'b000000000001000000000000000000000000000000000000: n2847 = n2846;
      48'b000000000000100000000000000000000000000000000000: n2847 = n2846;
      48'b000000000000010000000000000000000000000000000000: n2847 = n2846;
      48'b000000000000001000000000000000000000000000000000: n2847 = n2846;
      48'b000000000000000100000000000000000000000000000000: n2847 = n2846;
      48'b000000000000000010000000000000000000000000000000: n2847 = n2846;
      48'b000000000000000001000000000000000000000000000000: n2847 = n2846;
      48'b000000000000000000100000000000000000000000000000: n2847 = n2846;
      48'b000000000000000000010000000000000000000000000000: n2847 = n2846;
      48'b000000000000000000001000000000000000000000000000: n2847 = n2846;
      48'b000000000000000000000100000000000000000000000000: n2847 = n2846;
      48'b000000000000000000000010000000000000000000000000: n2847 = n2846;
      48'b000000000000000000000001000000000000000000000000: n2847 = n2846;
      48'b000000000000000000000000100000000000000000000000: n2847 = n2846;
      48'b000000000000000000000000010000000000000000000000: n2847 = n2846;
      48'b000000000000000000000000001000000000000000000000: n2847 = n2846;
      48'b000000000000000000000000000100000000000000000000: n2847 = n2846;
      48'b000000000000000000000000000010000000000000000000: n2847 = n2846;
      48'b000000000000000000000000000001000000000000000000: n2847 = n2846;
      48'b000000000000000000000000000000100000000000000000: n2847 = n2846;
      48'b000000000000000000000000000000010000000000000000: n2847 = n2846;
      48'b000000000000000000000000000000001000000000000000: n2847 = n2846;
      48'b000000000000000000000000000000000100000000000000: n2847 = n2846;
      48'b000000000000000000000000000000000010000000000000: n2847 = di;
      48'b000000000000000000000000000000000001000000000000: n2847 = n2846;
      48'b000000000000000000000000000000000000100000000000: n2847 = n2846;
      48'b000000000000000000000000000000000000010000000000: n2847 = n2846;
      48'b000000000000000000000000000000000000001000000000: n2847 = n2846;
      48'b000000000000000000000000000000000000000100000000: n2847 = n2846;
      48'b000000000000000000000000000000000000000010000000: n2847 = n2846;
      48'b000000000000000000000000000000000000000001000000: n2847 = n2846;
      48'b000000000000000000000000000000000000000000100000: n2847 = n2846;
      48'b000000000000000000000000000000000000000000010000: n2847 = n2846;
      48'b000000000000000000000000000000000000000000001000: n2847 = n2846;
      48'b000000000000000000000000000000000000000000000100: n2847 = n2846;
      48'b000000000000000000000000000000000000000000000010: n2847 = n2846;
      48'b000000000000000000000000000000000000000000000001: n2847 = n2846;
      default: n2847 = n2846;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2848 = gpr[287:280]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2849 = n2848;
      48'b010000000000000000000000000000000000000000000000: n2849 = n2848;
      48'b001000000000000000000000000000000000000000000000: n2849 = n2848;
      48'b000100000000000000000000000000000000000000000000: n2849 = n2848;
      48'b000010000000000000000000000000000000000000000000: n2849 = n2848;
      48'b000001000000000000000000000000000000000000000000: n2849 = n2848;
      48'b000000100000000000000000000000000000000000000000: n2849 = n2848;
      48'b000000010000000000000000000000000000000000000000: n2849 = n2848;
      48'b000000001000000000000000000000000000000000000000: n2849 = n2848;
      48'b000000000100000000000000000000000000000000000000: n2849 = n2848;
      48'b000000000010000000000000000000000000000000000000: n2849 = n2848;
      48'b000000000001000000000000000000000000000000000000: n2849 = n2848;
      48'b000000000000100000000000000000000000000000000000: n2849 = n2848;
      48'b000000000000010000000000000000000000000000000000: n2849 = n2848;
      48'b000000000000001000000000000000000000000000000000: n2849 = n2848;
      48'b000000000000000100000000000000000000000000000000: n2849 = n2848;
      48'b000000000000000010000000000000000000000000000000: n2849 = n2848;
      48'b000000000000000001000000000000000000000000000000: n2849 = n2848;
      48'b000000000000000000100000000000000000000000000000: n2849 = n2848;
      48'b000000000000000000010000000000000000000000000000: n2849 = n2848;
      48'b000000000000000000001000000000000000000000000000: n2849 = n2848;
      48'b000000000000000000000100000000000000000000000000: n2849 = n2848;
      48'b000000000000000000000010000000000000000000000000: n2849 = n2848;
      48'b000000000000000000000001000000000000000000000000: n2849 = n2848;
      48'b000000000000000000000000100000000000000000000000: n2849 = n2848;
      48'b000000000000000000000000010000000000000000000000: n2849 = n2848;
      48'b000000000000000000000000001000000000000000000000: n2849 = n2848;
      48'b000000000000000000000000000100000000000000000000: n2849 = n2848;
      48'b000000000000000000000000000010000000000000000000: n2849 = n2848;
      48'b000000000000000000000000000001000000000000000000: n2849 = n2848;
      48'b000000000000000000000000000000100000000000000000: n2849 = n2848;
      48'b000000000000000000000000000000010000000000000000: n2849 = n2848;
      48'b000000000000000000000000000000001000000000000000: n2849 = n2848;
      48'b000000000000000000000000000000000100000000000000: n2849 = di;
      48'b000000000000000000000000000000000010000000000000: n2849 = n2848;
      48'b000000000000000000000000000000000001000000000000: n2849 = n2848;
      48'b000000000000000000000000000000000000100000000000: n2849 = n2848;
      48'b000000000000000000000000000000000000010000000000: n2849 = n2848;
      48'b000000000000000000000000000000000000001000000000: n2849 = n2848;
      48'b000000000000000000000000000000000000000100000000: n2849 = n2848;
      48'b000000000000000000000000000000000000000010000000: n2849 = n2848;
      48'b000000000000000000000000000000000000000001000000: n2849 = n2848;
      48'b000000000000000000000000000000000000000000100000: n2849 = n2848;
      48'b000000000000000000000000000000000000000000010000: n2849 = n2848;
      48'b000000000000000000000000000000000000000000001000: n2849 = n2848;
      48'b000000000000000000000000000000000000000000000100: n2849 = n2848;
      48'b000000000000000000000000000000000000000000000010: n2849 = n2848;
      48'b000000000000000000000000000000000000000000000001: n2849 = n2848;
      default: n2849 = n2848;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2850 = gpr[295:288]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2851 = n2850;
      48'b010000000000000000000000000000000000000000000000: n2851 = n2850;
      48'b001000000000000000000000000000000000000000000000: n2851 = n2850;
      48'b000100000000000000000000000000000000000000000000: n2851 = n2850;
      48'b000010000000000000000000000000000000000000000000: n2851 = n2850;
      48'b000001000000000000000000000000000000000000000000: n2851 = n2850;
      48'b000000100000000000000000000000000000000000000000: n2851 = n2850;
      48'b000000010000000000000000000000000000000000000000: n2851 = n2850;
      48'b000000001000000000000000000000000000000000000000: n2851 = n2850;
      48'b000000000100000000000000000000000000000000000000: n2851 = n2850;
      48'b000000000010000000000000000000000000000000000000: n2851 = n2850;
      48'b000000000001000000000000000000000000000000000000: n2851 = n2850;
      48'b000000000000100000000000000000000000000000000000: n2851 = n2850;
      48'b000000000000010000000000000000000000000000000000: n2851 = n2850;
      48'b000000000000001000000000000000000000000000000000: n2851 = n2850;
      48'b000000000000000100000000000000000000000000000000: n2851 = n2850;
      48'b000000000000000010000000000000000000000000000000: n2851 = n2850;
      48'b000000000000000001000000000000000000000000000000: n2851 = n2850;
      48'b000000000000000000100000000000000000000000000000: n2851 = n2850;
      48'b000000000000000000010000000000000000000000000000: n2851 = n2850;
      48'b000000000000000000001000000000000000000000000000: n2851 = n2850;
      48'b000000000000000000000100000000000000000000000000: n2851 = n2850;
      48'b000000000000000000000010000000000000000000000000: n2851 = n2850;
      48'b000000000000000000000001000000000000000000000000: n2851 = n2850;
      48'b000000000000000000000000100000000000000000000000: n2851 = n2850;
      48'b000000000000000000000000010000000000000000000000: n2851 = n2850;
      48'b000000000000000000000000001000000000000000000000: n2851 = n2850;
      48'b000000000000000000000000000100000000000000000000: n2851 = n2850;
      48'b000000000000000000000000000010000000000000000000: n2851 = n2850;
      48'b000000000000000000000000000001000000000000000000: n2851 = n2850;
      48'b000000000000000000000000000000100000000000000000: n2851 = n2850;
      48'b000000000000000000000000000000010000000000000000: n2851 = n2850;
      48'b000000000000000000000000000000001000000000000000: n2851 = n2850;
      48'b000000000000000000000000000000000100000000000000: n2851 = n2850;
      48'b000000000000000000000000000000000010000000000000: n2851 = n2850;
      48'b000000000000000000000000000000000001000000000000: n2851 = n2850;
      48'b000000000000000000000000000000000000100000000000: n2851 = n2850;
      48'b000000000000000000000000000000000000010000000000: n2851 = n2850;
      48'b000000000000000000000000000000000000001000000000: n2851 = di;
      48'b000000000000000000000000000000000000000100000000: n2851 = n2850;
      48'b000000000000000000000000000000000000000010000000: n2851 = n2850;
      48'b000000000000000000000000000000000000000001000000: n2851 = n2850;
      48'b000000000000000000000000000000000000000000100000: n2851 = n2850;
      48'b000000000000000000000000000000000000000000010000: n2851 = n2850;
      48'b000000000000000000000000000000000000000000001000: n2851 = n2850;
      48'b000000000000000000000000000000000000000000000100: n2851 = n2850;
      48'b000000000000000000000000000000000000000000000010: n2851 = n2850;
      48'b000000000000000000000000000000000000000000000001: n2851 = n2850;
      default: n2851 = n2850;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2852 = gpr[303:296]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2853 = n2852;
      48'b010000000000000000000000000000000000000000000000: n2853 = n2852;
      48'b001000000000000000000000000000000000000000000000: n2853 = n2852;
      48'b000100000000000000000000000000000000000000000000: n2853 = n2852;
      48'b000010000000000000000000000000000000000000000000: n2853 = n2852;
      48'b000001000000000000000000000000000000000000000000: n2853 = n2852;
      48'b000000100000000000000000000000000000000000000000: n2853 = n2852;
      48'b000000010000000000000000000000000000000000000000: n2853 = n2852;
      48'b000000001000000000000000000000000000000000000000: n2853 = n2852;
      48'b000000000100000000000000000000000000000000000000: n2853 = n2852;
      48'b000000000010000000000000000000000000000000000000: n2853 = n2852;
      48'b000000000001000000000000000000000000000000000000: n2853 = n2852;
      48'b000000000000100000000000000000000000000000000000: n2853 = n2852;
      48'b000000000000010000000000000000000000000000000000: n2853 = n2852;
      48'b000000000000001000000000000000000000000000000000: n2853 = n2852;
      48'b000000000000000100000000000000000000000000000000: n2853 = n2852;
      48'b000000000000000010000000000000000000000000000000: n2853 = n2852;
      48'b000000000000000001000000000000000000000000000000: n2853 = n2852;
      48'b000000000000000000100000000000000000000000000000: n2853 = n2852;
      48'b000000000000000000010000000000000000000000000000: n2853 = n2852;
      48'b000000000000000000001000000000000000000000000000: n2853 = n2852;
      48'b000000000000000000000100000000000000000000000000: n2853 = n2852;
      48'b000000000000000000000010000000000000000000000000: n2853 = n2852;
      48'b000000000000000000000001000000000000000000000000: n2853 = n2852;
      48'b000000000000000000000000100000000000000000000000: n2853 = n2852;
      48'b000000000000000000000000010000000000000000000000: n2853 = n2852;
      48'b000000000000000000000000001000000000000000000000: n2853 = n2852;
      48'b000000000000000000000000000100000000000000000000: n2853 = n2852;
      48'b000000000000000000000000000010000000000000000000: n2853 = n2852;
      48'b000000000000000000000000000001000000000000000000: n2853 = n2852;
      48'b000000000000000000000000000000100000000000000000: n2853 = n2852;
      48'b000000000000000000000000000000010000000000000000: n2853 = n2852;
      48'b000000000000000000000000000000001000000000000000: n2853 = n2852;
      48'b000000000000000000000000000000000100000000000000: n2853 = n2852;
      48'b000000000000000000000000000000000010000000000000: n2853 = n2852;
      48'b000000000000000000000000000000000001000000000000: n2853 = n2852;
      48'b000000000000000000000000000000000000100000000000: n2853 = n2852;
      48'b000000000000000000000000000000000000010000000000: n2853 = di;
      48'b000000000000000000000000000000000000001000000000: n2853 = n2852;
      48'b000000000000000000000000000000000000000100000000: n2853 = n2852;
      48'b000000000000000000000000000000000000000010000000: n2853 = n2852;
      48'b000000000000000000000000000000000000000001000000: n2853 = n2852;
      48'b000000000000000000000000000000000000000000100000: n2853 = n2852;
      48'b000000000000000000000000000000000000000000010000: n2853 = n2852;
      48'b000000000000000000000000000000000000000000001000: n2853 = n2852;
      48'b000000000000000000000000000000000000000000000100: n2853 = n2852;
      48'b000000000000000000000000000000000000000000000010: n2853 = n2852;
      48'b000000000000000000000000000000000000000000000001: n2853 = n2852;
      default: n2853 = n2852;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2854 = gpr[311:304]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2855 = n2854;
      48'b010000000000000000000000000000000000000000000000: n2855 = n2854;
      48'b001000000000000000000000000000000000000000000000: n2855 = n2854;
      48'b000100000000000000000000000000000000000000000000: n2855 = n2854;
      48'b000010000000000000000000000000000000000000000000: n2855 = n2854;
      48'b000001000000000000000000000000000000000000000000: n2855 = n2854;
      48'b000000100000000000000000000000000000000000000000: n2855 = n2854;
      48'b000000010000000000000000000000000000000000000000: n2855 = n2854;
      48'b000000001000000000000000000000000000000000000000: n2855 = n2854;
      48'b000000000100000000000000000000000000000000000000: n2855 = n2854;
      48'b000000000010000000000000000000000000000000000000: n2855 = n2854;
      48'b000000000001000000000000000000000000000000000000: n2855 = n2854;
      48'b000000000000100000000000000000000000000000000000: n2855 = n2854;
      48'b000000000000010000000000000000000000000000000000: n2855 = n2854;
      48'b000000000000001000000000000000000000000000000000: n2855 = n2854;
      48'b000000000000000100000000000000000000000000000000: n2855 = n2854;
      48'b000000000000000010000000000000000000000000000000: n2855 = n2854;
      48'b000000000000000001000000000000000000000000000000: n2855 = n2854;
      48'b000000000000000000100000000000000000000000000000: n2855 = n2854;
      48'b000000000000000000010000000000000000000000000000: n2855 = n2854;
      48'b000000000000000000001000000000000000000000000000: n2855 = n2854;
      48'b000000000000000000000100000000000000000000000000: n2855 = n2854;
      48'b000000000000000000000010000000000000000000000000: n2855 = n2854;
      48'b000000000000000000000001000000000000000000000000: n2855 = n2854;
      48'b000000000000000000000000100000000000000000000000: n2855 = n2854;
      48'b000000000000000000000000010000000000000000000000: n2855 = n2854;
      48'b000000000000000000000000001000000000000000000000: n2855 = n2854;
      48'b000000000000000000000000000100000000000000000000: n2855 = n2854;
      48'b000000000000000000000000000010000000000000000000: n2855 = n2854;
      48'b000000000000000000000000000001000000000000000000: n2855 = n2854;
      48'b000000000000000000000000000000100000000000000000: n2855 = n2854;
      48'b000000000000000000000000000000010000000000000000: n2855 = n2854;
      48'b000000000000000000000000000000001000000000000000: n2855 = n2854;
      48'b000000000000000000000000000000000100000000000000: n2855 = n2854;
      48'b000000000000000000000000000000000010000000000000: n2855 = n2854;
      48'b000000000000000000000000000000000001000000000000: n2855 = n2854;
      48'b000000000000000000000000000000000000100000000000: n2855 = di;
      48'b000000000000000000000000000000000000010000000000: n2855 = n2854;
      48'b000000000000000000000000000000000000001000000000: n2855 = n2854;
      48'b000000000000000000000000000000000000000100000000: n2855 = n2854;
      48'b000000000000000000000000000000000000000010000000: n2855 = n2854;
      48'b000000000000000000000000000000000000000001000000: n2855 = n2854;
      48'b000000000000000000000000000000000000000000100000: n2855 = n2854;
      48'b000000000000000000000000000000000000000000010000: n2855 = n2854;
      48'b000000000000000000000000000000000000000000001000: n2855 = n2854;
      48'b000000000000000000000000000000000000000000000100: n2855 = n2854;
      48'b000000000000000000000000000000000000000000000010: n2855 = n2854;
      48'b000000000000000000000000000000000000000000000001: n2855 = n2854;
      default: n2855 = n2854;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2856 = gpr[319:312]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2857 = n2856;
      48'b010000000000000000000000000000000000000000000000: n2857 = n2856;
      48'b001000000000000000000000000000000000000000000000: n2857 = n2856;
      48'b000100000000000000000000000000000000000000000000: n2857 = n2856;
      48'b000010000000000000000000000000000000000000000000: n2857 = n2856;
      48'b000001000000000000000000000000000000000000000000: n2857 = n2856;
      48'b000000100000000000000000000000000000000000000000: n2857 = n2856;
      48'b000000010000000000000000000000000000000000000000: n2857 = n2856;
      48'b000000001000000000000000000000000000000000000000: n2857 = n2856;
      48'b000000000100000000000000000000000000000000000000: n2857 = n2856;
      48'b000000000010000000000000000000000000000000000000: n2857 = n2856;
      48'b000000000001000000000000000000000000000000000000: n2857 = n2856;
      48'b000000000000100000000000000000000000000000000000: n2857 = n2856;
      48'b000000000000010000000000000000000000000000000000: n2857 = n2856;
      48'b000000000000001000000000000000000000000000000000: n2857 = n2856;
      48'b000000000000000100000000000000000000000000000000: n2857 = n2856;
      48'b000000000000000010000000000000000000000000000000: n2857 = n2856;
      48'b000000000000000001000000000000000000000000000000: n2857 = n2856;
      48'b000000000000000000100000000000000000000000000000: n2857 = n2856;
      48'b000000000000000000010000000000000000000000000000: n2857 = n2856;
      48'b000000000000000000001000000000000000000000000000: n2857 = n2856;
      48'b000000000000000000000100000000000000000000000000: n2857 = n2856;
      48'b000000000000000000000010000000000000000000000000: n2857 = n2856;
      48'b000000000000000000000001000000000000000000000000: n2857 = n2856;
      48'b000000000000000000000000100000000000000000000000: n2857 = n2856;
      48'b000000000000000000000000010000000000000000000000: n2857 = n2856;
      48'b000000000000000000000000001000000000000000000000: n2857 = n2856;
      48'b000000000000000000000000000100000000000000000000: n2857 = n2856;
      48'b000000000000000000000000000010000000000000000000: n2857 = n2856;
      48'b000000000000000000000000000001000000000000000000: n2857 = n2856;
      48'b000000000000000000000000000000100000000000000000: n2857 = n2856;
      48'b000000000000000000000000000000010000000000000000: n2857 = n2856;
      48'b000000000000000000000000000000001000000000000000: n2857 = n2856;
      48'b000000000000000000000000000000000100000000000000: n2857 = n2856;
      48'b000000000000000000000000000000000010000000000000: n2857 = n2856;
      48'b000000000000000000000000000000000001000000000000: n2857 = n2856;
      48'b000000000000000000000000000000000000100000000000: n2857 = n2856;
      48'b000000000000000000000000000000000000010000000000: n2857 = n2856;
      48'b000000000000000000000000000000000000001000000000: n2857 = n2856;
      48'b000000000000000000000000000000000000000100000000: n2857 = n2856;
      48'b000000000000000000000000000000000000000010000000: n2857 = n2856;
      48'b000000000000000000000000000000000000000001000000: n2857 = di;
      48'b000000000000000000000000000000000000000000100000: n2857 = n2856;
      48'b000000000000000000000000000000000000000000010000: n2857 = n2856;
      48'b000000000000000000000000000000000000000000001000: n2857 = n2856;
      48'b000000000000000000000000000000000000000000000100: n2857 = n2856;
      48'b000000000000000000000000000000000000000000000010: n2857 = n2856;
      48'b000000000000000000000000000000000000000000000001: n2857 = n2856;
      default: n2857 = n2856;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2858 = gpr[327:320]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2859 = n2858;
      48'b010000000000000000000000000000000000000000000000: n2859 = n2858;
      48'b001000000000000000000000000000000000000000000000: n2859 = n2858;
      48'b000100000000000000000000000000000000000000000000: n2859 = n2858;
      48'b000010000000000000000000000000000000000000000000: n2859 = n2858;
      48'b000001000000000000000000000000000000000000000000: n2859 = n2858;
      48'b000000100000000000000000000000000000000000000000: n2859 = n2858;
      48'b000000010000000000000000000000000000000000000000: n2859 = n2858;
      48'b000000001000000000000000000000000000000000000000: n2859 = n2858;
      48'b000000000100000000000000000000000000000000000000: n2859 = n2858;
      48'b000000000010000000000000000000000000000000000000: n2859 = n2858;
      48'b000000000001000000000000000000000000000000000000: n2859 = n2858;
      48'b000000000000100000000000000000000000000000000000: n2859 = n2858;
      48'b000000000000010000000000000000000000000000000000: n2859 = n2858;
      48'b000000000000001000000000000000000000000000000000: n2859 = n2858;
      48'b000000000000000100000000000000000000000000000000: n2859 = n2858;
      48'b000000000000000010000000000000000000000000000000: n2859 = n2858;
      48'b000000000000000001000000000000000000000000000000: n2859 = n2858;
      48'b000000000000000000100000000000000000000000000000: n2859 = n2858;
      48'b000000000000000000010000000000000000000000000000: n2859 = n2858;
      48'b000000000000000000001000000000000000000000000000: n2859 = n2858;
      48'b000000000000000000000100000000000000000000000000: n2859 = n2858;
      48'b000000000000000000000010000000000000000000000000: n2859 = n2858;
      48'b000000000000000000000001000000000000000000000000: n2859 = n2858;
      48'b000000000000000000000000100000000000000000000000: n2859 = n2858;
      48'b000000000000000000000000010000000000000000000000: n2859 = n2858;
      48'b000000000000000000000000001000000000000000000000: n2859 = n2858;
      48'b000000000000000000000000000100000000000000000000: n2859 = n2858;
      48'b000000000000000000000000000010000000000000000000: n2859 = n2858;
      48'b000000000000000000000000000001000000000000000000: n2859 = n2858;
      48'b000000000000000000000000000000100000000000000000: n2859 = n2858;
      48'b000000000000000000000000000000010000000000000000: n2859 = n2858;
      48'b000000000000000000000000000000001000000000000000: n2859 = n2858;
      48'b000000000000000000000000000000000100000000000000: n2859 = n2858;
      48'b000000000000000000000000000000000010000000000000: n2859 = n2858;
      48'b000000000000000000000000000000000001000000000000: n2859 = n2858;
      48'b000000000000000000000000000000000000100000000000: n2859 = n2858;
      48'b000000000000000000000000000000000000010000000000: n2859 = n2858;
      48'b000000000000000000000000000000000000001000000000: n2859 = n2858;
      48'b000000000000000000000000000000000000000100000000: n2859 = n2858;
      48'b000000000000000000000000000000000000000010000000: n2859 = di;
      48'b000000000000000000000000000000000000000001000000: n2859 = n2858;
      48'b000000000000000000000000000000000000000000100000: n2859 = n2858;
      48'b000000000000000000000000000000000000000000010000: n2859 = n2858;
      48'b000000000000000000000000000000000000000000001000: n2859 = n2858;
      48'b000000000000000000000000000000000000000000000100: n2859 = n2858;
      48'b000000000000000000000000000000000000000000000010: n2859 = n2858;
      48'b000000000000000000000000000000000000000000000001: n2859 = n2858;
      default: n2859 = n2858;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2860 = gpr[335:328]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2861 = n2860;
      48'b010000000000000000000000000000000000000000000000: n2861 = n2860;
      48'b001000000000000000000000000000000000000000000000: n2861 = n2860;
      48'b000100000000000000000000000000000000000000000000: n2861 = n2860;
      48'b000010000000000000000000000000000000000000000000: n2861 = n2860;
      48'b000001000000000000000000000000000000000000000000: n2861 = n2860;
      48'b000000100000000000000000000000000000000000000000: n2861 = n2860;
      48'b000000010000000000000000000000000000000000000000: n2861 = n2860;
      48'b000000001000000000000000000000000000000000000000: n2861 = n2860;
      48'b000000000100000000000000000000000000000000000000: n2861 = n2860;
      48'b000000000010000000000000000000000000000000000000: n2861 = n2860;
      48'b000000000001000000000000000000000000000000000000: n2861 = n2860;
      48'b000000000000100000000000000000000000000000000000: n2861 = n2860;
      48'b000000000000010000000000000000000000000000000000: n2861 = n2860;
      48'b000000000000001000000000000000000000000000000000: n2861 = n2860;
      48'b000000000000000100000000000000000000000000000000: n2861 = n2860;
      48'b000000000000000010000000000000000000000000000000: n2861 = n2860;
      48'b000000000000000001000000000000000000000000000000: n2861 = n2860;
      48'b000000000000000000100000000000000000000000000000: n2861 = n2860;
      48'b000000000000000000010000000000000000000000000000: n2861 = n2860;
      48'b000000000000000000001000000000000000000000000000: n2861 = n2860;
      48'b000000000000000000000100000000000000000000000000: n2861 = n2860;
      48'b000000000000000000000010000000000000000000000000: n2861 = n2860;
      48'b000000000000000000000001000000000000000000000000: n2861 = n2860;
      48'b000000000000000000000000100000000000000000000000: n2861 = n2860;
      48'b000000000000000000000000010000000000000000000000: n2861 = n2860;
      48'b000000000000000000000000001000000000000000000000: n2861 = n2860;
      48'b000000000000000000000000000100000000000000000000: n2861 = n2860;
      48'b000000000000000000000000000010000000000000000000: n2861 = n2860;
      48'b000000000000000000000000000001000000000000000000: n2861 = n2860;
      48'b000000000000000000000000000000100000000000000000: n2861 = n2860;
      48'b000000000000000000000000000000010000000000000000: n2861 = n2860;
      48'b000000000000000000000000000000001000000000000000: n2861 = n2860;
      48'b000000000000000000000000000000000100000000000000: n2861 = n2860;
      48'b000000000000000000000000000000000010000000000000: n2861 = n2860;
      48'b000000000000000000000000000000000001000000000000: n2861 = n2860;
      48'b000000000000000000000000000000000000100000000000: n2861 = n2860;
      48'b000000000000000000000000000000000000010000000000: n2861 = n2860;
      48'b000000000000000000000000000000000000001000000000: n2861 = n2860;
      48'b000000000000000000000000000000000000000100000000: n2861 = di;
      48'b000000000000000000000000000000000000000010000000: n2861 = n2860;
      48'b000000000000000000000000000000000000000001000000: n2861 = n2860;
      48'b000000000000000000000000000000000000000000100000: n2861 = n2860;
      48'b000000000000000000000000000000000000000000010000: n2861 = n2860;
      48'b000000000000000000000000000000000000000000001000: n2861 = n2860;
      48'b000000000000000000000000000000000000000000000100: n2861 = n2860;
      48'b000000000000000000000000000000000000000000000010: n2861 = n2860;
      48'b000000000000000000000000000000000000000000000001: n2861 = n2860;
      default: n2861 = n2860;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2862 = gpr[343:336]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2863 = n2862;
      48'b010000000000000000000000000000000000000000000000: n2863 = n2862;
      48'b001000000000000000000000000000000000000000000000: n2863 = n2862;
      48'b000100000000000000000000000000000000000000000000: n2863 = n2862;
      48'b000010000000000000000000000000000000000000000000: n2863 = n2862;
      48'b000001000000000000000000000000000000000000000000: n2863 = n2862;
      48'b000000100000000000000000000000000000000000000000: n2863 = n2862;
      48'b000000010000000000000000000000000000000000000000: n2863 = n2862;
      48'b000000001000000000000000000000000000000000000000: n2863 = n2862;
      48'b000000000100000000000000000000000000000000000000: n2863 = n2862;
      48'b000000000010000000000000000000000000000000000000: n2863 = n2862;
      48'b000000000001000000000000000000000000000000000000: n2863 = n2862;
      48'b000000000000100000000000000000000000000000000000: n2863 = n2862;
      48'b000000000000010000000000000000000000000000000000: n2863 = n2862;
      48'b000000000000001000000000000000000000000000000000: n2863 = n2862;
      48'b000000000000000100000000000000000000000000000000: n2863 = n2862;
      48'b000000000000000010000000000000000000000000000000: n2863 = n2862;
      48'b000000000000000001000000000000000000000000000000: n2863 = n2862;
      48'b000000000000000000100000000000000000000000000000: n2863 = n2862;
      48'b000000000000000000010000000000000000000000000000: n2863 = n2862;
      48'b000000000000000000001000000000000000000000000000: n2863 = n2862;
      48'b000000000000000000000100000000000000000000000000: n2863 = n2862;
      48'b000000000000000000000010000000000000000000000000: n2863 = n2862;
      48'b000000000000000000000001000000000000000000000000: n2863 = n2862;
      48'b000000000000000000000000100000000000000000000000: n2863 = n2862;
      48'b000000000000000000000000010000000000000000000000: n2863 = n2862;
      48'b000000000000000000000000001000000000000000000000: n2863 = n2862;
      48'b000000000000000000000000000100000000000000000000: n2863 = n2862;
      48'b000000000000000000000000000010000000000000000000: n2863 = n2862;
      48'b000000000000000000000000000001000000000000000000: n2863 = n2862;
      48'b000000000000000000000000000000100000000000000000: n2863 = n2862;
      48'b000000000000000000000000000000010000000000000000: n2863 = n2862;
      48'b000000000000000000000000000000001000000000000000: n2863 = n2862;
      48'b000000000000000000000000000000000100000000000000: n2863 = n2862;
      48'b000000000000000000000000000000000010000000000000: n2863 = n2862;
      48'b000000000000000000000000000000000001000000000000: n2863 = n2862;
      48'b000000000000000000000000000000000000100000000000: n2863 = n2862;
      48'b000000000000000000000000000000000000010000000000: n2863 = n2862;
      48'b000000000000000000000000000000000000001000000000: n2863 = n2862;
      48'b000000000000000000000000000000000000000100000000: n2863 = n2862;
      48'b000000000000000000000000000000000000000010000000: n2863 = n2862;
      48'b000000000000000000000000000000000000000001000000: n2863 = n2862;
      48'b000000000000000000000000000000000000000000100000: n2863 = n2862;
      48'b000000000000000000000000000000000000000000010000: n2863 = n2862;
      48'b000000000000000000000000000000000000000000001000: n2863 = di;
      48'b000000000000000000000000000000000000000000000100: n2863 = n2862;
      48'b000000000000000000000000000000000000000000000010: n2863 = n2862;
      48'b000000000000000000000000000000000000000000000001: n2863 = n2862;
      default: n2863 = n2862;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2864 = gpr[351:344]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2865 = n2864;
      48'b010000000000000000000000000000000000000000000000: n2865 = n2864;
      48'b001000000000000000000000000000000000000000000000: n2865 = n2864;
      48'b000100000000000000000000000000000000000000000000: n2865 = n2864;
      48'b000010000000000000000000000000000000000000000000: n2865 = n2864;
      48'b000001000000000000000000000000000000000000000000: n2865 = n2864;
      48'b000000100000000000000000000000000000000000000000: n2865 = n2864;
      48'b000000010000000000000000000000000000000000000000: n2865 = n2864;
      48'b000000001000000000000000000000000000000000000000: n2865 = n2864;
      48'b000000000100000000000000000000000000000000000000: n2865 = n2864;
      48'b000000000010000000000000000000000000000000000000: n2865 = n2864;
      48'b000000000001000000000000000000000000000000000000: n2865 = n2864;
      48'b000000000000100000000000000000000000000000000000: n2865 = n2864;
      48'b000000000000010000000000000000000000000000000000: n2865 = n2864;
      48'b000000000000001000000000000000000000000000000000: n2865 = n2864;
      48'b000000000000000100000000000000000000000000000000: n2865 = n2864;
      48'b000000000000000010000000000000000000000000000000: n2865 = n2864;
      48'b000000000000000001000000000000000000000000000000: n2865 = n2864;
      48'b000000000000000000100000000000000000000000000000: n2865 = n2864;
      48'b000000000000000000010000000000000000000000000000: n2865 = n2864;
      48'b000000000000000000001000000000000000000000000000: n2865 = n2864;
      48'b000000000000000000000100000000000000000000000000: n2865 = n2864;
      48'b000000000000000000000010000000000000000000000000: n2865 = n2864;
      48'b000000000000000000000001000000000000000000000000: n2865 = n2864;
      48'b000000000000000000000000100000000000000000000000: n2865 = n2864;
      48'b000000000000000000000000010000000000000000000000: n2865 = n2864;
      48'b000000000000000000000000001000000000000000000000: n2865 = n2864;
      48'b000000000000000000000000000100000000000000000000: n2865 = n2864;
      48'b000000000000000000000000000010000000000000000000: n2865 = n2864;
      48'b000000000000000000000000000001000000000000000000: n2865 = n2864;
      48'b000000000000000000000000000000100000000000000000: n2865 = n2864;
      48'b000000000000000000000000000000010000000000000000: n2865 = n2864;
      48'b000000000000000000000000000000001000000000000000: n2865 = n2864;
      48'b000000000000000000000000000000000100000000000000: n2865 = n2864;
      48'b000000000000000000000000000000000010000000000000: n2865 = n2864;
      48'b000000000000000000000000000000000001000000000000: n2865 = n2864;
      48'b000000000000000000000000000000000000100000000000: n2865 = n2864;
      48'b000000000000000000000000000000000000010000000000: n2865 = n2864;
      48'b000000000000000000000000000000000000001000000000: n2865 = n2864;
      48'b000000000000000000000000000000000000000100000000: n2865 = n2864;
      48'b000000000000000000000000000000000000000010000000: n2865 = n2864;
      48'b000000000000000000000000000000000000000001000000: n2865 = n2864;
      48'b000000000000000000000000000000000000000000100000: n2865 = n2864;
      48'b000000000000000000000000000000000000000000010000: n2865 = di;
      48'b000000000000000000000000000000000000000000001000: n2865 = n2864;
      48'b000000000000000000000000000000000000000000000100: n2865 = n2864;
      48'b000000000000000000000000000000000000000000000010: n2865 = n2864;
      48'b000000000000000000000000000000000000000000000001: n2865 = n2864;
      default: n2865 = n2864;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2866 = gpr[359:352]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2867 = n2866;
      48'b010000000000000000000000000000000000000000000000: n2867 = n2866;
      48'b001000000000000000000000000000000000000000000000: n2867 = n2866;
      48'b000100000000000000000000000000000000000000000000: n2867 = n2866;
      48'b000010000000000000000000000000000000000000000000: n2867 = n2866;
      48'b000001000000000000000000000000000000000000000000: n2867 = n2866;
      48'b000000100000000000000000000000000000000000000000: n2867 = n2866;
      48'b000000010000000000000000000000000000000000000000: n2867 = n2866;
      48'b000000001000000000000000000000000000000000000000: n2867 = n2866;
      48'b000000000100000000000000000000000000000000000000: n2867 = n2866;
      48'b000000000010000000000000000000000000000000000000: n2867 = n2866;
      48'b000000000001000000000000000000000000000000000000: n2867 = n2866;
      48'b000000000000100000000000000000000000000000000000: n2867 = n2866;
      48'b000000000000010000000000000000000000000000000000: n2867 = n2866;
      48'b000000000000001000000000000000000000000000000000: n2867 = n2866;
      48'b000000000000000100000000000000000000000000000000: n2867 = n2866;
      48'b000000000000000010000000000000000000000000000000: n2867 = n2866;
      48'b000000000000000001000000000000000000000000000000: n2867 = n2866;
      48'b000000000000000000100000000000000000000000000000: n2867 = n2866;
      48'b000000000000000000010000000000000000000000000000: n2867 = n2866;
      48'b000000000000000000001000000000000000000000000000: n2867 = n2866;
      48'b000000000000000000000100000000000000000000000000: n2867 = n2866;
      48'b000000000000000000000010000000000000000000000000: n2867 = n2866;
      48'b000000000000000000000001000000000000000000000000: n2867 = n2866;
      48'b000000000000000000000000100000000000000000000000: n2867 = n2866;
      48'b000000000000000000000000010000000000000000000000: n2867 = n2866;
      48'b000000000000000000000000001000000000000000000000: n2867 = n2866;
      48'b000000000000000000000000000100000000000000000000: n2867 = n2866;
      48'b000000000000000000000000000010000000000000000000: n2867 = n2866;
      48'b000000000000000000000000000001000000000000000000: n2867 = n2866;
      48'b000000000000000000000000000000100000000000000000: n2867 = n2866;
      48'b000000000000000000000000000000010000000000000000: n2867 = n2866;
      48'b000000000000000000000000000000001000000000000000: n2867 = n2866;
      48'b000000000000000000000000000000000100000000000000: n2867 = n2866;
      48'b000000000000000000000000000000000010000000000000: n2867 = n2866;
      48'b000000000000000000000000000000000001000000000000: n2867 = n2866;
      48'b000000000000000000000000000000000000100000000000: n2867 = n2866;
      48'b000000000000000000000000000000000000010000000000: n2867 = n2866;
      48'b000000000000000000000000000000000000001000000000: n2867 = n2866;
      48'b000000000000000000000000000000000000000100000000: n2867 = n2866;
      48'b000000000000000000000000000000000000000010000000: n2867 = n2866;
      48'b000000000000000000000000000000000000000001000000: n2867 = n2866;
      48'b000000000000000000000000000000000000000000100000: n2867 = di;
      48'b000000000000000000000000000000000000000000010000: n2867 = n2866;
      48'b000000000000000000000000000000000000000000001000: n2867 = n2866;
      48'b000000000000000000000000000000000000000000000100: n2867 = n2866;
      48'b000000000000000000000000000000000000000000000010: n2867 = n2866;
      48'b000000000000000000000000000000000000000000000001: n2867 = n2866;
      default: n2867 = n2866;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2868 = gpr[367:360]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2869 = n2868;
      48'b010000000000000000000000000000000000000000000000: n2869 = n2868;
      48'b001000000000000000000000000000000000000000000000: n2869 = n2868;
      48'b000100000000000000000000000000000000000000000000: n2869 = n2868;
      48'b000010000000000000000000000000000000000000000000: n2869 = n2868;
      48'b000001000000000000000000000000000000000000000000: n2869 = n2868;
      48'b000000100000000000000000000000000000000000000000: n2869 = n2868;
      48'b000000010000000000000000000000000000000000000000: n2869 = n2868;
      48'b000000001000000000000000000000000000000000000000: n2869 = n2868;
      48'b000000000100000000000000000000000000000000000000: n2869 = n2868;
      48'b000000000010000000000000000000000000000000000000: n2869 = n2868;
      48'b000000000001000000000000000000000000000000000000: n2869 = n2868;
      48'b000000000000100000000000000000000000000000000000: n2869 = n2868;
      48'b000000000000010000000000000000000000000000000000: n2869 = n2868;
      48'b000000000000001000000000000000000000000000000000: n2869 = n2868;
      48'b000000000000000100000000000000000000000000000000: n2869 = n2868;
      48'b000000000000000010000000000000000000000000000000: n2869 = n2868;
      48'b000000000000000001000000000000000000000000000000: n2869 = n2868;
      48'b000000000000000000100000000000000000000000000000: n2869 = n2868;
      48'b000000000000000000010000000000000000000000000000: n2869 = n2868;
      48'b000000000000000000001000000000000000000000000000: n2869 = n2868;
      48'b000000000000000000000100000000000000000000000000: n2869 = n2868;
      48'b000000000000000000000010000000000000000000000000: n2869 = n2868;
      48'b000000000000000000000001000000000000000000000000: n2869 = n2868;
      48'b000000000000000000000000100000000000000000000000: n2869 = n2868;
      48'b000000000000000000000000010000000000000000000000: n2869 = n2868;
      48'b000000000000000000000000001000000000000000000000: n2869 = n2868;
      48'b000000000000000000000000000100000000000000000000: n2869 = n2868;
      48'b000000000000000000000000000010000000000000000000: n2869 = n2868;
      48'b000000000000000000000000000001000000000000000000: n2869 = n2868;
      48'b000000000000000000000000000000100000000000000000: n2869 = n2868;
      48'b000000000000000000000000000000010000000000000000: n2869 = n2868;
      48'b000000000000000000000000000000001000000000000000: n2869 = n2868;
      48'b000000000000000000000000000000000100000000000000: n2869 = n2868;
      48'b000000000000000000000000000000000010000000000000: n2869 = n2868;
      48'b000000000000000000000000000000000001000000000000: n2869 = n2868;
      48'b000000000000000000000000000000000000100000000000: n2869 = n2868;
      48'b000000000000000000000000000000000000010000000000: n2869 = n2868;
      48'b000000000000000000000000000000000000001000000000: n2869 = n2868;
      48'b000000000000000000000000000000000000000100000000: n2869 = n2868;
      48'b000000000000000000000000000000000000000010000000: n2869 = n2868;
      48'b000000000000000000000000000000000000000001000000: n2869 = n2868;
      48'b000000000000000000000000000000000000000000100000: n2869 = n2868;
      48'b000000000000000000000000000000000000000000010000: n2869 = n2868;
      48'b000000000000000000000000000000000000000000001000: n2869 = n2868;
      48'b000000000000000000000000000000000000000000000100: n2869 = n2868;
      48'b000000000000000000000000000000000000000000000010: n2869 = n2868;
      48'b000000000000000000000000000000000000000000000001: n2869 = di;
      default: n2869 = n2868;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2870 = gpr[375:368]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2871 = n2870;
      48'b010000000000000000000000000000000000000000000000: n2871 = n2870;
      48'b001000000000000000000000000000000000000000000000: n2871 = n2870;
      48'b000100000000000000000000000000000000000000000000: n2871 = n2870;
      48'b000010000000000000000000000000000000000000000000: n2871 = n2870;
      48'b000001000000000000000000000000000000000000000000: n2871 = n2870;
      48'b000000100000000000000000000000000000000000000000: n2871 = n2870;
      48'b000000010000000000000000000000000000000000000000: n2871 = n2870;
      48'b000000001000000000000000000000000000000000000000: n2871 = n2870;
      48'b000000000100000000000000000000000000000000000000: n2871 = n2870;
      48'b000000000010000000000000000000000000000000000000: n2871 = n2870;
      48'b000000000001000000000000000000000000000000000000: n2871 = n2870;
      48'b000000000000100000000000000000000000000000000000: n2871 = n2870;
      48'b000000000000010000000000000000000000000000000000: n2871 = n2870;
      48'b000000000000001000000000000000000000000000000000: n2871 = n2870;
      48'b000000000000000100000000000000000000000000000000: n2871 = n2870;
      48'b000000000000000010000000000000000000000000000000: n2871 = n2870;
      48'b000000000000000001000000000000000000000000000000: n2871 = n2870;
      48'b000000000000000000100000000000000000000000000000: n2871 = n2870;
      48'b000000000000000000010000000000000000000000000000: n2871 = n2870;
      48'b000000000000000000001000000000000000000000000000: n2871 = n2870;
      48'b000000000000000000000100000000000000000000000000: n2871 = n2870;
      48'b000000000000000000000010000000000000000000000000: n2871 = n2870;
      48'b000000000000000000000001000000000000000000000000: n2871 = n2870;
      48'b000000000000000000000000100000000000000000000000: n2871 = n2870;
      48'b000000000000000000000000010000000000000000000000: n2871 = n2870;
      48'b000000000000000000000000001000000000000000000000: n2871 = n2870;
      48'b000000000000000000000000000100000000000000000000: n2871 = n2870;
      48'b000000000000000000000000000010000000000000000000: n2871 = n2870;
      48'b000000000000000000000000000001000000000000000000: n2871 = n2870;
      48'b000000000000000000000000000000100000000000000000: n2871 = n2870;
      48'b000000000000000000000000000000010000000000000000: n2871 = n2870;
      48'b000000000000000000000000000000001000000000000000: n2871 = n2870;
      48'b000000000000000000000000000000000100000000000000: n2871 = n2870;
      48'b000000000000000000000000000000000010000000000000: n2871 = n2870;
      48'b000000000000000000000000000000000001000000000000: n2871 = n2870;
      48'b000000000000000000000000000000000000100000000000: n2871 = n2870;
      48'b000000000000000000000000000000000000010000000000: n2871 = n2870;
      48'b000000000000000000000000000000000000001000000000: n2871 = n2870;
      48'b000000000000000000000000000000000000000100000000: n2871 = n2870;
      48'b000000000000000000000000000000000000000010000000: n2871 = n2870;
      48'b000000000000000000000000000000000000000001000000: n2871 = n2870;
      48'b000000000000000000000000000000000000000000100000: n2871 = n2870;
      48'b000000000000000000000000000000000000000000010000: n2871 = n2870;
      48'b000000000000000000000000000000000000000000001000: n2871 = n2870;
      48'b000000000000000000000000000000000000000000000100: n2871 = n2870;
      48'b000000000000000000000000000000000000000000000010: n2871 = di;
      48'b000000000000000000000000000000000000000000000001: n2871 = n2870;
      default: n2871 = n2870;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:96:16 */
  assign n2872 = gpr[383:376]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1286:41 */
  always @*
    case (n2777)
      48'b100000000000000000000000000000000000000000000000: n2873 = n2872;
      48'b010000000000000000000000000000000000000000000000: n2873 = n2872;
      48'b001000000000000000000000000000000000000000000000: n2873 = n2872;
      48'b000100000000000000000000000000000000000000000000: n2873 = n2872;
      48'b000010000000000000000000000000000000000000000000: n2873 = n2872;
      48'b000001000000000000000000000000000000000000000000: n2873 = n2872;
      48'b000000100000000000000000000000000000000000000000: n2873 = n2872;
      48'b000000010000000000000000000000000000000000000000: n2873 = n2872;
      48'b000000001000000000000000000000000000000000000000: n2873 = n2872;
      48'b000000000100000000000000000000000000000000000000: n2873 = n2872;
      48'b000000000010000000000000000000000000000000000000: n2873 = n2872;
      48'b000000000001000000000000000000000000000000000000: n2873 = n2872;
      48'b000000000000100000000000000000000000000000000000: n2873 = n2872;
      48'b000000000000010000000000000000000000000000000000: n2873 = n2872;
      48'b000000000000001000000000000000000000000000000000: n2873 = n2872;
      48'b000000000000000100000000000000000000000000000000: n2873 = n2872;
      48'b000000000000000010000000000000000000000000000000: n2873 = n2872;
      48'b000000000000000001000000000000000000000000000000: n2873 = n2872;
      48'b000000000000000000100000000000000000000000000000: n2873 = n2872;
      48'b000000000000000000010000000000000000000000000000: n2873 = n2872;
      48'b000000000000000000001000000000000000000000000000: n2873 = n2872;
      48'b000000000000000000000100000000000000000000000000: n2873 = n2872;
      48'b000000000000000000000010000000000000000000000000: n2873 = n2872;
      48'b000000000000000000000001000000000000000000000000: n2873 = n2872;
      48'b000000000000000000000000100000000000000000000000: n2873 = n2872;
      48'b000000000000000000000000010000000000000000000000: n2873 = n2872;
      48'b000000000000000000000000001000000000000000000000: n2873 = n2872;
      48'b000000000000000000000000000100000000000000000000: n2873 = n2872;
      48'b000000000000000000000000000010000000000000000000: n2873 = n2872;
      48'b000000000000000000000000000001000000000000000000: n2873 = n2872;
      48'b000000000000000000000000000000100000000000000000: n2873 = n2872;
      48'b000000000000000000000000000000010000000000000000: n2873 = n2872;
      48'b000000000000000000000000000000001000000000000000: n2873 = n2872;
      48'b000000000000000000000000000000000100000000000000: n2873 = n2872;
      48'b000000000000000000000000000000000010000000000000: n2873 = n2872;
      48'b000000000000000000000000000000000001000000000000: n2873 = n2872;
      48'b000000000000000000000000000000000000100000000000: n2873 = n2872;
      48'b000000000000000000000000000000000000010000000000: n2873 = n2872;
      48'b000000000000000000000000000000000000001000000000: n2873 = n2872;
      48'b000000000000000000000000000000000000000100000000: n2873 = n2872;
      48'b000000000000000000000000000000000000000010000000: n2873 = n2872;
      48'b000000000000000000000000000000000000000001000000: n2873 = n2872;
      48'b000000000000000000000000000000000000000000100000: n2873 = n2872;
      48'b000000000000000000000000000000000000000000010000: n2873 = n2872;
      48'b000000000000000000000000000000000000000000001000: n2873 = n2872;
      48'b000000000000000000000000000000000000000000000100: n2873 = di;
      48'b000000000000000000000000000000000000000000000010: n2873 = n2872;
      48'b000000000000000000000000000000000000000000000001: n2873 = n2872;
      default: n2873 = n2872;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1285:33 */
  assign n2874 = {n2873, n2871, n2869, n2867, n2865, n2863, n2861, n2859, n2857, n2855, n2853, n2851, n2849, n2847, n2845, n2843, n2841, n2839, n2837, n2835, n2833, n2831, n2829, n2827, n2825, n2823, n2821, n2819, n2817, n2815, n2813, n2811, n2809, n2807, n2805, n2803, n2801, n2799, n2797, n2795, n2793, n2791, n2789, n2787, n2785, n2783, n2781, n2779};
  /*# build/core_local_sources/CX4_compat.vhd:1285:33 */
  assign n2875 = n2679 ? n2874 : gpr;
  /*# build/core_local_sources/CX4_compat.vhd:1339:42 */
  assign n2877 = inst == 5'b10001;
  /*# build/core_local_sources/CX4_compat.vhd:1339:55 */
  assign n2878 = ir[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1339:59 */
  assign n2879 = ~n2878;
  /*# build/core_local_sources/CX4_compat.vhd:1339:49 */
  assign n2880 = n2879 & n2877;
  /*# build/core_local_sources/CX4_compat.vhd:1339:71 */
  assign n2881 = ir[6:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1339:84 */
  assign n2883 = n2881 == 3'b110;
  /*# build/core_local_sources/CX4_compat.vhd:1339:65 */
  assign n2884 = n2883 & n2880;
  /*# build/core_local_sources/CX4_compat.vhd:1339:101 */
  assign n2886 = inst == 5'b10010;
  /*# build/core_local_sources/CX4_compat.vhd:1339:93 */
  assign n2887 = n2884 | n2886;
  /*# build/core_local_sources/CX4_compat.vhd:1340:67 */
  assign n2888 = ir[3:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:45 */
  assign n2891 = 4'b1111 - n2888;
  /*# build/core_local_sources/CX4_compat.vhd:1338:25 */
  assign n2894 = n2895 ? n3693 : gpr;
  /*# build/core_local_sources/CX4_compat.vhd:1338:25 */
  assign n2895 = n2887 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1284:25 */
  assign n2896 = n2675 ? n2875 : n2894;
  /*# build/core_local_sources/CX4_compat.vhd:1349:34 */
  assign n2903 = ram_sel & dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:1350:56 */
  assign n2904 = dma_dst_addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1351:25 */
  assign n2905 = ir[10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1351:30 */
  assign n2906 = ~n2905;
  /*# build/core_local_sources/CX4_compat.vhd:1352:45 */
  assign n2907 = a[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1354:88 */
  assign n2908 = ir[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1354:75 */
  assign n2909 = {4'b0, n2908};  // uext
  /*# build/core_local_sources/CX4_compat.vhd:1354:75 */
  assign n2910 = dpr + n2909;
  /*# build/core_local_sources/CX4_compat.vhd:1351:17 */
  assign n2911 = n2906 ? n2907 : n2910;
  /*# build/core_local_sources/CX4_compat.vhd:1349:17 */
  assign n2912 = n2903 ? n2904 : n2911;
  /*# build/core_local_sources/CX4_compat.vhd:1357:34 */
  assign n2913 = ram_sel & dma_run;
  /*# build/core_local_sources/CX4_compat.vhd:1360:32 */
  assign n2914 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1361:69 */
  assign n2915 = ramb[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1361:33 */
  assign n2917 = n2914 == 2'b00;
  /*# build/core_local_sources/CX4_compat.vhd:1362:69 */
  assign n2918 = ramb[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1362:33 */
  assign n2920 = n2914 == 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:1363:69 */
  assign n2921 = ramb[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1360:25 */
  assign n2922 = {n2920, n2917};
  /*# build/core_local_sources/CX4_compat.vhd:1360:25 */
  always @*
    case (n2922)
      2'b10: n2923 = n2918;
      2'b01: n2923 = n2915;
      default: n2923 = n2921;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1357:17 */
  assign n2924 = n2913 ? dma_dat : n2923;
  /*# build/core_local_sources/CX4_compat.vhd:1370:26 */
  assign n2928 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:1374:41 */
  assign n2931 = inst == 5'b01010;
  /*# build/core_local_sources/CX4_compat.vhd:1375:48 */
  assign n2932 = ir[9:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1376:49 */
  assign n2934 = n2932 == 2'b00;
  /*# build/core_local_sources/CX4_compat.vhd:1377:49 */
  assign n2936 = n2932 == 2'b01;
  /*# build/core_local_sources/CX4_compat.vhd:1378:49 */
  assign n2938 = n2932 == 2'b10;
  /*# build/core_local_sources/CX4_compat.vhd:1375:41 */
  assign n2939 = {n2938, n2936, n2934};
  /*# build/core_local_sources/CX4_compat.vhd:100:22 */
  assign n2940 = ramb[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1375:41 */
  always @*
    case (n2939)
      3'b100: n2941 = n2940;
      3'b010: n2941 = n2940;
      3'b001: n2941 = data_ram_q_a;
      default: n2941 = n2940;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:100:22 */
  assign n2942 = ramb[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1375:41 */
  always @*
    case (n2939)
      3'b100: n2943 = n2942;
      3'b010: n2943 = data_ram_q_a;
      3'b001: n2943 = n2942;
      default: n2943 = n2942;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:100:22 */
  assign n2944 = ramb[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1375:41 */
  always @*
    case (n2939)
      3'b100: n2945 = data_ram_q_a;
      3'b010: n2945 = n2944;
      3'b001: n2945 = n2944;
      default: n2945 = n2944;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1381:44 */
  assign n2947 = inst == 5'b10001;
  /*# build/core_local_sources/CX4_compat.vhd:1381:57 */
  assign n2948 = ir[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1381:61 */
  assign n2949 = ~n2948;
  /*# build/core_local_sources/CX4_compat.vhd:1381:51 */
  assign n2950 = n2949 & n2947;
  /*# build/core_local_sources/CX4_compat.vhd:1381:73 */
  assign n2951 = ir[6:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1381:86 */
  assign n2953 = n2951 == 7'b0001100;
  /*# build/core_local_sources/CX4_compat.vhd:1381:67 */
  assign n2954 = n2953 & n2950;
  /*# build/core_local_sources/CX4_compat.vhd:1383:44 */
  assign n2956 = inst == 5'b10011;
  /*# build/core_local_sources/CX4_compat.vhd:1383:33 */
  assign n2958 = n2956 ? 24'b000000000000000000000000 : ramb;
  /*# build/core_local_sources/CX4_compat.vhd:1381:33 */
  assign n2959 = n2954 ? a : n2958;
  /*# build/core_local_sources/CX4_compat.vhd:1374:33 */
  assign n2960 = {n2945, n2943, n2941};
  /*# build/core_local_sources/CX4_compat.vhd:1374:33 */
  assign n2961 = n2931 ? n2960 : n2959;
  /*# build/core_local_sources/CX4_compat.vhd:1373:25 */
  assign n2962 = cpu_en ? n2961 : ramb;
  /*# build/core_local_sources/CX4_compat.vhd:1388:42 */
  assign n2963 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1389:41 */
  assign n2965 = n2963 == 8'b00110111;
  /*# build/core_local_sources/CX4_compat.vhd:1390:41 */
  assign n2967 = n2963 == 8'b00111000;
  /*# build/core_local_sources/CX4_compat.vhd:1391:41 */
  assign n2969 = n2963 == 8'b00111001;
  /*# build/core_local_sources/CX4_compat.vhd:1388:33 */
  assign n2970 = {n2969, n2967, n2965};
  /*# build/core_local_sources/CX4_compat.vhd:100:22 */
  assign n2971 = n2962[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1388:33 */
  always @*
    case (n2970)
      3'b100: n2972 = n2971;
      3'b010: n2972 = n2971;
      3'b001: n2972 = di;
      default: n2972 = n2971;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:100:22 */
  assign n2973 = n2962[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1388:33 */
  always @*
    case (n2970)
      3'b100: n2974 = n2973;
      3'b010: n2974 = di;
      3'b001: n2974 = n2973;
      default: n2974 = n2973;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:100:22 */
  assign n2975 = n2962[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1388:33 */
  always @*
    case (n2970)
      3'b100: n2976 = di;
      3'b010: n2976 = n2975;
      3'b001: n2976 = n2975;
      default: n2976 = n2975;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1387:25 */
  assign n2977 = {n2976, n2974, n2972};
  /*# build/core_local_sources/CX4_compat.vhd:1387:25 */
  assign n2978 = ss_wr ? n2977 : n2962;
  /*# build/core_local_sources/CX4_compat.vhd:1400:22 */
  assign n2985 = ir[10]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1400:27 */
  assign n2986 = ~n2985;
  /*# build/core_local_sources/CX4_compat.vhd:1401:43 */
  assign n2987 = a[9:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1403:44 */
  assign n2988 = ir[9:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1400:17 */
  assign n2989 = n2986 ? n2987 : n2988;
  /*# build/core_local_sources/CX4_compat.vhd:1406:26 */
  assign n2990 = ~rst_n;
  /*# build/core_local_sources/CX4_compat.vhd:1410:41 */
  assign n2993 = inst == 5'b01001;
  /*# build/core_local_sources/CX4_compat.vhd:1409:25 */
  assign n2994 = n2995 ? data_rom_q : romb;
  /*# build/core_local_sources/CX4_compat.vhd:1409:25 */
  assign n2995 = n2993 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1415:42 */
  assign n2996 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1416:41 */
  assign n2998 = n2996 == 8'b00110100;
  /*# build/core_local_sources/CX4_compat.vhd:1417:41 */
  assign n3000 = n2996 == 8'b00110101;
  /*# build/core_local_sources/CX4_compat.vhd:1418:41 */
  assign n3002 = n2996 == 8'b00110110;
  /*# build/core_local_sources/CX4_compat.vhd:1415:33 */
  assign n3003 = {n3002, n3000, n2998};
  /*# build/core_local_sources/CX4_compat.vhd:100:16 */
  assign n3004 = n2994[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1415:33 */
  always @*
    case (n3003)
      3'b100: n3005 = n3004;
      3'b010: n3005 = n3004;
      3'b001: n3005 = di;
      default: n3005 = n3004;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:100:16 */
  assign n3006 = n2994[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1415:33 */
  always @*
    case (n3003)
      3'b100: n3007 = n3006;
      3'b010: n3007 = di;
      3'b001: n3007 = n3006;
      default: n3007 = n3006;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:100:16 */
  assign n3008 = n2994[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1415:33 */
  always @*
    case (n3003)
      3'b100: n3009 = di;
      3'b010: n3009 = n3008;
      3'b001: n3009 = n3008;
      default: n3009 = n3008;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1414:25 */
  assign n3010 = {n3009, n3007, n3005};
  /*# build/core_local_sources/CX4_compat.vhd:1414:25 */
  assign n3011 = ss_wr ? n3010 : n2994;
  /*# build/core_local_sources/CX4_compat.vhd:1425:9 */
  cx4_data_rom data_rom (
    .clock(n3016),
    .address(data_rom_addr),
    .q(data_rom_q));
  /*# build/core_local_sources/CX4_compat.vhd:1427:36 */
  assign n3016 = ~clk;
  /*# build/core_local_sources/CX4_compat.vhd:1432:58 */
  assign n3020 = inst == 5'b10000;
  /*# build/core_local_sources/CX4_compat.vhd:1432:49 */
  assign n3021 = n3020 & cpu_en;
  /*# build/core_local_sources/CX4_compat.vhd:1432:82 */
  assign n3022 = dma_run & en;
  /*# build/core_local_sources/CX4_compat.vhd:1432:100 */
  assign n3023 = ram_sel & n3022;
  /*# build/core_local_sources/CX4_compat.vhd:1432:118 */
  assign n3024 = dma_state & n3023;
  /*# build/core_local_sources/CX4_compat.vhd:1432:69 */
  assign n3025 = n3021 | n3024;
  /*# build/core_local_sources/CX4_compat.vhd:1432:30 */
  assign n3026 = n3025 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:1435:32 */
  assign n3028 = addr[11:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1437:50 */
  assign n3030 = ramio_wr & enable;
  /*# build/core_local_sources/CX4_compat.vhd:1437:81 */
  assign n3031 = ~cpu_run;
  /*# build/core_local_sources/CX4_compat.vhd:1437:69 */
  assign n3032 = n3031 & n3030;
  /*# build/core_local_sources/CX4_compat.vhd:1437:32 */
  assign n3033 = n3032 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:1438:9 */
  sn24_cx_dpram_difclk_Bcandidate_12_8_12_8 data_ram (
    .clock0(n3035),
    .clock1(clk),
    .address_a(data_ram_addr_a),
    .data_a(data_ram_di_a),
    .enable_a(1'b1),
    .wren_a(data_ram_we_a),
    .cs_a(1'b1),
    .address_b(data_ram_addr_b),
    .data_b(data_ram_di_b),
    .enable_b(1'b1),
    .wren_b(data_ram_we_b),
    .cs_b(1'b1),
    .q_a(data_ram_q_a),
    .q_b(data_ram_q_b));
  /*# build/core_local_sources/CX4_compat.vhd:1440:36 */
  assign n3035 = ~clk;
  /*# build/core_local_sources/CX4_compat.vhd:1458:40 */
  assign n3045 = addr[7:4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1458:53 */
  assign n3047 = n3045 == 4'b0001;
  /*# build/core_local_sources/CX4_compat.vhd:1459:48 */
  assign n3048 = addr[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1459:52 */
  assign n3049 = ~n3048;
  /*# build/core_local_sources/CX4_compat.vhd:1459:106 */
  assign n3050 = addr[3:1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1459:82 */
  assign n3053 = 3'b111 - n3050;
  /*# build/core_local_sources/CX4_compat.vhd:1460:118 */
  assign n3056 = addr[3:1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1460:94 */
  assign n3059 = 3'b111 - n3056;
  /*# build/core_local_sources/CX4_compat.vhd:1460:82 */
  assign n3063 = {7'b0000000, n3700};
  /*# build/core_local_sources/CX4_compat.vhd:1459:41 */
  assign n3064 = n3049 ? n3695 : n3063;
  /*# build/core_local_sources/CX4_compat.vhd:1463:42 */
  assign n3065 = addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1464:65 */
  assign n3066 = a[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1464:41 */
  assign n3068 = n3065 == 8'b00000000;
  /*# build/core_local_sources/CX4_compat.vhd:1465:65 */
  assign n3069 = a[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1465:41 */
  assign n3071 = n3065 == 8'b00000001;
  /*# build/core_local_sources/CX4_compat.vhd:1466:65 */
  assign n3072 = a[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1466:41 */
  assign n3074 = n3065 == 8'b00000010;
  /*# build/core_local_sources/CX4_compat.vhd:1467:69 */
  assign n3075 = {bank, cache_run};
  /*# build/core_local_sources/CX4_compat.vhd:1467:81 */
  assign n3076 = {n3075, dma_run};
  /*# build/core_local_sources/CX4_compat.vhd:1467:91 */
  assign n3077 = {n3076, cpu_run};
  /*# build/core_local_sources/CX4_compat.vhd:1467:101 */
  assign n3078 = {n3077, flags};
  /*# build/core_local_sources/CX4_compat.vhd:1467:41 */
  assign n3080 = n3065 == 8'b00000011;
  /*# build/core_local_sources/CX4_compat.vhd:1468:41 */
  assign n3082 = n3065 == 8'b00000100;
  /*# build/core_local_sources/CX4_compat.vhd:1469:75 */
  assign n3083 = {cache_bank, page_sel};
  /*# build/core_local_sources/CX4_compat.vhd:1469:86 */
  assign n3084 = {n3083, sram_wr};
  /*# build/core_local_sources/CX4_compat.vhd:1469:96 */
  assign n3085 = {n3084, sram_access};
  /*# build/core_local_sources/CX4_compat.vhd:1469:110 */
  assign n3086 = {n3085, rom_access};
  /*# build/core_local_sources/CX4_compat.vhd:1469:123 */
  assign n3087 = {n3086, irq_en};
  /*# build/core_local_sources/CX4_compat.vhd:1469:132 */
  assign n3088 = {n3087, irq_flag};
  /*# build/core_local_sources/CX4_compat.vhd:1469:143 */
  assign n3089 = {n3088, irq};
  /*# build/core_local_sources/CX4_compat.vhd:1469:41 */
  assign n3091 = n3065 == 8'b00000101;
  /*# build/core_local_sources/CX4_compat.vhd:1470:68 */
  assign n3094 = {1'b0, extra_cycles};
  /*# build/core_local_sources/CX4_compat.vhd:1470:117 */
  assign n3095 = {n3094, page_lock};
  /*# build/core_local_sources/CX4_compat.vhd:1470:129 */
  assign n3096 = {n3095, sp};
  /*# build/core_local_sources/CX4_compat.vhd:1470:41 */
  assign n3098 = n3065 == 8'b00000110;
  /*# build/core_local_sources/CX4_compat.vhd:1471:72 */
  assign n3100 = {5'b00000, bus_access_cnt};
  /*# build/core_local_sources/CX4_compat.vhd:1471:41 */
  assign n3102 = n3065 == 8'b00000111;
  /*# build/core_local_sources/CX4_compat.vhd:1472:71 */
  assign n3103 = dma_dst[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1472:41 */
  assign n3105 = n3065 == 8'b00001000;
  /*# build/core_local_sources/CX4_compat.vhd:1473:41 */
  assign n3107 = n3065 == 8'b00001001;
  /*# build/core_local_sources/CX4_compat.vhd:1474:67 */
  assign n3108 = dpr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1474:41 */
  assign n3110 = n3065 == 8'b00001010;
  /*# build/core_local_sources/CX4_compat.vhd:1475:76 */
  assign n3111 = dpr[11:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1475:71 */
  assign n3113 = {4'b0000, n3111};
  /*# build/core_local_sources/CX4_compat.vhd:1475:41 */
  assign n3115 = n3065 == 8'b00001011;
  /*# build/core_local_sources/CX4_compat.vhd:1476:65 */
  assign n3116 = p[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1476:41 */
  assign n3118 = n3065 == 8'b00001100;
  /*# build/core_local_sources/CX4_compat.vhd:1477:71 */
  assign n3119 = p[14:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1477:68 */
  assign n3121 = {1'b0, n3119};
  /*# build/core_local_sources/CX4_compat.vhd:1477:41 */
  assign n3123 = n3065 == 8'b00001101;
  /*# build/core_local_sources/CX4_compat.vhd:1478:77 */
  assign n3124 = cache_page[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1478:41 */
  assign n3126 = n3065 == 8'b00001110;
  /*# build/core_local_sources/CX4_compat.vhd:1479:77 */
  assign n3127 = cache_page[31:24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1479:41 */
  assign n3129 = n3065 == 8'b00001111;
  /*# build/core_local_sources/CX4_compat.vhd:1480:77 */
  assign n3130 = cache_page[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1480:41 */
  assign n3132 = n3065 == 8'b00100000;
  /*# build/core_local_sources/CX4_compat.vhd:1481:77 */
  assign n3133 = cache_page[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1481:41 */
  assign n3135 = n3065 == 8'b00100001;
  /*# build/core_local_sources/CX4_compat.vhd:1482:68 */
  assign n3136 = macl[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1482:41 */
  assign n3138 = n3065 == 8'b00100010;
  /*# build/core_local_sources/CX4_compat.vhd:1483:68 */
  assign n3139 = macl[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1483:41 */
  assign n3141 = n3065 == 8'b00100011;
  /*# build/core_local_sources/CX4_compat.vhd:1484:68 */
  assign n3142 = macl[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1484:41 */
  assign n3144 = n3065 == 8'b00100100;
  /*# build/core_local_sources/CX4_compat.vhd:1485:68 */
  assign n3145 = mach[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1485:41 */
  assign n3147 = n3065 == 8'b00100101;
  /*# build/core_local_sources/CX4_compat.vhd:1486:68 */
  assign n3148 = mach[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1486:41 */
  assign n3150 = n3065 == 8'b00100110;
  /*# build/core_local_sources/CX4_compat.vhd:1487:68 */
  assign n3151 = mach[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1487:41 */
  assign n3153 = n3065 == 8'b00100111;
  /*# build/core_local_sources/CX4_compat.vhd:1488:85 */
  assign n3154 = mula[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1488:41 */
  assign n3156 = n3065 == 8'b00101000;
  /*# build/core_local_sources/CX4_compat.vhd:1489:85 */
  assign n3157 = mula[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1489:41 */
  assign n3159 = n3065 == 8'b00101001;
  /*# build/core_local_sources/CX4_compat.vhd:1490:85 */
  assign n3160 = mula[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1490:41 */
  assign n3162 = n3065 == 8'b00101010;
  /*# build/core_local_sources/CX4_compat.vhd:1491:85 */
  assign n3163 = mulb[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1491:41 */
  assign n3165 = n3065 == 8'b00101011;
  /*# build/core_local_sources/CX4_compat.vhd:1492:85 */
  assign n3166 = mulb[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1492:41 */
  assign n3168 = n3065 == 8'b00101100;
  /*# build/core_local_sources/CX4_compat.vhd:1493:85 */
  assign n3169 = mulb[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1493:41 */
  assign n3171 = n3065 == 8'b00101101;
  /*# build/core_local_sources/CX4_compat.vhd:1494:67 */
  assign n3172 = mar[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1494:41 */
  assign n3174 = n3065 == 8'b00101110;
  /*# build/core_local_sources/CX4_compat.vhd:1495:67 */
  assign n3175 = mar[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1495:41 */
  assign n3177 = n3065 == 8'b00101111;
  /*# build/core_local_sources/CX4_compat.vhd:1496:67 */
  assign n3178 = mar[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1496:41 */
  assign n3180 = n3065 == 8'b00110000;
  /*# build/core_local_sources/CX4_compat.vhd:1497:76 */
  assign n3181 = ext_bus_addr[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1497:41 */
  assign n3183 = n3065 == 8'b00110001;
  /*# build/core_local_sources/CX4_compat.vhd:1498:76 */
  assign n3184 = ext_bus_addr[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1498:41 */
  assign n3186 = n3065 == 8'b00110010;
  /*# build/core_local_sources/CX4_compat.vhd:1499:76 */
  assign n3187 = ext_bus_addr[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1499:41 */
  assign n3189 = n3065 == 8'b00110011;
  /*# build/core_local_sources/CX4_compat.vhd:1500:68 */
  assign n3190 = romb[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1500:41 */
  assign n3192 = n3065 == 8'b00110100;
  /*# build/core_local_sources/CX4_compat.vhd:1501:68 */
  assign n3193 = romb[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1501:41 */
  assign n3195 = n3065 == 8'b00110101;
  /*# build/core_local_sources/CX4_compat.vhd:1502:68 */
  assign n3196 = romb[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1502:41 */
  assign n3198 = n3065 == 8'b00110110;
  /*# build/core_local_sources/CX4_compat.vhd:1503:68 */
  assign n3199 = ramb[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1503:41 */
  assign n3201 = n3065 == 8'b00110111;
  /*# build/core_local_sources/CX4_compat.vhd:1504:68 */
  assign n3202 = ramb[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1504:41 */
  assign n3204 = n3065 == 8'b00111000;
  /*# build/core_local_sources/CX4_compat.vhd:1505:68 */
  assign n3205 = ramb[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1505:41 */
  assign n3207 = n3065 == 8'b00111001;
  /*# build/core_local_sources/CX4_compat.vhd:1463:33 */
  assign n3208 = {n3207, n3204, n3201, n3198, n3195, n3192, n3189, n3186, n3183, n3180, n3177, n3174, n3171, n3168, n3165, n3162, n3159, n3156, n3153, n3150, n3147, n3144, n3141, n3138, n3135, n3132, n3129, n3126, n3123, n3118, n3115, n3110, n3107, n3105, n3102, n3098, n3091, n3082, n3080, n3074, n3071, n3068};
  /*# build/core_local_sources/CX4_compat.vhd:1463:33 */
  always @*
    case (n3208)
      42'b100000000000000000000000000000000000000000: n3210 = n3205;
      42'b010000000000000000000000000000000000000000: n3210 = n3202;
      42'b001000000000000000000000000000000000000000: n3210 = n3199;
      42'b000100000000000000000000000000000000000000: n3210 = n3196;
      42'b000010000000000000000000000000000000000000: n3210 = n3193;
      42'b000001000000000000000000000000000000000000: n3210 = n3190;
      42'b000000100000000000000000000000000000000000: n3210 = n3187;
      42'b000000010000000000000000000000000000000000: n3210 = n3184;
      42'b000000001000000000000000000000000000000000: n3210 = n3181;
      42'b000000000100000000000000000000000000000000: n3210 = n3178;
      42'b000000000010000000000000000000000000000000: n3210 = n3175;
      42'b000000000001000000000000000000000000000000: n3210 = n3172;
      42'b000000000000100000000000000000000000000000: n3210 = n3169;
      42'b000000000000010000000000000000000000000000: n3210 = n3166;
      42'b000000000000001000000000000000000000000000: n3210 = n3163;
      42'b000000000000000100000000000000000000000000: n3210 = n3160;
      42'b000000000000000010000000000000000000000000: n3210 = n3157;
      42'b000000000000000001000000000000000000000000: n3210 = n3154;
      42'b000000000000000000100000000000000000000000: n3210 = n3151;
      42'b000000000000000000010000000000000000000000: n3210 = n3148;
      42'b000000000000000000001000000000000000000000: n3210 = n3145;
      42'b000000000000000000000100000000000000000000: n3210 = n3142;
      42'b000000000000000000000010000000000000000000: n3210 = n3139;
      42'b000000000000000000000001000000000000000000: n3210 = n3136;
      42'b000000000000000000000000100000000000000000: n3210 = n3133;
      42'b000000000000000000000000010000000000000000: n3210 = n3130;
      42'b000000000000000000000000001000000000000000: n3210 = n3127;
      42'b000000000000000000000000000100000000000000: n3210 = n3124;
      42'b000000000000000000000000000010000000000000: n3210 = n3121;
      42'b000000000000000000000000000001000000000000: n3210 = n3116;
      42'b000000000000000000000000000000100000000000: n3210 = n3113;
      42'b000000000000000000000000000000010000000000: n3210 = n3108;
      42'b000000000000000000000000000000001000000000: n3210 = mbr;
      42'b000000000000000000000000000000000100000000: n3210 = n3103;
      42'b000000000000000000000000000000000010000000: n3210 = n3100;
      42'b000000000000000000000000000000000001000000: n3210 = n3096;
      42'b000000000000000000000000000000000000100000: n3210 = n3089;
      42'b000000000000000000000000000000000000010000: n3210 = pc;
      42'b000000000000000000000000000000000000001000: n3210 = n3078;
      42'b000000000000000000000000000000000000000100: n3210 = n3072;
      42'b000000000000000000000000000000000000000010: n3210 = n3069;
      42'b000000000000000000000000000000000000000001: n3210 = n3066;
      default: n3210 = 8'b00000000;
    endcase
  /*# build/core_local_sources/CX4_compat.vhd:1458:33 */
  assign n3211 = n3047 ? n3064 : n3210;
  /*# build/core_local_sources/CX4_compat.vhd:1512:31 */
  assign n3214 = {bank, pc};
  /*# build/core_local_sources/CX4_compat.vhd:1513:37 */
  assign n3215 = {cache_bank, cache_addr};
  /*# build/core_local_sources/CX4_compat.vhd:1514:46 */
  assign n3217 = en & cache_run;
  /*# build/core_local_sources/CX4_compat.vhd:1514:78 */
  assign n3218 = cache_wait_cnt == ws1;
  /*# build/core_local_sources/CX4_compat.vhd:1514:59 */
  assign n3219 = n3218 & n3217;
  /*# build/core_local_sources/CX4_compat.vhd:1514:25 */
  assign n3220 = n3219 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4_compat.vhd:1518:35 */
  assign n3222 = ss_cache_a[9:1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1518:48 */
  assign n3223 = ss_busy ? n3222 : cache_addr_rd;
  /*# build/core_local_sources/CX4_compat.vhd:1519:35 */
  assign n3224 = ss_cache_a[9:1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1519:48 */
  assign n3225 = ss_busy ? n3224 : n3226;
  /*# build/core_local_sources/CX4_compat.vhd:1519:85 */
  assign n3226 = cache_addr_wr[9:1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1520:48 */
  assign n3227 = ss_busy ? ss_cache_di : cache_di;
  /*# build/core_local_sources/CX4_compat.vhd:1521:56 */
  assign n3228 = ss_cache_a[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1521:42 */
  assign n3229 = ~n3228;
  /*# build/core_local_sources/CX4_compat.vhd:1521:38 */
  assign n3230 = ss_cache_wr & n3229;
  /*# build/core_local_sources/CX4_compat.vhd:1521:61 */
  assign n3231 = ss_busy ? n3230 : n3234;
  /*# build/core_local_sources/CX4_compat.vhd:1522:59 */
  assign n3232 = cache_addr_wr[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1522:42 */
  assign n3233 = ~n3232;
  /*# build/core_local_sources/CX4_compat.vhd:1522:38 */
  assign n3234 = cache_we & n3233;
  /*# build/core_local_sources/CX4_compat.vhd:1523:52 */
  assign n3235 = ss_cache_a[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1523:38 */
  assign n3236 = ss_cache_wr & n3235;
  /*# build/core_local_sources/CX4_compat.vhd:1523:61 */
  assign n3237 = ss_busy ? n3236 : n3239;
  /*# build/core_local_sources/CX4_compat.vhd:1524:55 */
  assign n3238 = cache_addr_wr[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1524:38 */
  assign n3239 = cache_we & n3238;
  /*# build/core_local_sources/CX4_compat.vhd:1525:50 */
  assign n3240 = ss_cache_a[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1525:35 */
  assign n3241 = n3240 ? cache_q_h : cache_q_l;
  /*# build/core_local_sources/CX4_compat.vhd:1527:9 */
  sn24_cx_cx4cache_Bcandidate cachel (
    .clock(clk),
    .data(cache_wdata),
    .rdaddress(cache_rdaddr),
    .wraddress(cache_wraddr),
    .wren(cachel_we),
    .q(cache_q_l));
  /*# build/core_local_sources/CX4_compat.vhd:1537:9 */
  sn24_cx_cx4cache_Bcandidate cacheh (
    .clock(clk),
    .data(cache_wdata),
    .rdaddress(cache_rdaddr),
    .wraddress(cache_wraddr),
    .wren(cacheh_we),
    .q(cache_q_h));
  /*# build/core_local_sources/CX4_compat.vhd:529:17 */
  always @(posedge clk or posedge n814)
    if (n814)
      n3247 <= 1'b1;
    else
      n3247 <= n831;
  /*# build/core_local_sources/CX4_compat.vhd:1457:17 */
  always @(posedge clk)
    n3248 <= n3211;
  /*# build/core_local_sources/CX4_compat.vhd:963:17 */
  always @(posedge clk or posedge n1954)
    if (n1954)
      n3249 <= 24'b000000000000000000000000;
    else
      n3249 <= n2011;
  /*# build/core_local_sources/CX4_compat.vhd:879:17 */
  always @(posedge clk or posedge n1799)
    if (n1799)
      n3250 <= 4'b0000;
    else
      n3250 <= n1849;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  always @(posedge clk or posedge n2350)
    if (n2350)
      n3251 <= 8'b00000000;
    else
      n3251 <= n2602;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  always @(posedge clk or posedge n2350)
    if (n2350)
      n3252 <= 1'b0;
    else
      n3252 <= n2603;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  always @(posedge clk or posedge n2350)
    if (n2350)
      n3253 <= 72'b000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n3253 <= n2596;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  always @(posedge clk or posedge n2350)
    if (n2350)
      n3254 <= 3'b000;
    else
      n3254 <= n2605;
  /*# build/core_local_sources/CX4_compat.vhd:1283:17 */
  always @(posedge clk or posedge n2672)
    if (n2672)
      n3255 <= 384'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n3255 <= n2896;
  /*# build/core_local_sources/CX4_compat.vhd:922:17 */
  always @(posedge clk or posedge n1857)
    if (n1857)
      n3256 <= 24'b000000000000000000000000;
    else
      n3256 <= n1930;
  /*# build/core_local_sources/CX4_compat.vhd:922:17 */
  always @(posedge clk or posedge n1857)
    if (n1857)
      n3257 <= 24'b000000000000000000000000;
    else
      n3257 <= n1932;
  /*# build/core_local_sources/CX4_compat.vhd:1000:17 */
  always @(posedge clk or posedge n2018)
    if (n2018)
      n3258 <= 24'b000000000000000000000000;
    else
      n3258 <= n2203;
  /*# build/core_local_sources/CX4_compat.vhd:1000:17 */
  always @(posedge clk or posedge n2018)
    if (n2018)
      n3259 <= 8'b00000000;
    else
      n3259 <= n2204;
  /*# build/core_local_sources/CX4_compat.vhd:1408:17 */
  always @(posedge clk or posedge n2990)
    if (n2990)
      n3260 <= 24'b000000000000000000000000;
    else
      n3260 <= n3011;
  /*# build/core_local_sources/CX4_compat.vhd:1372:17 */
  always @(posedge clk or posedge n2928)
    if (n2928)
      n3261 <= 24'b000000000000000000000000;
    else
      n3261 <= n2978;
  /*# build/core_local_sources/CX4_compat.vhd:1263:17 */
  always @(posedge clk or posedge n2639)
    if (n2639)
      n3262 <= 12'b000000000000;
    else
      n3262 <= n2665;
  /*# build/core_local_sources/CX4_compat.vhd:1077:17 */
  always @(posedge clk or posedge n2235)
    if (n2235)
      n3263 <= 15'b111111111111111;
    else
      n3263 <= n2285;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3264 = n304 ? n273 : dma_src;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3265 <= 24'b000000000000000000000000;
    else
      n3265 <= n3264;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3266 <= 24'b000000000000000000000000;
    else
      n3266 <= n340;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3267 = n306 ? n277 : dma_len;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3268 <= 16'b0000000000000000;
    else
      n3268 <= n3267;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3269 = n307 ? n279 : rom_base;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3270 <= 24'b000000000000000000000000;
    else
      n3270 <= n3269;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3271 = n308 ? n281 : rom_page;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3272 <= 15'b000000000000000;
    else
      n3272 <= n3271;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3273 = n309 ? n283 : vec_mem;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3274 <= 256'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n3274 <= n3273;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3275 <= 1'b0;
    else
      n3275 <= n336;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3276 <= 2'b00;
    else
      n3276 <= n337;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3277 = n312 ? n286 : ws1;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3278 <= 3'b011;
    else
      n3278 <= n3277;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3279 = n313 ? n287 : ws2;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3280 <= 3'b011;
    else
      n3280 <= n3279;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3281 = n314 ? n288 : rom_mode;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3282 <= 1'b0;
    else
      n3282 <= n3281;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  assign n3283 = n315 ? n289 : suspend;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3284 <= 1'b0;
    else
      n3284 <= n3283;
  /*# build/core_local_sources/CX4_compat.vhd:226:17 */
  always @(posedge clk or posedge n156)
    if (n156)
      n3285 <= 1'b0;
    else
      n3285 <= n338;
  /*# build/core_local_sources/CX4_compat.vhd:922:17 */
  always @(posedge clk or posedge n1857)
    if (n1857)
      n3286 <= 24'b000000000000000000000000;
    else
      n3286 <= n1934;
  /*# build/core_local_sources/CX4_compat.vhd:922:17 */
  always @(posedge clk or posedge n1857)
    if (n1857)
      n3287 <= 24'b000000000000000000000000;
    else
      n3287 <= n1936;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  always @(posedge clk or posedge n2350)
    if (n2350)
      n3288 <= 1'b0;
    else
      n3288 <= n2606;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  always @(posedge clk or posedge n843)
    if (n843)
      n3289 <= 1'b0;
    else
      n3289 <= n1044;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  always @(posedge clk or posedge n1068)
    if (n1068)
      n3290 <= 1'b0;
    else
      n3290 <= n1154;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  always @(posedge clk or posedge n2350)
    if (n2350)
      n3291 <= 1'b0;
    else
      n3291 <= n2607;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  always @(posedge clk or posedge n2350)
    if (n2350)
      n3292 <= 1'b0;
    else
      n3292 <= n2608;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  assign n3293 = enable ? n1007 : cache_wait_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  always @(posedge clk or posedge n843)
    if (n843)
      n3294 <= 3'b000;
    else
      n3294 <= n3293;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  assign n3295 = enable ? n1136 : dma_wait_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  always @(posedge clk or posedge n1068)
    if (n1068)
      n3296 <= 3'b000;
    else
      n3296 <= n3295;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  assign n3297 = enable ? n1008 : cache_addr;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  always @(posedge clk or posedge n843)
    if (n843)
      n3298 <= 9'b000000000;
    else
      n3298 <= n3297;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  always @(posedge clk or posedge n843)
    if (n843)
      n3299 <= 1'b0;
    else
      n3299 <= n1045;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  always @(posedge clk or posedge n843)
    if (n843)
      n3300 <= 32'b11111111111111111111111111111111;
    else
      n3300 <= n1047;
  /*# build/core_local_sources/CX4_compat.vhd:143:16 */
  assign n3301 = ~n843;
  /*# build/core_local_sources/CX4_compat.vhd:143:16 */
  assign n3302 = enable & n3301;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  assign n3303 = n3302 ? n1011 : cache_bus_addr;
  /*# build/core_local_sources/CX4_compat.vhd:555:17 */
  always @(posedge clk)
    n3304 <= n3303;
  /*# build/core_local_sources/CX4_compat.vhd:424:17 */
  assign n3305 = sysclkr_ce ? addr : snes_addr;
  /*# build/core_local_sources/CX4_compat.vhd:424:17 */
  always @(posedge clk)
    n3306 <= n3305;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  assign n3307 = enable ? n1137 : dma_dst_addr;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  always @(posedge clk or posedge n1068)
    if (n1068)
      n3308 <= 24'b000000000000000000000000;
    else
      n3308 <= n3307;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  assign n3309 = enable ? n1138 : dma_src_addr;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  always @(posedge clk or posedge n1068)
    if (n1068)
      n3310 <= 24'b000000000000000000000000;
    else
      n3310 <= n3309;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  assign n3311 = enable ? n1139 : dma_dat;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  always @(posedge clk or posedge n1068)
    if (n1068)
      n3312 <= 8'b00000000;
    else
      n3312 <= n3311;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  assign n3313 = enable ? n1140 : dma_state;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  always @(posedge clk or posedge n1068)
    if (n1068)
      n3314 <= 1'b0;
    else
      n3314 <= n3313;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  assign n3315 = enable ? n1141 : dma_cnt;
  /*# build/core_local_sources/CX4_compat.vhd:632:17 */
  always @(posedge clk or posedge n1068)
    if (n1068)
      n3316 <= 16'b0000000000000000;
    else
      n3316 <= n3315;
  /*# build/core_local_sources/CX4_compat.vhd:1000:17 */
  always @(posedge clk or posedge n2018)
    if (n2018)
      n3317 <= 1'b0;
    else
      n3317 <= n2205;
  /*# build/core_local_sources/CX4_compat.vhd:1000:17 */
  always @(posedge clk or posedge n2018)
    if (n2018)
      n3318 <= 1'b0;
    else
      n3318 <= n2206;
  /*# build/core_local_sources/CX4_compat.vhd:1000:17 */
  always @(posedge clk or posedge n2018)
    if (n2018)
      n3319 <= 1'b0;
    else
      n3319 <= n2207;
  /*# build/core_local_sources/CX4_compat.vhd:1000:17 */
  always @(posedge clk or posedge n2018)
    if (n2018)
      n3320 <= 3'b000;
    else
      n3320 <= n2208;
  /*# build/core_local_sources/CX4_compat.vhd:1000:17 */
  always @(posedge clk or posedge n2018)
    if (n2018)
      n3321 <= 24'b000000000000000000000000;
    else
      n3321 <= n2210;
  /*# build/core_local_sources/CX4_compat.vhd:154:16 */
  assign n3322 = ~n2350;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  assign n3323 = n3322 ? n2609 : extra_cycles;
  /*# build/core_local_sources/CX4_compat.vhd:1139:17 */
  always @(posedge clk)
    n3324 <= n3323;
  /*# build/core_local_sources/CX4_compat.vhd:529:17 */
  always @(posedge clk or posedge n814)
    if (n814)
      n3325 <= 2'b00;
    else
      n3325 <= n833;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3326 = n263[4]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3327 = ~n3326;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3328 = n263[3]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3329 = ~n3328;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3330 = n3327 & n3329;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3331 = n3327 & n3328;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3332 = n3326 & n3329;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3333 = n3326 & n3328;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3334 = n263[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3335 = ~n3334;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3336 = n3330 & n3335;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3337 = n3330 & n3334;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3338 = n3331 & n3335;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3339 = n3331 & n3334;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3340 = n3332 & n3335;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3341 = n3332 & n3334;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3342 = n3333 & n3335;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3343 = n3333 & n3334;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3344 = n263[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3345 = ~n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3346 = n3336 & n3345;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3347 = n3336 & n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3348 = n3337 & n3345;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3349 = n3337 & n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3350 = n3338 & n3345;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3351 = n3338 & n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3352 = n3339 & n3345;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3353 = n3339 & n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3354 = n3340 & n3345;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3355 = n3340 & n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3356 = n3341 & n3345;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3357 = n3341 & n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3358 = n3342 & n3345;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3359 = n3342 & n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3360 = n3343 & n3345;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3361 = n3343 & n3344;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3362 = n263[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3363 = ~n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3364 = n3346 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3365 = n3346 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3366 = n3347 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3367 = n3347 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3368 = n3348 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3369 = n3348 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3370 = n3349 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3371 = n3349 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3372 = n3350 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3373 = n3350 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3374 = n3351 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3375 = n3351 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3376 = n3352 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3377 = n3352 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3378 = n3353 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3379 = n3353 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3380 = n3354 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3381 = n3354 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3382 = n3355 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3383 = n3355 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3384 = n3356 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3385 = n3356 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3386 = n3357 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3387 = n3357 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3388 = n3358 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3389 = n3358 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3390 = n3359 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3391 = n3359 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3392 = n3360 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3393 = n3360 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3394 = n3361 & n3363;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3395 = n3361 & n3362;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3396 = vec_mem[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3397 = n3364 ? di : n3396;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3398 = vec_mem[15:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3399 = n3365 ? di : n3398;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3400 = vec_mem[23:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3401 = n3366 ? di : n3400;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3402 = vec_mem[31:24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3403 = n3367 ? di : n3402;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3404 = vec_mem[39:32]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3405 = n3368 ? di : n3404;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3406 = vec_mem[47:40]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3407 = n3369 ? di : n3406;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3408 = vec_mem[55:48]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3409 = n3370 ? di : n3408;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3410 = vec_mem[63:56]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3411 = n3371 ? di : n3410;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3412 = vec_mem[71:64]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3413 = n3372 ? di : n3412;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3414 = vec_mem[79:72]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3415 = n3373 ? di : n3414;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3416 = vec_mem[87:80]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3417 = n3374 ? di : n3416;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3418 = vec_mem[95:88]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3419 = n3375 ? di : n3418;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3420 = vec_mem[103:96]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3421 = n3376 ? di : n3420;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3422 = vec_mem[111:104]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3423 = n3377 ? di : n3422;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3424 = vec_mem[119:112]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3425 = n3378 ? di : n3424;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3426 = vec_mem[127:120]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3427 = n3379 ? di : n3426;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3428 = vec_mem[135:128]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3429 = n3380 ? di : n3428;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3430 = vec_mem[143:136]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3431 = n3381 ? di : n3430;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3432 = vec_mem[151:144]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3433 = n3382 ? di : n3432;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3434 = vec_mem[159:152]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3435 = n3383 ? di : n3434;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3436 = vec_mem[167:160]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3437 = n3384 ? di : n3436;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3438 = vec_mem[175:168]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3439 = n3385 ? di : n3438;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3440 = vec_mem[183:176]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3441 = n3386 ? di : n3440;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3442 = vec_mem[191:184]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3443 = n3387 ? di : n3442;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3444 = vec_mem[199:192]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3445 = n3388 ? di : n3444;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3446 = vec_mem[207:200]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3447 = n3389 ? di : n3446;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3448 = vec_mem[215:208]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3449 = n3390 ? di : n3448;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3450 = vec_mem[223:216]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3451 = n3391 ? di : n3450;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3452 = vec_mem[231:224]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3453 = n3392 ? di : n3452;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3454 = vec_mem[239:232]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3455 = n3393 ? di : n3454;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3456 = vec_mem[247:240]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3457 = n3394 ? di : n3456;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3458 = vec_mem[255:248]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3459 = n3395 ? di : n3458;
  /*# build/core_local_sources/CX4_compat.vhd:281:49 */
  assign n3460 = {n3459, n3457, n3455, n3453, n3451, n3449, n3447, n3445, n3443, n3441, n3439, n3437, n3435, n3433, n3431, n3429, n3427, n3425, n3423, n3421, n3419, n3417, n3415, n3413, n3411, n3409, n3407, n3405, n3403, n3401, n3399, n3397};
  /*# build/core_local_sources/CX4_compat.vhd:358:55 */
  assign n3461 = vec_mem[n483 * 8 +: 8]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:416:39 */
  assign n3462 = vec_mem[n659 * 8 +: 8]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3463 = n866; // extract
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3464 = ~n3463;
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3465 = cache_page[14:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3466 = n3464 ? rom_page : n3465;
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3467 = cache_page[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3468 = cache_page[30:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3469 = n3463 ? rom_page : n3468;
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3470 = cache_page[31]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:562:57 */
  assign n3471 = {n3470, n3469, n3467, n3466};
  /*# build/core_local_sources/CX4_compat.vhd:584:71 */
  assign n3472 = cache_page[n933 * 16 +: 16]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:584:90 */
  assign n3473 = n3472[14:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3474 = n952; // extract
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3475 = ~n3474;
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3476 = cache_page[14:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3477 = n3475 ? p : n3476;
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3478 = cache_page[15]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3479 = cache_page[30:16]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3480 = n3474 ? p : n3479;
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3481 = cache_page[31]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:587:65 */
  assign n3482 = {n3481, n3480, n3478, n3477};
  /*# build/core_local_sources/CX4_compat.vhd:841:66 */
  assign n3483 = a >> n1676;
  /*# build/core_local_sources/CX4_compat.vhd:841:66 */
  assign n3485 = 5'b11000 - n1675;
  /*# build/core_local_sources/CX4_compat.vhd:841:66 */
  assign n3486 = a << n3485;
  /*# build/core_local_sources/CX4_compat.vhd:841:66 */
  assign n3487 = n3483 | n3486;
  /*# build/core_local_sources/CX4_compat.vhd:843:66 */
  assign n3488 = a >> n1681;
  /*# build/core_local_sources/CX4_compat.vhd:843:66 */
  assign n3490 = 5'b11000 - n1680;
  /*# build/core_local_sources/CX4_compat.vhd:843:66 */
  assign n3491 = a << n3490;
  /*# build/core_local_sources/CX4_compat.vhd:843:66 */
  assign n3492 = n3488 | n3491;
  /*# build/core_local_sources/CX4_compat.vhd:974:50 */
  assign n3493 = gpr[n1985 * 24 +: 24]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:1028:68 */
  assign n3494 = gpr[n2066 * 24 +: 24]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:1082:66 */
  assign n3495 = gpr[n2243 * 24 +: 24]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:1082:103 */
  assign n3496 = n3495[14:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3497 = n2433[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3498 = ~n3497;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3499 = n2433[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3500 = ~n3499;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3501 = n3498 & n3500;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3502 = n3498 & n3499;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3503 = n3497 & n3500;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3504 = n3497 & n3499;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3505 = n2433[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3506 = ~n3505;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3507 = n3501 & n3506;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3508 = n3501 & n3505;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3509 = n3502 & n3506;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3510 = n3502 & n3505;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3511 = n3503 & n3506;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3512 = n3503 & n3505;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3513 = n3504 & n3506;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3514 = n3504 & n3505;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3515 = stack_ram[8:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3516 = n3507 ? n2435 : n3515;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3517 = stack_ram[17:9]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3518 = n3508 ? n2435 : n3517;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3519 = stack_ram[26:18]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3520 = n3509 ? n2435 : n3519;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3521 = stack_ram[35:27]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3522 = n3510 ? n2435 : n3521;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3523 = stack_ram[44:36]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3524 = n3511 ? n2435 : n3523;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3525 = stack_ram[53:45]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3526 = n3512 ? n2435 : n3525;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3527 = stack_ram[62:54]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3528 = n3513 ? n2435 : n3527;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3529 = stack_ram[71:63]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3530 = n3514 ? n2435 : n3529;
  /*# build/core_local_sources/CX4_compat.vhd:1177:57 */
  assign n3531 = {n3530, n3528, n3526, n3524, n3522, n3520, n3518, n3516};
  /*# build/core_local_sources/CX4_compat.vhd:1207:65 */
  assign n3532 = stack_ram[n2484 * 9 +: 9]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:1207:80 */
  assign n3533 = n3532[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1208:82 */
  assign n3534 = stack_ram[71:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1208:67 */
  assign n3536 = {8'bX, n3534};
  /*# build/core_local_sources/CX4_compat.vhd:1208:67 */
  assign n3537 = n3536[n2489 * 9 +: 9]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:1208:82 */
  assign n3538 = n3537[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3539 = n2554[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3540 = ~n3539;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3541 = n2554[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3542 = ~n3541;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3543 = n3540 & n3542;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3544 = n3540 & n3541;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3545 = n3539 & n3542;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3546 = n3539 & n3541;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3547 = n2554[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3548 = ~n3547;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3549 = n3543 & n3548;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3550 = n3543 & n3547;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3551 = n3544 & n3548;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3552 = n3544 & n3547;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3553 = n3545 & n3548;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3554 = n3545 & n3547;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3555 = n3546 & n3548;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3556 = n3546 & n3547;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3557 = n2539[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3558 = n3549 ? di : n3557;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3559 = n2539[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3560 = n2539[16:9]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3561 = n3550 ? di : n3560;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3562 = n2539[17]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3563 = n2539[25:18]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3564 = n3551 ? di : n3563;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3565 = n2539[26]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3566 = n2539[34:27]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3567 = n3552 ? di : n3566;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3568 = n2539[35]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3569 = n2539[43:36]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3570 = n3553 ? di : n3569;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3571 = n2539[44]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3572 = n2539[52:45]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3573 = n3554 ? di : n3572;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3574 = n2539[53]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3575 = n2539[61:54]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3576 = n3555 ? di : n3575;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3577 = n2539[62]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3578 = n2539[70:63]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3579 = n3556 ? di : n3578;
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3580 = n2539[71]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1228:49 */
  assign n3581 = {n3580, n3579, n3577, n3576, n3574, n3573, n3571, n3570, n3568, n3567, n3565, n3564, n3562, n3561, n3559, n3558};
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3582 = n2560[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3583 = ~n3582;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3584 = n2560[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3585 = ~n3584;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3586 = n3583 & n3585;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3587 = n3583 & n3584;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3588 = n3582 & n3585;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3589 = n3582 & n3584;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3590 = n2560[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3591 = ~n3590;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3592 = n3586 & n3591;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3593 = n3586 & n3590;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3594 = n3587 & n3591;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3595 = n3587 & n3590;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3596 = n3588 & n3591;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3597 = n3588 & n3590;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3598 = n3589 & n3591;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3599 = n3589 & n3590;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3600 = n2539[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3601 = n2539[8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3602 = n3592 ? n2562 : n3601;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3603 = n2539[16:9]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3604 = n2539[17]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3605 = n3593 ? n2562 : n3604;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3606 = n2539[25:18]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3607 = n2539[26]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3608 = n3594 ? n2562 : n3607;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3609 = n2539[34:27]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3610 = n2539[35]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3611 = n3595 ? n2562 : n3610;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3612 = n2539[43:36]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3613 = n2539[44]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3614 = n3596 ? n2562 : n3613;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3615 = n2539[52:45]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3616 = n2539[53]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3617 = n3597 ? n2562 : n3616;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3618 = n2539[61:54]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3619 = n2539[62]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3620 = n3598 ? n2562 : n3619;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3621 = n2539[70:63]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3622 = n2539[71]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3623 = n3599 ? n2562 : n3622;
  /*# build/core_local_sources/CX4_compat.vhd:1230:49 */
  assign n3624 = {n3623, n3621, n3620, n3618, n3617, n3615, n3614, n3612, n3611, n3609, n3608, n3606, n3605, n3603, n3602, n3600};
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3625 = n2891[3]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3626 = ~n3625;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3627 = n2891[2]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3628 = ~n3627;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3629 = n3626 & n3628;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3630 = n3626 & n3627;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3631 = n3625 & n3628;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3632 = n3625 & n3627;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3633 = n2891[1]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3634 = ~n3633;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3635 = n3629 & n3634;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3636 = n3629 & n3633;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3637 = n3630 & n3634;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3638 = n3630 & n3633;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3639 = n3631 & n3634;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3640 = n3631 & n3633;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3641 = n3632 & n3634;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3642 = n3632 & n3633;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3643 = n2891[0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3644 = ~n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3645 = n3635 & n3644;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3646 = n3635 & n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3647 = n3636 & n3644;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3648 = n3636 & n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3649 = n3637 & n3644;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3650 = n3637 & n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3651 = n3638 & n3644;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3652 = n3638 & n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3653 = n3639 & n3644;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3654 = n3639 & n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3655 = n3640 & n3644;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3656 = n3640 & n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3657 = n3641 & n3644;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3658 = n3641 & n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3659 = n3642 & n3644;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3660 = n3642 & n3643;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3661 = gpr[23:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3662 = n3645 ? a : n3661;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3663 = gpr[47:24]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3664 = n3646 ? a : n3663;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3665 = gpr[71:48]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3666 = n3647 ? a : n3665;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3667 = gpr[95:72]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3668 = n3648 ? a : n3667;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3669 = gpr[119:96]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3670 = n3649 ? a : n3669;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3671 = gpr[143:120]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3672 = n3650 ? a : n3671;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3673 = gpr[167:144]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3674 = n3651 ? a : n3673;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3675 = gpr[191:168]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3676 = n3652 ? a : n3675;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3677 = gpr[215:192]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3678 = n3653 ? a : n3677;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3679 = gpr[239:216]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3680 = n3654 ? a : n3679;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3681 = gpr[263:240]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3682 = n3655 ? a : n3681;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3683 = gpr[287:264]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3684 = n3656 ? a : n3683;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3685 = gpr[311:288]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3686 = n3657 ? a : n3685;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3687 = gpr[335:312]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3688 = n3658 ? a : n3687;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3689 = gpr[359:336]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3690 = n3659 ? a : n3689;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3691 = gpr[383:360]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3692 = n3660 ? a : n3691;
  /*# build/core_local_sources/CX4_compat.vhd:1340:41 */
  assign n3693 = {n3692, n3690, n3688, n3686, n3684, n3682, n3680, n3678, n3676, n3674, n3672, n3670, n3668, n3666, n3664, n3662};
  /*# build/core_local_sources/CX4_compat.vhd:1459:82 */
  assign n3694 = stack_ram[n3053 * 9 +: 9]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:1459:121 */
  assign n3695 = n3694[7:0]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1460:133 */
  assign n3696 = stack_ram[71:8]; // extract
  /*# build/core_local_sources/CX4_compat.vhd:1460:94 */
  assign n3698 = {8'bX, n3696};
  /*# build/core_local_sources/CX4_compat.vhd:1460:94 */
  assign n3699 = n3698[n3059 * 9 +: 9]; //(Bmux)
  /*# build/core_local_sources/CX4_compat.vhd:1460:133 */
  assign n3700 = n3699[0]; // extract
endmodule

module sn24_cx_cegen_Bsyn
  (input  clk,
   input  rst_n,
   input  [31:0] in_clk,
   input  [31:0] out_clk,
   output ce);
  reg [31:0] n65_clk_sum;
  wire n68;
  wire [31:0] n70;
  wire n71;
  wire [31:0] n72;
  wire n75;
  wire [31:0] n77;
  reg n85;
  reg [31:0] n86;
  assign ce = n85; //(module output)
  /*# upstream/rtl/CEGen.vhd:20:18 */
  always @*
    n65_clk_sum = n86; // (isignal)
  initial
    n65_clk_sum = 32'b10000000000000000000000000000000;
  /*# upstream/rtl/CEGen.vhd:22:26 */
  assign n68 = ~rst_n;
  /*# upstream/rtl/CEGen.vhd:27:44 */
  assign n70 = n65_clk_sum + out_clk;
  /*# upstream/rtl/CEGen.vhd:28:36 */
  assign n71 = $signed(n70) >= $signed(in_clk);
  /*# upstream/rtl/CEGen.vhd:29:52 */
  assign n72 = n70 - in_clk;
  /*# upstream/rtl/CEGen.vhd:28:25 */
  assign n75 = n71 ? 1'b1 : 1'b0;
  /*# upstream/rtl/CEGen.vhd:28:25 */
  assign n77 = n71 ? n72 : n70;
  /*# upstream/rtl/CEGen.vhd:25:17 */
  always @(negedge clk or posedge n68)
    if (n68)
      n85 <= 1'b0;
    else
      n85 <= n75;
  /*# upstream/rtl/CEGen.vhd:25:17 */
  always @(negedge clk or posedge n68)
    if (n68)
      n86 <= 32'b00000000000000000000000000000000;
    else
      n86 <= n77;
endmodule

module CX4Map
  (output ROM_MODE_STATUS,
   input  MCLK,
   input  RST_N,
   input  ENABLE,
   input  [23:0] CA,
   input  [7:0] DI,
   output [7:0] DO,
   input  CPURD_N,
   input  CPUWR_N,
   input  [7:0] PA,
   input  PARD_N,
   input  PAWR_N,
   input  ROMSEL_N,
   input  RAMSEL_N,
   input  SYSCLKF_CE,
   input  SYSCLKR_CE,
   input  REFRESH,
   output IRQ_N,
   output [22:0] ROM_ADDR,
   input  [15:0] ROM_Q,
   output ROM_CE_N,
   output ROM_OE_N,
   output ROM_WORD,
   output [19:0] BSRAM_ADDR,
   output [7:0] BSRAM_D,
   input  [7:0] BSRAM_Q,
   output BSRAM_CE_N,
   output BSRAM_OE_N,
   output BSRAM_WE_N,
   output MAP_ACTIVE,
   input  [7:0] MAP_CTRL,
   input  [23:0] ROM_MASK,
   input  [23:0] BSRAM_MASK,
   input  SS_BUSY,
   input  SS_WR,
   output [7:0] SS_DO,
   input  [9:0] SS_CACHE_A,
   input  SS_CACHE_SEL,
   input  [7:0] SS_CACHE_DI,
   output [7:0] SS_CACHE_DO,
   output SS_IDLE);
  wire [23:0] cx4_a;
  wire [7:0] cx4_di;
  wire sram_ce_n;
  wire rom_ce1_n;
  wire rom_ce2_n;
  wire [21:0] cart_addr;
  wire [19:0] bram_addr;
  wire cx4_ce;
  wire map_sel;
  wire [3:0] n17;
  wire n19;
  wire n20;
  localparam [31:0] n22 = 32'b00000000001000001100010110001111;
  localparam [31:0] n23 = 32'b00000000000111101000010010000000;
  wire \cx4.rom_mode_status ;
  wire \cx4.irq_n ;
  wire [7:0] \cx4.bus_do ;
  wire \cx4.bus_oe_n ;
  wire \cx4.bus_we_n ;
  wire \cx4.bus_rd_n ;
  wire [7:0] \cx4.ss_do ;
  wire [7:0] \cx4.ss_cache_do ;
  wire \cx4.ss_idle ;
  wire n26;
  wire n37;
  wire n39;
  wire n40;
  wire n43;
  wire n44;
  wire [1:0] n45;
  wire [4:0] n46;
  wire [6:0] n47;
  wire [14:0] n48;
  wire [21:0] n49;
  wire [4:0] n50;
  wire [14:0] n51;
  wire [19:0] n52;
  wire [22:0] n54;
  wire [22:0] n55;
  wire [22:0] n56;
  wire n57;
  localparam n58 = 1'b0;
  wire [19:0] n59;
  wire [19:0] n60;
  wire n61;
  wire [7:0] n62;
  wire [7:0] n63;
  wire [7:0] n3743;
  assign ROM_MODE_STATUS = \cx4.rom_mode_status ; //(module output)
  assign DO = n3743; //(module output)
  assign IRQ_N = \cx4.irq_n ; //(module output)
  assign ROM_ADDR = n56; //(module output)
  assign ROM_CE_N = n57; //(module output)
  assign ROM_OE_N = \cx4.bus_rd_n ; //(module output)
  assign ROM_WORD = n58; //(module output)
  assign BSRAM_ADDR = n60; //(module output)
  assign BSRAM_D = \cx4.bus_do ; //(module output)
  assign BSRAM_CE_N = sram_ce_n; //(module output)
  assign BSRAM_OE_N = \cx4.bus_oe_n ; //(module output)
  assign BSRAM_WE_N = \cx4.bus_we_n ; //(module output)
  assign MAP_ACTIVE = map_sel; //(module output)
  assign SS_DO = \cx4.ss_do ; //(module output)
  assign SS_CACHE_DO = \cx4.ss_cache_do ; //(module output)
  assign SS_IDLE = \cx4.ss_idle ; //(module output)
  /*# build/core_local_sources/CX4Map_compat.vhd:69:16 */
  assign cx4_di = n62; // (signal)
  /*# build/core_local_sources/CX4Map_compat.vhd:71:16 */
  assign cart_addr = n49; // (signal)
  /*# build/core_local_sources/CX4Map_compat.vhd:72:16 */
  assign bram_addr = n52; // (signal)
  /*# build/core_local_sources/CX4Map_compat.vhd:74:16 */
  assign map_sel = n20; // (signal)
  /*# build/core_local_sources/CX4Map_compat.vhd:77:37 */
  assign n17 = MAP_CTRL[7:4]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:77:50 */
  assign n19 = n17 == 4'b0100;
  /*# build/core_local_sources/CX4Map_compat.vhd:77:24 */
  assign n20 = n19 ? 1'b1 : 1'b0;
  /*# build/core_local_sources/CX4Map_compat.vhd:80:9 */
  sn24_cx_cegen_Bsyn cegen (
    .clk(MCLK),
    .rst_n(RST_N),
    .in_clk(32'b00000000001000001100010110001111),
    .out_clk(32'b00000000000111101000010010000000),
    .ce(cx4_ce));
  /*# build/core_local_sources/CX4Map_compat.vhd:89:9 */
  sn24_cx_cx4_Brtl cx4 (
    .clk(MCLK),
    .ce(cx4_ce),
    .rst_n(n26),
    .enable(ENABLE),
    .addr(CA),
    .di(DI),
    .rd_n(CPURD_N),
    .wr_n(CPUWR_N),
    .sysclkf_ce(SYSCLKF_CE),
    .sysclkr_ce(SYSCLKR_CE),
    .bus_di(cx4_di),
    .mapper(n37),
    .ss_busy(SS_BUSY),
    .ss_wr(SS_WR),
    .ss_cache_a(SS_CACHE_A),
    .ss_cache_sel(SS_CACHE_SEL),
    .ss_cache_wr(n40),
    .ss_cache_di(SS_CACHE_DI),
    .rom_mode_status(\cx4.rom_mode_status ),
    .\do (n3743),
    .irq_n(\cx4.irq_n ),
    .bus_a(cx4_a),
    .bus_do(\cx4.bus_do ),
    .bus_oe_n(\cx4.bus_oe_n ),
    .bus_we_n(\cx4.bus_we_n ),
    .rom_ce1_n(rom_ce1_n),
    .rom_ce2_n(rom_ce2_n),
    .sram_ce_n(sram_ce_n),
    .bus_rd_n(\cx4.bus_rd_n ),
    .ss_do(\cx4.ss_do ),
    .ss_cache_do(\cx4.ss_cache_do ),
    .ss_idle(\cx4.ss_idle ));
  /*# build/core_local_sources/CX4Map_compat.vhd:93:50 */
  assign n26 = RST_N & map_sel;
  /*# build/core_local_sources/CX4Map_compat.vhd:118:44 */
  assign n37 = MAP_CTRL[0]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:126:33 */
  assign n39 = ~PAWR_N;
  /*# build/core_local_sources/CX4Map_compat.vhd:126:44 */
  assign n40 = n39 & SS_CACHE_SEL;
  /*# build/core_local_sources/CX4Map_compat.vhd:133:27 */
  assign n43 = cx4_a[22]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:133:34 */
  assign n44 = ~rom_ce2_n;
  /*# build/core_local_sources/CX4Map_compat.vhd:133:32 */
  assign n45 = {n43, n44};
  /*# build/core_local_sources/CX4Map_compat.vhd:133:55 */
  assign n46 = cx4_a[20:16]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:133:48 */
  assign n47 = {n45, n46};
  /*# build/core_local_sources/CX4Map_compat.vhd:133:77 */
  assign n48 = cx4_a[14:0]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:133:70 */
  assign n49 = {n47, n48};
  /*# build/core_local_sources/CX4Map_compat.vhd:134:27 */
  assign n50 = cx4_a[20:16]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:134:49 */
  assign n51 = cx4_a[14:0]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:134:42 */
  assign n52 = {n50, n51};
  /*# build/core_local_sources/CX4Map_compat.vhd:136:26 */
  assign n54 = {1'b0, cart_addr};
  /*# build/core_local_sources/CX4Map_compat.vhd:136:51 */
  assign n55 = ROM_MASK[22:0]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:136:39 */
  assign n56 = n54 & n55;
  /*# build/core_local_sources/CX4Map_compat.vhd:137:31 */
  assign n57 = rom_ce1_n & rom_ce2_n;
  /*# build/core_local_sources/CX4Map_compat.vhd:140:47 */
  assign n59 = BSRAM_MASK[19:0]; // extract
  /*# build/core_local_sources/CX4Map_compat.vhd:140:33 */
  assign n60 = bram_addr & n59;
  /*# build/core_local_sources/CX4Map_compat.vhd:143:42 */
  assign n61 = ~sram_ce_n;
  /*# build/core_local_sources/CX4Map_compat.vhd:143:27 */
  assign n62 = n61 ? BSRAM_Q : n63;
  /*# build/core_local_sources/CX4Map_compat.vhd:143:58 */
  assign n63 = ROM_Q[7:0]; // extract
endmodule
