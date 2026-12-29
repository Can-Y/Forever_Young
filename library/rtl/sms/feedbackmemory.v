// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module feedbackmemory_Brtl
  (input  clk,
   input  reset,
   input  wr,
   input  [3:0] waddr,
   input  \wdata[sign] ,
   input  [8:0] \wdata[value] ,
   input  [3:0] raddr,
   output \rdata[sign] ,
   output [8:0] \rdata[value] ,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [9:0] n24216;
  wire n24218;
  wire [8:0] n24219;
  (* ramstyle="logic" *) wire [89:0] data_array;
  wire [31:0] ss_local_data;
  wire ss_mem_active;
  wire [3:0] ss_mem_index;
  wire ss_mem_ready;
  wire [9:0] ss_mem_vector;
  wire [3:0] n24224_init_ch;
  wire [31:0] n24228;
  wire n24230;
  wire n24233;
  wire n24235;
  wire [31:0] n24236;
  wire n24238;
  wire [3:0] n24240;
  wire [31:0] n24244;
  wire [31:0] n24246;
  wire [3:0] n24247;
  wire [3:0] n24249;
  wire n24256;
  wire [8:0] n24257;
  wire [9:0] n24258;
  wire [89:0] n24260;
  wire [89:0] n24261;
  wire n24263;
  wire [3:0] n24265;
  wire [9:0] n24267;
  wire [89:0] n24269;
  wire [89:0] n24270;
  wire n24271;
  wire [3:0] n24274;
  wire n24281;
  wire [8:0] n24282;
  wire [9:0] n24283;
  wire [3:0] n24286;
  wire n24293;
  wire [8:0] n24294;
  wire [9:0] n24295;
  wire [9:0] n24296;
  wire [31:0] n24309;
  wire n24311;
  wire n24312;
  wire [31:0] n24313;
  wire n24315;
  wire n24316;
  wire n24317;
  wire [31:0] n24319;
  wire [31:0] n24321;
  wire [3:0] n24322;
  wire [31:0] n24323;
  wire n24325;
  wire [31:0] n24326;
  wire n24328;
  wire n24329;
  wire [3:0] n24330;
  wire n24337;
  wire [8:0] n24338;
  wire [9:0] n24339;
  wire [31:0] n24341;
  wire [31:0] n24342;
  wire n24344;
  wire [9:0] n24345;
  reg [9:0] n24346;
  wire n24347;
  wire [89:0] n24348;
  reg [89:0] n24349;
  reg n24350;
  wire [3:0] n24351;
  reg [3:0] n24352;
  wire n24353;
  wire n24354;
  wire n24355;
  wire n24356;
  wire n24357;
  wire n24358;
  wire n24359;
  wire n24360;
  wire n24361;
  wire n24362;
  wire n24363;
  wire n24364;
  wire n24365;
  wire n24366;
  wire n24367;
  wire n24368;
  wire n24369;
  wire n24370;
  wire n24371;
  wire n24372;
  wire n24373;
  wire n24374;
  wire n24375;
  wire n24376;
  wire n24377;
  wire [9:0] n24378;
  wire [9:0] n24379;
  wire [9:0] n24380;
  wire [9:0] n24381;
  wire [9:0] n24382;
  wire [9:0] n24383;
  wire [9:0] n24384;
  wire [9:0] n24385;
  wire [9:0] n24386;
  wire [9:0] n24387;
  wire [9:0] n24388;
  wire [9:0] n24389;
  wire [9:0] n24390;
  wire [9:0] n24391;
  wire [9:0] n24392;
  wire [9:0] n24393;
  wire [9:0] n24394;
  wire [9:0] n24395;
  wire [89:0] n24396;
  wire n24397;
  wire n24398;
  wire n24399;
  wire n24400;
  wire n24401;
  wire n24402;
  wire n24403;
  wire n24404;
  wire n24405;
  wire n24406;
  wire n24407;
  wire n24408;
  wire n24409;
  wire n24410;
  wire n24411;
  wire n24412;
  wire n24413;
  wire n24414;
  wire n24415;
  wire n24416;
  wire n24417;
  wire n24418;
  wire n24419;
  wire n24420;
  wire n24421;
  wire [9:0] n24422;
  wire [9:0] n24423;
  wire [9:0] n24424;
  wire [9:0] n24425;
  wire [9:0] n24426;
  wire [9:0] n24427;
  wire [9:0] n24428;
  wire [9:0] n24429;
  wire [9:0] n24430;
  wire [9:0] n24431;
  wire [9:0] n24432;
  wire [9:0] n24433;
  wire [9:0] n24434;
  wire [9:0] n24435;
  wire [9:0] n24436;
  wire [9:0] n24437;
  wire [9:0] n24438;
  wire [9:0] n24439;
  wire [89:0] n24440;
  wire n24441;
  wire n24442;
  wire n24443;
  wire n24444;
  wire n24445;
  wire n24446;
  wire n24447;
  wire n24448;
  wire n24449;
  wire n24450;
  wire n24451;
  wire n24452;
  wire n24453;
  wire n24454;
  wire n24455;
  wire n24456;
  wire n24457;
  wire n24458;
  wire n24459;
  wire n24460;
  wire n24461;
  wire n24462;
  wire n24463;
  wire n24464;
  wire n24465;
  wire [9:0] n24466;
  wire [9:0] n24467;
  wire [9:0] n24468;
  wire [9:0] n24469;
  wire [9:0] n24470;
  wire [9:0] n24471;
  wire [9:0] n24472;
  wire [9:0] n24473;
  wire [9:0] n24474;
  wire [9:0] n24475;
  wire [9:0] n24476;
  wire [9:0] n24477;
  wire [9:0] n24478;
  wire [9:0] n24479;
  wire [9:0] n24480;
  wire [9:0] n24481;
  wire [9:0] n24482;
  wire [9:0] n24483;
  wire [89:0] n24484;
  wire [159:0] n24486;
  wire [9:0] n24487;
  wire [159:0] n24489;
  wire [9:0] n24490;
  assign \rdata[sign]  = n24218; //(module output)
  assign \rdata[value]  = n24219; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = ss_mem_ready; //(module output)
  // upstream/rtl/VM2413/feedbackmemory:42
  assign n24216 = {\wdata[value] , \wdata[sign] };
  // upstream/rtl/VM2413/feedbackmemory:42
  assign n24218 = n24346[0]; // extract
  // upstream/rtl/VM2413/feedbackmemory:42
  assign n24219 = n24346[9:1]; // extract
  // upstream/rtl/VM2413/feedbackmemory:65
  assign data_array = n24349; // (signal)
  // upstream/rtl/VM2413/feedbackmemory:69
  assign ss_local_data = n24342;
  // upstream/rtl/VM2413/feedbackmemory:70
  assign ss_mem_active = n24317; // (signal)
  // upstream/rtl/VM2413/feedbackmemory:71
  assign ss_mem_index = n24330; // (signal)
  // upstream/rtl/VM2413/feedbackmemory:72
  assign ss_mem_ready = n24350;
  initial
    n24350 = 1'b0;
  // upstream/rtl/VM2413/feedbackmemory:73
  assign ss_mem_vector = n24339; // (signal)
  // upstream/rtl/VM2413/feedbackmemory:79
  assign n24224_init_ch = n24352;
  initial
    n24352 = 4'b0000;
  // upstream/rtl/VM2413/feedbackmemory:90
  assign n24228 = {28'b0, n24224_init_ch};  // uext
  // upstream/rtl/VM2413/feedbackmemory:90
  assign n24230 = n24228 == 32'b00000000000000000000000000001001;
  // upstream/rtl/VM2413/feedbackmemory:90
  assign n24233 = n24230 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/feedbackmemory:91
  assign n24235 = ~ss_hold;
  // upstream/rtl/VM2413/feedbackmemory:92
  assign n24236 = {28'b0, n24224_init_ch};  // uext
  // upstream/rtl/VM2413/feedbackmemory:92
  assign n24238 = n24236 != 32'b00000000000000000000000000001001;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24240 = 4'b1000 - n24224_init_ch;
  // upstream/rtl/VM2413/feedbackmemory:95
  assign n24244 = {28'b0, n24224_init_ch};  // uext
  // upstream/rtl/VM2413/feedbackmemory:95
  assign n24246 = n24244 + 32'b00000000000000000000000000000001;
  // upstream/rtl/VM2413/feedbackmemory:95
  assign n24247 = n24246[3:0];  // trunc
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24249 = 4'b1000 - waddr;
  // upstream/rtl/VM2413/vm2413:195
  assign n24256 = n24216[0]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n24257 = n24216[9:1]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n24258 = {n24256, n24257};
  // upstream/rtl/VM2413/feedbackmemory:97
  assign n24260 = wr ? n24440 : data_array;
  // upstream/rtl/VM2413/feedbackmemory:92
  assign n24261 = n24238 ? n24396 : n24260;
  // upstream/rtl/VM2413/feedbackmemory:104
  assign n24263 = ss_mem_active & ss_write;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24265 = 4'b1000 - ss_mem_index;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24267 = ss_wdata[9:0]; // extract
  // upstream/rtl/VM2413/feedbackmemory:104
  assign n24269 = n24263 ? n24484 : data_array;
  // upstream/rtl/VM2413/feedbackmemory:91
  assign n24270 = n24235 ? n24261 : n24269;
  // upstream/rtl/VM2413/feedbackmemory:91
  assign n24271 = n24238 & n24235;
  // upstream/rtl/VM2413/feedbackmemory:107
  assign n24274 = 4'b1000 - ss_mem_index;
  // upstream/rtl/VM2413/vm2413:200
  assign n24281 = n24487[9]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24282 = n24487[8:0]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24283 = {n24282, n24281};
  // upstream/rtl/VM2413/feedbackmemory:107
  assign n24286 = 4'b1000 - raddr;
  // upstream/rtl/VM2413/vm2413:200
  assign n24293 = n24490[9]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24294 = n24490[8:0]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24295 = {n24294, n24293};
  // upstream/rtl/VM2413/feedbackmemory:107
  assign n24296 = ss_mem_active ? n24283 : n24295;
  // upstream/rtl/VM2413/feedbackmemory:112
  assign n24309 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/feedbackmemory:112
  assign n24311 = $signed(n24309) >= $signed(32'b00000000000000000000000000110001);
  // upstream/rtl/VM2413/feedbackmemory:112
  assign n24312 = n24311 & ss_hold;
  // upstream/rtl/VM2413/feedbackmemory:112
  assign n24313 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/feedbackmemory:112
  assign n24315 = $signed(n24313) <= $signed(32'b00000000000000000000000000111001);
  // upstream/rtl/VM2413/feedbackmemory:112
  assign n24316 = n24315 & n24312;
  // upstream/rtl/VM2413/feedbackmemory:112
  assign n24317 = n24316 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24319 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24321 = n24319 - 32'b00000000000000000000000000110001;
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24322 = n24321[3:0];  // trunc
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24323 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24325 = $signed(n24323) >= $signed(32'b00000000000000000000000000110001);
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24326 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24328 = $signed(n24326) <= $signed(32'b00000000000000000000000000111001);
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24329 = n24328 & n24325;
  // upstream/rtl/VM2413/feedbackmemory:113
  assign n24330 = n24329 ? n24322 : 4'b0000;
  // upstream/rtl/VM2413/vm2413:195
  assign n24337 = n24346[0]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n24338 = n24346[9:1]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n24339 = {n24337, n24338};
  // upstream/rtl/VM2413/feedbackmemory:115
  assign n24341 = {22'b0000000000000000000000, ss_mem_vector};
  // upstream/rtl/VM2413/feedbackmemory:115
  assign n24342 = ss_mem_active ? n24341 : 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/feedbackmemory:49
  assign n24344 = ~reset;
  // upstream/rtl/VM2413/feedbackmemory:88
  assign n24345 = n24344 ? n24296 : n24346;
  // upstream/rtl/VM2413/feedbackmemory:88
  always @(posedge clk)
    n24346 <= n24345;
  // upstream/rtl/VM2413/feedbackmemory:65
  assign n24347 = ~reset;
  // upstream/rtl/VM2413/feedbackmemory:88
  assign n24348 = n24347 ? n24270 : data_array;
  // upstream/rtl/VM2413/feedbackmemory:88
  always @(posedge clk)
    n24349 <= n24348;
  // upstream/rtl/VM2413/feedbackmemory:88
  always @(posedge clk or posedge reset)
    if (reset)
      n24350 <= 1'b0;
    else
      n24350 <= n24233;
  // upstream/rtl/VM2413/feedbackmemory:88
  assign n24351 = n24271 ? n24247 : n24224_init_ch;
  // upstream/rtl/VM2413/feedbackmemory:88
  always @(posedge clk or posedge reset)
    if (reset)
      n24352 <= 4'b0000;
    else
      n24352 <= n24351;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24353 = n24240[3]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24354 = ~n24353;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24355 = n24240[2]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24356 = ~n24355;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24357 = n24354 & n24356;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24358 = n24354 & n24355;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24359 = n24353 & n24356;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24360 = n24240[1]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24361 = ~n24360;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24362 = n24357 & n24361;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24363 = n24357 & n24360;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24364 = n24358 & n24361;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24365 = n24358 & n24360;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24366 = n24359 & n24361;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24367 = n24240[0]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24368 = ~n24367;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24369 = n24362 & n24368;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24370 = n24362 & n24367;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24371 = n24363 & n24368;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24372 = n24363 & n24367;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24373 = n24364 & n24368;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24374 = n24364 & n24367;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24375 = n24365 & n24368;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24376 = n24365 & n24367;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24377 = n24366 & n24368;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24378 = data_array[9:0]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24379 = n24369 ? 10'b0000000000 : n24378;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24380 = data_array[19:10]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24381 = n24370 ? 10'b0000000000 : n24380;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24382 = data_array[29:20]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24383 = n24371 ? 10'b0000000000 : n24382;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24384 = data_array[39:30]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24385 = n24372 ? 10'b0000000000 : n24384;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24386 = data_array[49:40]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24387 = n24373 ? 10'b0000000000 : n24386;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24388 = data_array[59:50]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24389 = n24374 ? 10'b0000000000 : n24388;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24390 = data_array[69:60]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24391 = n24375 ? 10'b0000000000 : n24390;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24392 = data_array[79:70]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24393 = n24376 ? 10'b0000000000 : n24392;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24394 = data_array[89:80]; // extract
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24395 = n24377 ? 10'b0000000000 : n24394;
  // upstream/rtl/VM2413/feedbackmemory:94
  assign n24396 = {n24395, n24393, n24391, n24389, n24387, n24385, n24383, n24381, n24379};
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24397 = n24249[3]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24398 = ~n24397;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24399 = n24249[2]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24400 = ~n24399;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24401 = n24398 & n24400;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24402 = n24398 & n24399;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24403 = n24397 & n24400;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24404 = n24249[1]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24405 = ~n24404;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24406 = n24401 & n24405;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24407 = n24401 & n24404;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24408 = n24402 & n24405;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24409 = n24402 & n24404;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24410 = n24403 & n24405;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24411 = n24249[0]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24412 = ~n24411;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24413 = n24406 & n24412;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24414 = n24406 & n24411;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24415 = n24407 & n24412;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24416 = n24407 & n24411;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24417 = n24408 & n24412;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24418 = n24408 & n24411;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24419 = n24409 & n24412;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24420 = n24409 & n24411;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24421 = n24410 & n24412;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24422 = data_array[9:0]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24423 = n24413 ? n24258 : n24422;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24424 = data_array[19:10]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24425 = n24414 ? n24258 : n24424;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24426 = data_array[29:20]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24427 = n24415 ? n24258 : n24426;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24428 = data_array[39:30]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24429 = n24416 ? n24258 : n24428;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24430 = data_array[49:40]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24431 = n24417 ? n24258 : n24430;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24432 = data_array[59:50]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24433 = n24418 ? n24258 : n24432;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24434 = data_array[69:60]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24435 = n24419 ? n24258 : n24434;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24436 = data_array[79:70]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24437 = n24420 ? n24258 : n24436;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24438 = data_array[89:80]; // extract
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24439 = n24421 ? n24258 : n24438;
  // upstream/rtl/VM2413/feedbackmemory:99
  assign n24440 = {n24439, n24437, n24435, n24433, n24431, n24429, n24427, n24425, n24423};
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24441 = n24265[3]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24442 = ~n24441;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24443 = n24265[2]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24444 = ~n24443;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24445 = n24442 & n24444;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24446 = n24442 & n24443;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24447 = n24441 & n24444;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24448 = n24265[1]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24449 = ~n24448;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24450 = n24445 & n24449;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24451 = n24445 & n24448;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24452 = n24446 & n24449;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24453 = n24446 & n24448;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24454 = n24447 & n24449;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24455 = n24265[0]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24456 = ~n24455;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24457 = n24450 & n24456;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24458 = n24450 & n24455;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24459 = n24451 & n24456;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24460 = n24451 & n24455;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24461 = n24452 & n24456;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24462 = n24452 & n24455;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24463 = n24453 & n24456;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24464 = n24453 & n24455;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24465 = n24454 & n24456;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24466 = data_array[9:0]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24467 = n24457 ? n24267 : n24466;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24468 = data_array[19:10]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24469 = n24458 ? n24267 : n24468;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24470 = data_array[29:20]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24471 = n24459 ? n24267 : n24470;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24472 = data_array[39:30]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24473 = n24460 ? n24267 : n24472;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24474 = data_array[49:40]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24475 = n24461 ? n24267 : n24474;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24476 = data_array[59:50]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24477 = n24462 ? n24267 : n24476;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24478 = data_array[69:60]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24479 = n24463 ? n24267 : n24478;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24480 = data_array[79:70]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24481 = n24464 ? n24267 : n24480;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24482 = data_array[89:80]; // extract
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24483 = n24465 ? n24267 : n24482;
  // upstream/rtl/VM2413/feedbackmemory:105
  assign n24484 = {n24483, n24481, n24479, n24477, n24475, n24473, n24471, n24469, n24467};
  // upstream/rtl/VM2413/feedbackmemory:107
  assign n24486 = {70'bX, data_array};
  // upstream/rtl/VM2413/feedbackmemory:107
  assign n24487 = n24486[n24274 * 10 +: 10]; //(Bmux)
  // upstream/rtl/VM2413/feedbackmemory:107
  assign n24489 = {70'bX, data_array};
  // upstream/rtl/VM2413/feedbackmemory:107
  assign n24490 = n24489[n24286 * 10 +: 10]; //(Bmux)
endmodule
