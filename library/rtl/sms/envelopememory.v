// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module envelopememory_Brtl
  (input  clk,
   input  reset,
   input  [4:0] waddr,
   input  wr,
   input  [1:0] \wdata[state] ,
   input  [22:0] \wdata[phase] ,
   input  [4:0] raddr,
   output [1:0] \rdata[state] ,
   output [22:0] \rdata[phase] ,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [24:0] n23284;
  wire [1:0] n23286;
  wire [22:0] n23287;
  wire [449:0] egdata_set;
  wire [31:0] ss_local_data;
  wire ss_mem_active;
  wire [4:0] ss_mem_index;
  wire ss_mem_ready;
  wire [24:0] ss_mem_vector;
  wire [4:0] n23292_init_slot;
  wire [31:0] n23296;
  wire n23298;
  wire n23301;
  wire n23303;
  wire [31:0] n23304;
  wire n23306;
  wire [4:0] n23308;
  wire [31:0] n23312;
  wire [31:0] n23314;
  wire [4:0] n23315;
  wire [4:0] n23318;
  wire [1:0] n23325;
  wire [22:0] n23326;
  wire [24:0] n23327;
  wire [449:0] n23329;
  wire [449:0] n23330;
  wire n23332;
  wire [4:0] n23334;
  wire [24:0] n23336;
  wire [449:0] n23338;
  wire [449:0] n23339;
  wire n23340;
  wire [4:0] n23343;
  wire [1:0] n23350;
  wire [22:0] n23351;
  wire [24:0] n23352;
  wire [4:0] n23356;
  wire [1:0] n23363;
  wire [22:0] n23364;
  wire [24:0] n23365;
  wire [24:0] n23366;
  wire [31:0] n23379;
  wire n23381;
  wire n23382;
  wire [31:0] n23383;
  wire n23385;
  wire n23386;
  wire n23387;
  wire [31:0] n23389;
  wire [31:0] n23391;
  wire [4:0] n23392;
  wire [31:0] n23393;
  wire n23395;
  wire [31:0] n23396;
  wire n23398;
  wire n23399;
  wire [4:0] n23400;
  wire [1:0] n23407;
  wire [22:0] n23408;
  wire [24:0] n23409;
  wire [31:0] n23411;
  wire [31:0] n23412;
  wire n23414;
  wire [24:0] n23415;
  reg [24:0] n23416;
  wire n23417;
  wire [449:0] n23418;
  reg [449:0] n23419;
  reg n23420;
  wire [4:0] n23421;
  reg [4:0] n23422;
  wire n23423;
  wire n23424;
  wire n23425;
  wire n23426;
  wire n23427;
  wire n23428;
  wire n23429;
  wire n23430;
  wire n23431;
  wire n23432;
  wire n23433;
  wire n23434;
  wire n23435;
  wire n23436;
  wire n23437;
  wire n23438;
  wire n23439;
  wire n23440;
  wire n23441;
  wire n23442;
  wire n23443;
  wire n23444;
  wire n23445;
  wire n23446;
  wire n23447;
  wire n23448;
  wire n23449;
  wire n23450;
  wire n23451;
  wire n23452;
  wire n23453;
  wire n23454;
  wire n23455;
  wire n23456;
  wire n23457;
  wire n23458;
  wire n23459;
  wire n23460;
  wire n23461;
  wire n23462;
  wire n23463;
  wire n23464;
  wire n23465;
  wire n23466;
  wire n23467;
  wire [24:0] n23468;
  wire [24:0] n23469;
  wire [24:0] n23470;
  wire [24:0] n23471;
  wire [24:0] n23472;
  wire [24:0] n23473;
  wire [24:0] n23474;
  wire [24:0] n23475;
  wire [24:0] n23476;
  wire [24:0] n23477;
  wire [24:0] n23478;
  wire [24:0] n23479;
  wire [24:0] n23480;
  wire [24:0] n23481;
  wire [24:0] n23482;
  wire [24:0] n23483;
  wire [24:0] n23484;
  wire [24:0] n23485;
  wire [24:0] n23486;
  wire [24:0] n23487;
  wire [24:0] n23488;
  wire [24:0] n23489;
  wire [24:0] n23490;
  wire [24:0] n23491;
  wire [24:0] n23492;
  wire [24:0] n23493;
  wire [24:0] n23494;
  wire [24:0] n23495;
  wire [24:0] n23496;
  wire [24:0] n23497;
  wire [24:0] n23498;
  wire [24:0] n23499;
  wire [24:0] n23500;
  wire [24:0] n23501;
  wire [24:0] n23502;
  wire [24:0] n23503;
  wire [449:0] n23504;
  wire n23505;
  wire n23506;
  wire n23507;
  wire n23508;
  wire n23509;
  wire n23510;
  wire n23511;
  wire n23512;
  wire n23513;
  wire n23514;
  wire n23515;
  wire n23516;
  wire n23517;
  wire n23518;
  wire n23519;
  wire n23520;
  wire n23521;
  wire n23522;
  wire n23523;
  wire n23524;
  wire n23525;
  wire n23526;
  wire n23527;
  wire n23528;
  wire n23529;
  wire n23530;
  wire n23531;
  wire n23532;
  wire n23533;
  wire n23534;
  wire n23535;
  wire n23536;
  wire n23537;
  wire n23538;
  wire n23539;
  wire n23540;
  wire n23541;
  wire n23542;
  wire n23543;
  wire n23544;
  wire n23545;
  wire n23546;
  wire n23547;
  wire n23548;
  wire n23549;
  wire [24:0] n23550;
  wire [24:0] n23551;
  wire [24:0] n23552;
  wire [24:0] n23553;
  wire [24:0] n23554;
  wire [24:0] n23555;
  wire [24:0] n23556;
  wire [24:0] n23557;
  wire [24:0] n23558;
  wire [24:0] n23559;
  wire [24:0] n23560;
  wire [24:0] n23561;
  wire [24:0] n23562;
  wire [24:0] n23563;
  wire [24:0] n23564;
  wire [24:0] n23565;
  wire [24:0] n23566;
  wire [24:0] n23567;
  wire [24:0] n23568;
  wire [24:0] n23569;
  wire [24:0] n23570;
  wire [24:0] n23571;
  wire [24:0] n23572;
  wire [24:0] n23573;
  wire [24:0] n23574;
  wire [24:0] n23575;
  wire [24:0] n23576;
  wire [24:0] n23577;
  wire [24:0] n23578;
  wire [24:0] n23579;
  wire [24:0] n23580;
  wire [24:0] n23581;
  wire [24:0] n23582;
  wire [24:0] n23583;
  wire [24:0] n23584;
  wire [24:0] n23585;
  wire [449:0] n23586;
  wire n23587;
  wire n23588;
  wire n23589;
  wire n23590;
  wire n23591;
  wire n23592;
  wire n23593;
  wire n23594;
  wire n23595;
  wire n23596;
  wire n23597;
  wire n23598;
  wire n23599;
  wire n23600;
  wire n23601;
  wire n23602;
  wire n23603;
  wire n23604;
  wire n23605;
  wire n23606;
  wire n23607;
  wire n23608;
  wire n23609;
  wire n23610;
  wire n23611;
  wire n23612;
  wire n23613;
  wire n23614;
  wire n23615;
  wire n23616;
  wire n23617;
  wire n23618;
  wire n23619;
  wire n23620;
  wire n23621;
  wire n23622;
  wire n23623;
  wire n23624;
  wire n23625;
  wire n23626;
  wire n23627;
  wire n23628;
  wire n23629;
  wire n23630;
  wire n23631;
  wire [24:0] n23632;
  wire [24:0] n23633;
  wire [24:0] n23634;
  wire [24:0] n23635;
  wire [24:0] n23636;
  wire [24:0] n23637;
  wire [24:0] n23638;
  wire [24:0] n23639;
  wire [24:0] n23640;
  wire [24:0] n23641;
  wire [24:0] n23642;
  wire [24:0] n23643;
  wire [24:0] n23644;
  wire [24:0] n23645;
  wire [24:0] n23646;
  wire [24:0] n23647;
  wire [24:0] n23648;
  wire [24:0] n23649;
  wire [24:0] n23650;
  wire [24:0] n23651;
  wire [24:0] n23652;
  wire [24:0] n23653;
  wire [24:0] n23654;
  wire [24:0] n23655;
  wire [24:0] n23656;
  wire [24:0] n23657;
  wire [24:0] n23658;
  wire [24:0] n23659;
  wire [24:0] n23660;
  wire [24:0] n23661;
  wire [24:0] n23662;
  wire [24:0] n23663;
  wire [24:0] n23664;
  wire [24:0] n23665;
  wire [24:0] n23666;
  wire [24:0] n23667;
  wire [449:0] n23668;
  wire [799:0] n23670;
  wire [24:0] n23671;
  wire [799:0] n23673;
  wire [24:0] n23674;
  assign \rdata[state]  = n23286; //(module output)
  assign \rdata[phase]  = n23287; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = ss_mem_ready; //(module output)
  // upstream/rtl/VM2413/envelopememory:37
  assign n23284 = {\wdata[phase] , \wdata[state] };
  // upstream/rtl/VM2413/envelopememory:37
  assign n23286 = n23416[1:0]; // extract
  // upstream/rtl/VM2413/envelopememory:37
  assign n23287 = n23416[24:2]; // extract
  // upstream/rtl/VM2413/envelopememory:61
  assign egdata_set = n23419; // (signal)
  // upstream/rtl/VM2413/envelopememory:63
  assign ss_local_data = n23412;
  // upstream/rtl/VM2413/envelopememory:64
  assign ss_mem_active = n23387; // (signal)
  // upstream/rtl/VM2413/envelopememory:65
  assign ss_mem_index = n23400; // (signal)
  // upstream/rtl/VM2413/envelopememory:66
  assign ss_mem_ready = n23420;
  initial
    n23420 = 1'b0;
  // upstream/rtl/VM2413/envelopememory:67
  assign ss_mem_vector = n23409; // (signal)
  // upstream/rtl/VM2413/envelopememory:73
  assign n23292_init_slot = n23422;
  initial
    n23422 = 5'b00000;
  // upstream/rtl/VM2413/envelopememory:84
  assign n23296 = {27'b0, n23292_init_slot};  // uext
  // upstream/rtl/VM2413/envelopememory:84
  assign n23298 = n23296 == 32'b00000000000000000000000000010010;
  // upstream/rtl/VM2413/envelopememory:84
  assign n23301 = n23298 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/envelopememory:85
  assign n23303 = ~ss_hold;
  // upstream/rtl/VM2413/envelopememory:86
  assign n23304 = {27'b0, n23292_init_slot};  // uext
  // upstream/rtl/VM2413/envelopememory:86
  assign n23306 = n23304 != 32'b00000000000000000000000000010010;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23308 = 5'b10001 - n23292_init_slot;
  // upstream/rtl/VM2413/envelopememory:88
  assign n23312 = {27'b0, n23292_init_slot};  // uext
  // upstream/rtl/VM2413/envelopememory:88
  assign n23314 = n23312 + 32'b00000000000000000000000000000001;
  // upstream/rtl/VM2413/envelopememory:88
  assign n23315 = n23314[4:0];  // trunc
  // upstream/rtl/VM2413/envelopememory:90
  assign n23318 = 5'b10001 - waddr;
  // upstream/rtl/VM2413/vm2413:215
  assign n23325 = n23284[1:0]; // extract
  // upstream/rtl/VM2413/vm2413:215
  assign n23326 = n23284[24:2]; // extract
  // upstream/rtl/VM2413/vm2413:215
  assign n23327 = {n23325, n23326};
  // upstream/rtl/VM2413/envelopememory:89
  assign n23329 = wr ? n23586 : egdata_set;
  // upstream/rtl/VM2413/envelopememory:86
  assign n23330 = n23306 ? n23504 : n23329;
  // upstream/rtl/VM2413/envelopememory:93
  assign n23332 = ss_mem_active & ss_write;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23334 = 5'b10001 - ss_mem_index;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23336 = ss_wdata[24:0]; // extract
  // upstream/rtl/VM2413/envelopememory:93
  assign n23338 = n23332 ? n23668 : egdata_set;
  // upstream/rtl/VM2413/envelopememory:85
  assign n23339 = n23303 ? n23330 : n23338;
  // upstream/rtl/VM2413/envelopememory:85
  assign n23340 = n23306 & n23303;
  // upstream/rtl/VM2413/envelopememory:96
  assign n23343 = 5'b10001 - ss_mem_index;
  // upstream/rtl/VM2413/vm2413:220
  assign n23350 = n23671[24:23]; // extract
  // upstream/rtl/VM2413/vm2413:221
  assign n23351 = n23671[22:0]; // extract
  // upstream/rtl/VM2413/vm2413:220
  assign n23352 = {n23351, n23350};
  // upstream/rtl/VM2413/envelopememory:96
  assign n23356 = 5'b10001 - raddr;
  // upstream/rtl/VM2413/vm2413:220
  assign n23363 = n23674[24:23]; // extract
  // upstream/rtl/VM2413/vm2413:221
  assign n23364 = n23674[22:0]; // extract
  // upstream/rtl/VM2413/vm2413:220
  assign n23365 = {n23364, n23363};
  // upstream/rtl/VM2413/envelopememory:96
  assign n23366 = ss_mem_active ? n23352 : n23365;
  // upstream/rtl/VM2413/envelopememory:101
  assign n23379 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/envelopememory:101
  assign n23381 = $signed(n23379) >= $signed(32'b00000000000000000000000000011111);
  // upstream/rtl/VM2413/envelopememory:101
  assign n23382 = n23381 & ss_hold;
  // upstream/rtl/VM2413/envelopememory:101
  assign n23383 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/envelopememory:101
  assign n23385 = $signed(n23383) <= $signed(32'b00000000000000000000000000110000);
  // upstream/rtl/VM2413/envelopememory:101
  assign n23386 = n23385 & n23382;
  // upstream/rtl/VM2413/envelopememory:101
  assign n23387 = n23386 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/envelopememory:102
  assign n23389 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/envelopememory:102
  assign n23391 = n23389 - 32'b00000000000000000000000000011111;
  // upstream/rtl/VM2413/envelopememory:102
  assign n23392 = n23391[4:0];  // trunc
  // upstream/rtl/VM2413/envelopememory:102
  assign n23393 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/envelopememory:102
  assign n23395 = $signed(n23393) >= $signed(32'b00000000000000000000000000011111);
  // upstream/rtl/VM2413/envelopememory:102
  assign n23396 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/envelopememory:102
  assign n23398 = $signed(n23396) <= $signed(32'b00000000000000000000000000110000);
  // upstream/rtl/VM2413/envelopememory:102
  assign n23399 = n23398 & n23395;
  // upstream/rtl/VM2413/envelopememory:102
  assign n23400 = n23399 ? n23392 : 5'b00000;
  // upstream/rtl/VM2413/vm2413:215
  assign n23407 = n23416[1:0]; // extract
  // upstream/rtl/VM2413/vm2413:215
  assign n23408 = n23416[24:2]; // extract
  // upstream/rtl/VM2413/vm2413:215
  assign n23409 = {n23407, n23408};
  // upstream/rtl/VM2413/envelopememory:104
  assign n23411 = {7'b0000000, ss_mem_vector};
  // upstream/rtl/VM2413/envelopememory:104
  assign n23412 = ss_mem_active ? n23411 : 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/envelopememory:45
  assign n23414 = ~reset;
  // upstream/rtl/VM2413/envelopememory:82
  assign n23415 = n23414 ? n23366 : n23416;
  // upstream/rtl/VM2413/envelopememory:82
  always @(posedge clk)
    n23416 <= n23415;
  // upstream/rtl/VM2413/envelopememory:61
  assign n23417 = ~reset;
  // upstream/rtl/VM2413/envelopememory:82
  assign n23418 = n23417 ? n23339 : egdata_set;
  // upstream/rtl/VM2413/envelopememory:82
  always @(posedge clk)
    n23419 <= n23418;
  // upstream/rtl/VM2413/envelopememory:82
  always @(posedge clk or posedge reset)
    if (reset)
      n23420 <= 1'b0;
    else
      n23420 <= n23301;
  // upstream/rtl/VM2413/envelopememory:82
  assign n23421 = n23340 ? n23315 : n23292_init_slot;
  // upstream/rtl/VM2413/envelopememory:82
  always @(posedge clk or posedge reset)
    if (reset)
      n23422 <= 5'b00000;
    else
      n23422 <= n23421;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23423 = n23308[4]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23424 = ~n23423;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23425 = n23308[3]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23426 = ~n23425;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23427 = n23424 & n23426;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23428 = n23424 & n23425;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23429 = n23423 & n23426;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23430 = n23308[2]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23431 = ~n23430;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23432 = n23427 & n23431;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23433 = n23427 & n23430;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23434 = n23428 & n23431;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23435 = n23428 & n23430;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23436 = n23429 & n23431;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23437 = n23308[1]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23438 = ~n23437;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23439 = n23432 & n23438;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23440 = n23432 & n23437;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23441 = n23433 & n23438;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23442 = n23433 & n23437;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23443 = n23434 & n23438;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23444 = n23434 & n23437;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23445 = n23435 & n23438;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23446 = n23435 & n23437;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23447 = n23436 & n23438;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23448 = n23308[0]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23449 = ~n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23450 = n23439 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23451 = n23439 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23452 = n23440 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23453 = n23440 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23454 = n23441 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23455 = n23441 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23456 = n23442 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23457 = n23442 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23458 = n23443 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23459 = n23443 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23460 = n23444 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23461 = n23444 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23462 = n23445 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23463 = n23445 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23464 = n23446 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23465 = n23446 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23466 = n23447 & n23449;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23467 = n23447 & n23448;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23468 = egdata_set[24:0]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23469 = n23450 ? 25'b1111111111111111111111111 : n23468;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23470 = egdata_set[49:25]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23471 = n23451 ? 25'b1111111111111111111111111 : n23470;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23472 = egdata_set[74:50]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23473 = n23452 ? 25'b1111111111111111111111111 : n23472;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23474 = egdata_set[99:75]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23475 = n23453 ? 25'b1111111111111111111111111 : n23474;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23476 = egdata_set[124:100]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23477 = n23454 ? 25'b1111111111111111111111111 : n23476;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23478 = egdata_set[149:125]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23479 = n23455 ? 25'b1111111111111111111111111 : n23478;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23480 = egdata_set[174:150]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23481 = n23456 ? 25'b1111111111111111111111111 : n23480;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23482 = egdata_set[199:175]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23483 = n23457 ? 25'b1111111111111111111111111 : n23482;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23484 = egdata_set[224:200]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23485 = n23458 ? 25'b1111111111111111111111111 : n23484;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23486 = egdata_set[249:225]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23487 = n23459 ? 25'b1111111111111111111111111 : n23486;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23488 = egdata_set[274:250]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23489 = n23460 ? 25'b1111111111111111111111111 : n23488;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23490 = egdata_set[299:275]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23491 = n23461 ? 25'b1111111111111111111111111 : n23490;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23492 = egdata_set[324:300]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23493 = n23462 ? 25'b1111111111111111111111111 : n23492;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23494 = egdata_set[349:325]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23495 = n23463 ? 25'b1111111111111111111111111 : n23494;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23496 = egdata_set[374:350]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23497 = n23464 ? 25'b1111111111111111111111111 : n23496;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23498 = egdata_set[399:375]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23499 = n23465 ? 25'b1111111111111111111111111 : n23498;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23500 = egdata_set[424:400]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23501 = n23466 ? 25'b1111111111111111111111111 : n23500;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23502 = egdata_set[449:425]; // extract
  // upstream/rtl/VM2413/envelopememory:87
  assign n23503 = n23467 ? 25'b1111111111111111111111111 : n23502;
  // upstream/rtl/VM2413/envelopememory:87
  assign n23504 = {n23503, n23501, n23499, n23497, n23495, n23493, n23491, n23489, n23487, n23485, n23483, n23481, n23479, n23477, n23475, n23473, n23471, n23469};
  // upstream/rtl/VM2413/envelopememory:90
  assign n23505 = n23318[4]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23506 = ~n23505;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23507 = n23318[3]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23508 = ~n23507;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23509 = n23506 & n23508;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23510 = n23506 & n23507;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23511 = n23505 & n23508;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23512 = n23318[2]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23513 = ~n23512;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23514 = n23509 & n23513;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23515 = n23509 & n23512;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23516 = n23510 & n23513;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23517 = n23510 & n23512;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23518 = n23511 & n23513;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23519 = n23318[1]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23520 = ~n23519;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23521 = n23514 & n23520;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23522 = n23514 & n23519;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23523 = n23515 & n23520;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23524 = n23515 & n23519;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23525 = n23516 & n23520;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23526 = n23516 & n23519;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23527 = n23517 & n23520;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23528 = n23517 & n23519;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23529 = n23518 & n23520;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23530 = n23318[0]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23531 = ~n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23532 = n23521 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23533 = n23521 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23534 = n23522 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23535 = n23522 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23536 = n23523 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23537 = n23523 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23538 = n23524 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23539 = n23524 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23540 = n23525 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23541 = n23525 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23542 = n23526 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23543 = n23526 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23544 = n23527 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23545 = n23527 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23546 = n23528 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23547 = n23528 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23548 = n23529 & n23531;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23549 = n23529 & n23530;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23550 = egdata_set[24:0]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23551 = n23532 ? n23327 : n23550;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23552 = egdata_set[49:25]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23553 = n23533 ? n23327 : n23552;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23554 = egdata_set[74:50]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23555 = n23534 ? n23327 : n23554;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23556 = egdata_set[99:75]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23557 = n23535 ? n23327 : n23556;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23558 = egdata_set[124:100]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23559 = n23536 ? n23327 : n23558;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23560 = egdata_set[149:125]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23561 = n23537 ? n23327 : n23560;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23562 = egdata_set[174:150]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23563 = n23538 ? n23327 : n23562;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23564 = egdata_set[199:175]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23565 = n23539 ? n23327 : n23564;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23566 = egdata_set[224:200]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23567 = n23540 ? n23327 : n23566;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23568 = egdata_set[249:225]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23569 = n23541 ? n23327 : n23568;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23570 = egdata_set[274:250]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23571 = n23542 ? n23327 : n23570;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23572 = egdata_set[299:275]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23573 = n23543 ? n23327 : n23572;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23574 = egdata_set[324:300]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23575 = n23544 ? n23327 : n23574;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23576 = egdata_set[349:325]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23577 = n23545 ? n23327 : n23576;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23578 = egdata_set[374:350]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23579 = n23546 ? n23327 : n23578;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23580 = egdata_set[399:375]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23581 = n23547 ? n23327 : n23580;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23582 = egdata_set[424:400]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23583 = n23548 ? n23327 : n23582;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23584 = egdata_set[449:425]; // extract
  // upstream/rtl/VM2413/envelopememory:90
  assign n23585 = n23549 ? n23327 : n23584;
  // upstream/rtl/VM2413/envelopememory:90
  assign n23586 = {n23585, n23583, n23581, n23579, n23577, n23575, n23573, n23571, n23569, n23567, n23565, n23563, n23561, n23559, n23557, n23555, n23553, n23551};
  // upstream/rtl/VM2413/envelopememory:94
  assign n23587 = n23334[4]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23588 = ~n23587;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23589 = n23334[3]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23590 = ~n23589;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23591 = n23588 & n23590;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23592 = n23588 & n23589;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23593 = n23587 & n23590;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23594 = n23334[2]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23595 = ~n23594;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23596 = n23591 & n23595;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23597 = n23591 & n23594;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23598 = n23592 & n23595;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23599 = n23592 & n23594;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23600 = n23593 & n23595;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23601 = n23334[1]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23602 = ~n23601;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23603 = n23596 & n23602;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23604 = n23596 & n23601;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23605 = n23597 & n23602;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23606 = n23597 & n23601;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23607 = n23598 & n23602;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23608 = n23598 & n23601;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23609 = n23599 & n23602;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23610 = n23599 & n23601;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23611 = n23600 & n23602;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23612 = n23334[0]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23613 = ~n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23614 = n23603 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23615 = n23603 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23616 = n23604 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23617 = n23604 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23618 = n23605 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23619 = n23605 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23620 = n23606 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23621 = n23606 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23622 = n23607 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23623 = n23607 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23624 = n23608 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23625 = n23608 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23626 = n23609 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23627 = n23609 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23628 = n23610 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23629 = n23610 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23630 = n23611 & n23613;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23631 = n23611 & n23612;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23632 = egdata_set[24:0]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23633 = n23614 ? n23336 : n23632;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23634 = egdata_set[49:25]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23635 = n23615 ? n23336 : n23634;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23636 = egdata_set[74:50]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23637 = n23616 ? n23336 : n23636;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23638 = egdata_set[99:75]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23639 = n23617 ? n23336 : n23638;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23640 = egdata_set[124:100]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23641 = n23618 ? n23336 : n23640;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23642 = egdata_set[149:125]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23643 = n23619 ? n23336 : n23642;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23644 = egdata_set[174:150]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23645 = n23620 ? n23336 : n23644;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23646 = egdata_set[199:175]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23647 = n23621 ? n23336 : n23646;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23648 = egdata_set[224:200]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23649 = n23622 ? n23336 : n23648;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23650 = egdata_set[249:225]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23651 = n23623 ? n23336 : n23650;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23652 = egdata_set[274:250]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23653 = n23624 ? n23336 : n23652;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23654 = egdata_set[299:275]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23655 = n23625 ? n23336 : n23654;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23656 = egdata_set[324:300]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23657 = n23626 ? n23336 : n23656;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23658 = egdata_set[349:325]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23659 = n23627 ? n23336 : n23658;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23660 = egdata_set[374:350]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23661 = n23628 ? n23336 : n23660;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23662 = egdata_set[399:375]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23663 = n23629 ? n23336 : n23662;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23664 = egdata_set[424:400]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23665 = n23630 ? n23336 : n23664;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23666 = egdata_set[449:425]; // extract
  // upstream/rtl/VM2413/envelopememory:94
  assign n23667 = n23631 ? n23336 : n23666;
  // upstream/rtl/VM2413/envelopememory:94
  assign n23668 = {n23667, n23665, n23663, n23661, n23659, n23657, n23655, n23653, n23651, n23649, n23647, n23645, n23643, n23641, n23639, n23637, n23635, n23633};
  // upstream/rtl/VM2413/envelopememory:96
  assign n23670 = {350'bX, egdata_set};
  // upstream/rtl/VM2413/envelopememory:96
  assign n23671 = n23670[n23343 * 25 +: 25]; //(Bmux)
  // upstream/rtl/VM2413/envelopememory:96
  assign n23673 = {350'bX, egdata_set};
  // upstream/rtl/VM2413/envelopememory:96
  assign n23674 = n23673[n23356 * 25 +: 25]; //(Bmux)
endmodule
