// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module envelopegenerator_Brtl
  (input  clk,
   input  reset,
   input  clkena,
   input  [4:0] slot,
   input  [1:0] stage,
   input  rhythm,
   input  am,
   input  [6:0] tl,
   input  [3:0] ar,
   input  [3:0] dr,
   input  [3:0] sl,
   input  [3:0] rr,
   input  [3:0] rks,
   input  key,
   output [12:0] egout,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [4:0] rslot;
  wire [24:0] memin;
  wire [24:0] memout;
  wire memwr;
  wire [21:0] aridx;
  wire [12:0] ardata;
  wire [31:0] ss_local_data;
  wire [31:0] ss_u_envelope_memory_data;
  wire ss_u_envelope_memory_ready;
  wire [31:0] ss_u_attack_table_data;
  wire ss_u_attack_table_ready;
  wire [12:0] u_attack_table_n11323;
  wire [31:0] u_attack_table_n11324;
  wire u_attack_table_n11325;
  wire [24:0] u_envelope_memory_n11332;
  wire [31:0] u_envelope_memory_n11333;
  wire u_envelope_memory_n11334;
  wire [1:0] \u_envelope_memory.rdata[state] ;
  wire [22:0] \u_envelope_memory.rdata[phase] ;
  wire [1:0] n11335;
  wire [22:0] n11336;
  wire [24:0] n11337;
  wire [17:0] n11344_lastkey;
  wire [4:0] n11344_rm;
  wire [19:0] n11344_amphase;
  wire [22:0] n11344_egphase;
  wire [1:0] n11344_egstate;
  wire [17:0] n11344_ntable;
  wire [21:0] n11367;
  wire n11368;
  wire n11369;
  wire [1:0] n11375;
  wire [22:0] n11376;
  wire [24:0] n11377;
  wire [31:0] n11378;
  wire n11380;
  wire n11382;
  wire n11384;
  wire n11386;
  wire n11388;
  wire [4:0] n11389;
  wire [4:0] n11390;
  wire [4:0] n11391;
  wire [4:0] n11392;
  wire [4:0] n11393;
  reg [4:0] n11395;
  wire [7:0] n11396;
  wire [7:0] n11397;
  wire [7:0] n11398;
  wire [7:0] n11399;
  wire [7:0] n11400;
  reg [7:0] n11402;
  wire [4:0] n11403;
  wire [4:0] n11404;
  wire [4:0] n11405;
  wire [4:0] n11406;
  wire [4:0] n11407;
  reg [4:0] n11409;
  wire [1:0] n11410;
  wire [1:0] n11411;
  wire [1:0] n11412;
  wire [1:0] n11413;
  reg [1:0] n11415;
  wire [2:0] n11416;
  wire [2:0] n11417;
  wire [2:0] n11418;
  reg [2:0] n11420;
  wire [1:0] n11421;
  wire [1:0] n11422;
  reg [1:0] n11424;
  wire [4:0] n11425;
  wire [4:0] n11426;
  reg [4:0] n11428;
  wire n11429;
  reg n11431;
  wire [30:0] n11432;
  wire [30:0] n11434;
  wire [31:0] n11435;
  wire [4:0] n11436;
  wire [1:0] n11443;
  wire [22:0] n11444;
  wire [24:0] n11445;
  wire n11446;
  wire n11448;
  wire [12:0] n11449;
  wire [17:0] n11450;
  wire n11452;
  wire [19:0] n11453;
  wire n11455;
  wire [22:0] n11456;
  wire [1:0] n11457;
  wire n11459;
  wire [17:0] n11460;
  wire n11462;
  wire [4:0] n11463;
  reg [12:0] n11464;
  reg [4:0] n11465;
  reg [24:0] n11466;
  reg n11467;
  reg [17:0] n11468;
  reg [19:0] n11469;
  reg [22:0] n11470;
  reg [1:0] n11471;
  reg [17:0] n11472;
  wire [12:0] n11482;
  wire [4:0] n11483;
  wire [24:0] n11484;
  wire n11485;
  wire [17:0] n11486;
  wire [19:0] n11487;
  wire [22:0] n11488;
  wire [1:0] n11489;
  wire [17:0] n11490;
  wire n11500;
  wire n11501;
  wire n11502;
  wire n11503;
  wire n11504;
  wire n11505;
  wire n11506;
  wire n11507;
  wire n11508;
  wire [30:0] n11519;
  localparam [31:0] n11520 = 32'b00000000000000000000000000000000;
  wire n11521;
  wire [31:0] n11522;
  wire n11523;
  wire n11525;
  wire n11527;
  wire [4:0] n11529;
  wire [4:0] n11531;
  wire [4:0] n11532;
  wire n11533;
  wire [16:0] n11534;
  wire n11535;
  wire [17:0] n11536;
  wire n11537;
  wire n11538;
  wire [17:0] n11539;
  wire n11540;
  wire n11541;
  wire [19:0] n11544;
  wire [4:0] n11545;
  wire n11547;
  wire [4:0] n11549;
  wire [4:0] n11550;
  wire [14:0] n11551;
  wire n11553;
  wire [1:0] n11554;
  wire [22:0] n11555;
  wire n11557;
  wire n11559;
  wire [4:0] n11561;
  wire [8:0] n11563;
  wire [14:0] n11565;
  wire [14:0] n11567;
  wire [14:0] n11568;
  wire n11570;
  wire [4:0] n11572;
  wire [8:0] n11574;
  wire [14:0] n11576;
  wire [12:0] n11577;
  wire [14:0] n11579;
  wire [14:0] n11580;
  wire n11582;
  wire [4:0] n11584;
  wire [8:0] n11586;
  wire [14:0] n11588;
  wire [12:0] n11589;
  wire [14:0] n11591;
  wire [14:0] n11592;
  wire n11594;
  wire n11598;
  wire [3:0] n11599;
  reg [4:0] n11601;
  wire [12:0] n11602;
  wire [12:0] n11603;
  wire [12:0] n11604;
  reg [12:0] n11606;
  wire [1:0] n11607;
  wire [1:0] n11608;
  wire [1:0] n11609;
  reg [1:0] n11611;
  wire [17:0] n11612;
  wire n11613;
  wire [31:0] n11614;
  wire [31:0] n11616;
  wire n11618;
  wire n11619;
  wire n11620;
  wire [14:0] n11621;
  wire [14:0] n11623;
  wire [14:0] n11624;
  wire [14:0] n11625;
  wire [19:0] n11626;
  wire n11627;
  wire n11628;
  wire [19:0] n11629;
  wire [9:0] n11630;
  wire [9:0] n11632;
  wire [14:0] n11634;
  wire [14:0] n11635;
  wire [19:0] n11636;
  wire [9:0] n11637;
  wire [9:0] n11639;
  wire [14:0] n11641;
  wire [14:0] n11642;
  wire [14:0] n11643;
  wire [14:0] n11644;
  wire [1:0] n11645;
  wire n11647;
  wire [12:0] n11648;
  wire [12:0] n11650;
  wire n11652;
  wire [1:0] n11653;
  wire [4:0] n11654;
  wire [4:0] n11655;
  wire n11656;
  wire [3:0] n11658;
  wire [3:0] n11659;
  wire n11660;
  localparam [17:0] n11661 = 18'b000000000000000000;
  wire [1:0] n11662;
  wire [2:0] n11664;
  wire [5:0] n11667;
  wire [5:0] n11668;
  wire [16:0] n11669;
  wire [4:0] n11670;
  wire [3:0] n11671;
  wire [22:0] n11672;
  wire [22:0] n11673;
  wire [22:0] n11674;
  wire n11676;
  wire [1:0] n11678;
  wire [2:0] n11680;
  wire [4:0] n11681;
  wire [3:0] n11682;
  wire [3:0] n11685;
  wire [22:0] n11686;
  wire [22:0] n11687;
  wire [22:0] n11688;
  wire n11690;
  wire n11692;
  wire n11693;
  wire n11695;
  wire [2:0] n11696;
  reg [22:0] n11698;
  wire [4:0] n11701;
  wire [4:0] n11702;
  wire [22:0] n11703;
  wire n11705;
  wire [22:0] n11707;
  wire [1:0] n11709;
  wire n11711;
  wire [4:0] n11712;
  wire [4:0] n11714;
  wire n11715;
  wire [1:0] n11717;
  wire n11719;
  wire [4:0] n11720;
  wire n11722;
  wire [1:0] n11724;
  wire n11726;
  wire n11728;
  wire [3:0] n11729;
  reg [22:0] n11732;
  reg [1:0] n11734;
  wire n11738;
  wire n11739;
  wire n11745;
  wire n11746;
  wire n11748;
  wire n11749;
  wire [1:0] n11751;
  wire [22:0] n11752;
  wire [22:0] n11753;
  wire [1:0] n11755;
  wire [24:0] n11759;
  wire n11761;
  wire n11763;
  wire [12:0] n11764;
  wire [24:0] n11765;
  wire n11767;
  wire [17:0] n11768;
  wire [4:0] n11769;
  wire [22:0] n11771;
  wire [1:0] n11772;
  wire [12:0] n11774;
  wire [24:0] n11775;
  wire n11776;
  wire [17:0] n11777;
  wire [4:0] n11778;
  wire [22:0] n11780;
  wire [1:0] n11781;
  wire [12:0] n11783;
  wire [24:0] n11784;
  wire n11785;
  wire [17:0] n11786;
  wire [4:0] n11787;
  wire [22:0] n11789;
  wire [1:0] n11790;
  wire [12:0] n11792;
  wire [24:0] n11793;
  wire n11794;
  wire [17:0] n11795;
  wire [19:0] n11798;
  wire [19:0] n11799;
  wire [22:0] n11800;
  wire [1:0] n11801;
  wire [17:0] n11803;
  wire [17:0] n11804;
  wire n11805;
  wire n11806;
  wire n11807;
  wire n11808;
  wire n11809;
  wire n11810;
  wire n11812;
  wire n11813;
  wire n11814;
  wire n11816;
  wire [19:0] n11856;
  wire [31:0] n11876;
  wire [31:0] n11877;
  wire n11879;
  wire n11880;
  wire n11881;
  wire [12:0] n11882;
  reg [12:0] n11883;
  reg [4:0] n11884;
  wire n11885;
  wire [24:0] n11886;
  reg [24:0] n11887;
  reg n11888;
  wire n11889;
  wire [21:0] n11890;
  reg [21:0] n11891;
  reg [31:0] n11892;
  reg [17:0] n11893;
  wire [4:0] n11894;
  reg [4:0] n11895;
  reg [19:0] n11896;
  reg [22:0] n11897;
  reg [1:0] n11898;
  reg [17:0] n11899;
  wire [31:0] n11901;
  wire n11902;
  wire [31:0] n11904;
  wire n11905;
  wire n11906;
  wire n11907;
  wire n11908;
  wire n11909;
  wire n11910;
  wire n11911;
  wire n11912;
  wire n11913;
  wire n11914;
  wire n11915;
  wire n11916;
  wire n11917;
  wire n11918;
  wire n11919;
  wire n11920;
  wire n11921;
  wire n11922;
  wire n11923;
  wire n11924;
  wire n11925;
  wire n11926;
  wire n11927;
  wire n11928;
  wire n11929;
  wire n11930;
  wire n11931;
  wire n11932;
  wire n11933;
  wire n11934;
  wire n11935;
  wire n11936;
  wire n11937;
  wire n11938;
  wire n11939;
  wire n11940;
  wire n11941;
  wire n11942;
  wire n11943;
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
  wire n11954;
  wire n11955;
  wire n11956;
  wire n11957;
  wire n11958;
  wire n11959;
  wire n11960;
  wire n11961;
  wire n11962;
  wire n11963;
  wire n11964;
  wire n11965;
  wire n11966;
  wire n11967;
  wire n11968;
  wire n11969;
  wire n11970;
  wire n11971;
  wire n11972;
  wire n11973;
  wire n11974;
  wire n11975;
  wire n11976;
  wire n11977;
  wire n11978;
  wire n11979;
  wire n11980;
  wire n11981;
  wire n11982;
  wire n11983;
  wire n11984;
  wire n11985;
  wire n11986;
  wire [17:0] n11987;
  assign egout = n11883; //(module output)
  assign ss_rdata = n11877; //(module output)
  assign ss_initialized = n11880; //(module output)
  // upstream/rtl/VM2413/envelopegenerator:117
  assign rslot = n11884; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:118
  assign memin = n11887; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:119
  assign memout = u_envelope_memory_n11332; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:120
  assign memwr = n11888; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:122
  assign aridx = n11891; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:123
  assign ardata = u_attack_table_n11323; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:124
  assign ss_local_data = n11892;
  initial
    n11892 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/envelopegenerator:125
  assign ss_u_envelope_memory_data = u_envelope_memory_n11333; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:126
  assign ss_u_envelope_memory_ready = u_envelope_memory_n11334; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:127
  assign ss_u_attack_table_data = u_attack_table_n11324; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:128
  assign ss_u_attack_table_ready = u_attack_table_n11325; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:133
  attacktable_Brtl u_attack_table (
    .clk(clk),
    .clkena(clkena),
    .addr(aridx),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .data(u_attack_table_n11323),
    .ss_rdata(u_attack_table_n11324),
    .ss_initialized(u_attack_table_n11325));
  // upstream/rtl/VM2413/envelopegenerator:150
  assign u_envelope_memory_n11332 = n11337; // (signal)
  // upstream/rtl/VM2413/envelopegenerator:142
  envelopememory_Brtl u_envelope_memory (
    .clk(clk),
    .reset(reset),
    .waddr(slot),
    .wr(memwr),
    .\wdata[state] (n11335),
    .\wdata[phase] (n11336),
    .raddr(rslot),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .\rdata[state] (\u_envelope_memory.rdata[state] ),
    .\rdata[phase] (\u_envelope_memory.rdata[phase] ),
    .ss_rdata(u_envelope_memory_n11333),
    .ss_initialized(u_envelope_memory_n11334));
  // upstream/rtl/VM2413/envelopegenerator:142
  assign n11335 = memin[1:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:142
  assign n11336 = memin[24:2]; // extract
  // upstream/rtl/VM2413/envelopegenerator:142
  assign n11337 = {\u_envelope_memory.rdata[phase] , \u_envelope_memory.rdata[state] };
  // upstream/rtl/VM2413/envelopegenerator:159
  assign n11344_lastkey = n11893;
  // upstream/rtl/VM2413/envelopegenerator:160
  assign n11344_rm = n11895;
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11344_amphase = n11896;
  // upstream/rtl/VM2413/envelopegenerator:163
  assign n11344_egphase = n11897;
  // upstream/rtl/VM2413/envelopegenerator:164
  assign n11344_egstate = n11898;
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11344_ntable = n11899;
  // upstream/rtl/VM2413/envelopegenerator:196
  assign n11367 = n11344_egphase[21:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11368 = ss_read | ss_write;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11369 = n11368 & ss_hold;
  // upstream/rtl/VM2413/vm2413:215
  assign n11375 = memin[1:0]; // extract
  // upstream/rtl/VM2413/vm2413:215
  assign n11376 = memin[24:2]; // extract
  // upstream/rtl/VM2413/vm2413:215
  assign n11377 = {n11375, n11376};
  // upstream/rtl/VM2413/envelopegenerator:210
  assign n11378 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/envelopegenerator:211
  assign n11380 = n11378 == 32'b00000000000000000000000001010110;
  // upstream/rtl/VM2413/envelopegenerator:215
  assign n11382 = n11378 == 32'b00000000000000000000000001010111;
  // upstream/rtl/VM2413/envelopegenerator:218
  assign n11384 = n11378 == 32'b00000000000000000000000001011000;
  // upstream/rtl/VM2413/envelopegenerator:220
  assign n11386 = n11378 == 32'b00000000000000000000000001011001;
  // upstream/rtl/VM2413/envelopegenerator:223
  assign n11388 = n11378 == 32'b00000000000000000000000001011010;
  // upstream/rtl/VM2413/envelopegenerator:210
  assign n11389 = {n11388, n11386, n11384, n11382, n11380};
  // upstream/rtl/VM2413/envelopegenerator:62
  assign n11390 = n11883[4:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11391 = n11344_amphase[4:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:163
  assign n11392 = n11344_egphase[4:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11393 = n11344_ntable[4:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:210
  always @*
    case (n11389)
      5'b10000: n11395 = n11393;
      5'b01000: n11395 = n11392;
      5'b00100: n11395 = n11391;
      5'b00010: n11395 = n11390;
      5'b00001: n11395 = rslot;
      default: n11395 = 5'b00000;
    endcase
  // upstream/rtl/VM2413/vm2413:215
  assign n11396 = n11377[7:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:62
  assign n11397 = n11883[12:5]; // extract
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11398 = n11344_amphase[12:5]; // extract
  // upstream/rtl/VM2413/envelopegenerator:163
  assign n11399 = n11344_egphase[12:5]; // extract
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11400 = n11344_ntable[12:5]; // extract
  // upstream/rtl/VM2413/envelopegenerator:210
  always @*
    case (n11389)
      5'b10000: n11402 = n11400;
      5'b01000: n11402 = n11399;
      5'b00100: n11402 = n11398;
      5'b00010: n11402 = n11397;
      5'b00001: n11402 = n11396;
      default: n11402 = 8'b00000000;
    endcase
  // upstream/rtl/VM2413/vm2413:215
  assign n11403 = n11377[12:8]; // extract
  // upstream/rtl/VM2413/envelopegenerator:159
  assign n11404 = n11344_lastkey[4:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11405 = n11344_amphase[17:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:163
  assign n11406 = n11344_egphase[17:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11407 = n11344_ntable[17:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:210
  always @*
    case (n11389)
      5'b10000: n11409 = n11407;
      5'b01000: n11409 = n11406;
      5'b00100: n11409 = n11405;
      5'b00010: n11409 = n11404;
      5'b00001: n11409 = n11403;
      default: n11409 = 5'b00000;
    endcase
  // upstream/rtl/VM2413/vm2413:215
  assign n11410 = n11377[14:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:159
  assign n11411 = n11344_lastkey[6:5]; // extract
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11412 = n11344_amphase[19:18]; // extract
  // upstream/rtl/VM2413/envelopegenerator:163
  assign n11413 = n11344_egphase[19:18]; // extract
  // upstream/rtl/VM2413/envelopegenerator:210
  always @*
    case (n11389)
      5'b10000: n11415 = 2'b00;
      5'b01000: n11415 = n11413;
      5'b00100: n11415 = n11412;
      5'b00010: n11415 = n11411;
      5'b00001: n11415 = n11410;
      default: n11415 = 2'b00;
    endcase
  // upstream/rtl/VM2413/vm2413:215
  assign n11416 = n11377[17:15]; // extract
  // upstream/rtl/VM2413/envelopegenerator:159
  assign n11417 = n11344_lastkey[9:7]; // extract
  // upstream/rtl/VM2413/envelopegenerator:163
  assign n11418 = n11344_egphase[22:20]; // extract
  // upstream/rtl/VM2413/envelopegenerator:210
  always @*
    case (n11389)
      5'b10000: n11420 = 3'b000;
      5'b01000: n11420 = n11418;
      5'b00100: n11420 = 3'b000;
      5'b00010: n11420 = n11417;
      5'b00001: n11420 = n11416;
      default: n11420 = 3'b000;
    endcase
  // upstream/rtl/VM2413/vm2413:215
  assign n11421 = n11377[19:18]; // extract
  // upstream/rtl/VM2413/envelopegenerator:159
  assign n11422 = n11344_lastkey[11:10]; // extract
  // upstream/rtl/VM2413/envelopegenerator:210
  always @*
    case (n11389)
      5'b10000: n11424 = 2'b00;
      5'b01000: n11424 = n11344_egstate;
      5'b00100: n11424 = 2'b00;
      5'b00010: n11424 = n11422;
      5'b00001: n11424 = n11421;
      default: n11424 = 2'b00;
    endcase
  // upstream/rtl/VM2413/vm2413:215
  assign n11425 = n11377[24:20]; // extract
  // upstream/rtl/VM2413/envelopegenerator:159
  assign n11426 = n11344_lastkey[16:12]; // extract
  // upstream/rtl/VM2413/envelopegenerator:210
  always @*
    case (n11389)
      5'b10000: n11428 = 5'b00000;
      5'b01000: n11428 = 5'b00000;
      5'b00100: n11428 = 5'b00000;
      5'b00010: n11428 = n11426;
      5'b00001: n11428 = n11425;
      default: n11428 = 5'b00000;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:159
  assign n11429 = n11344_lastkey[17]; // extract
  // upstream/rtl/VM2413/envelopegenerator:210
  always @*
    case (n11389)
      5'b10000: n11431 = 1'b0;
      5'b01000: n11431 = 1'b0;
      5'b00100: n11431 = 1'b0;
      5'b00010: n11431 = n11429;
      5'b00001: n11431 = memwr;
      default: n11431 = 1'b0;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:209
  assign n11432 = {n11431, n11428, n11424, n11420, n11415, n11409, n11402, n11395};
  // upstream/rtl/VM2413/envelopegenerator:209
  assign n11434 = ss_read ? n11432 : 31'b0000000000000000000000000000000;
  // upstream/rtl/VM2413/envelopegenerator:228
  assign n11435 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/envelopegenerator:230
  assign n11436 = ss_wdata[4:0]; // extract
  // upstream/rtl/VM2413/vm2413:220
  assign n11443 = ss_wdata[29:28]; // extract
  // upstream/rtl/VM2413/vm2413:221
  assign n11444 = ss_wdata[27:5]; // extract
  // upstream/rtl/VM2413/vm2413:220
  assign n11445 = {n11444, n11443};
  // upstream/rtl/VM2413/envelopegenerator:234
  assign n11446 = ss_wdata[30]; // extract
  // upstream/rtl/VM2413/envelopegenerator:229
  assign n11448 = n11435 == 32'b00000000000000000000000001010110;
  // upstream/rtl/VM2413/envelopegenerator:237
  assign n11449 = ss_wdata[12:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:239
  assign n11450 = ss_wdata[30:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:236
  assign n11452 = n11435 == 32'b00000000000000000000000001010111;
  // upstream/rtl/VM2413/envelopegenerator:242
  assign n11453 = ss_wdata[19:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:241
  assign n11455 = n11435 == 32'b00000000000000000000000001011000;
  // upstream/rtl/VM2413/envelopegenerator:245
  assign n11456 = ss_wdata[22:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:247
  assign n11457 = ss_wdata[24:23]; // extract
  // upstream/rtl/VM2413/envelopegenerator:244
  assign n11459 = n11435 == 32'b00000000000000000000000001011001;
  // upstream/rtl/VM2413/envelopegenerator:250
  assign n11460 = ss_wdata[17:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:249
  assign n11462 = n11435 == 32'b00000000000000000000000001011010;
  // upstream/rtl/VM2413/envelopegenerator:228
  assign n11463 = {n11462, n11459, n11455, n11452, n11448};
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11464 = n11883;
      5'b01000: n11464 = n11883;
      5'b00100: n11464 = n11883;
      5'b00010: n11464 = n11449;
      5'b00001: n11464 = n11883;
      default: n11464 = n11883;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11465 = rslot;
      5'b01000: n11465 = rslot;
      5'b00100: n11465 = rslot;
      5'b00010: n11465 = rslot;
      5'b00001: n11465 = n11436;
      default: n11465 = rslot;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11466 = memin;
      5'b01000: n11466 = memin;
      5'b00100: n11466 = memin;
      5'b00010: n11466 = memin;
      5'b00001: n11466 = n11445;
      default: n11466 = memin;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11467 = memwr;
      5'b01000: n11467 = memwr;
      5'b00100: n11467 = memwr;
      5'b00010: n11467 = memwr;
      5'b00001: n11467 = n11446;
      default: n11467 = memwr;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11468 = n11344_lastkey;
      5'b01000: n11468 = n11344_lastkey;
      5'b00100: n11468 = n11344_lastkey;
      5'b00010: n11468 = n11450;
      5'b00001: n11468 = n11344_lastkey;
      default: n11468 = n11344_lastkey;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11469 = n11344_amphase;
      5'b01000: n11469 = n11344_amphase;
      5'b00100: n11469 = n11453;
      5'b00010: n11469 = n11344_amphase;
      5'b00001: n11469 = n11344_amphase;
      default: n11469 = n11344_amphase;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11470 = n11344_egphase;
      5'b01000: n11470 = n11456;
      5'b00100: n11470 = n11344_egphase;
      5'b00010: n11470 = n11344_egphase;
      5'b00001: n11470 = n11344_egphase;
      default: n11470 = n11344_egphase;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11471 = n11344_egstate;
      5'b01000: n11471 = n11457;
      5'b00100: n11471 = n11344_egstate;
      5'b00010: n11471 = n11344_egstate;
      5'b00001: n11471 = n11344_egstate;
      default: n11471 = n11344_egstate;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:228
  always @*
    case (n11463)
      5'b10000: n11472 = n11460;
      5'b01000: n11472 = n11344_ntable;
      5'b00100: n11472 = n11344_ntable;
      5'b00010: n11472 = n11344_ntable;
      5'b00001: n11472 = n11344_ntable;
      default: n11472 = n11344_ntable;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11482 = n11500 ? n11464 : n11883;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11483 = n11501 ? n11465 : rslot;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11484 = n11502 ? n11466 : memin;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11485 = n11503 ? n11467 : memwr;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11486 = n11504 ? n11468 : n11344_lastkey;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11487 = n11505 ? n11469 : n11344_amphase;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11488 = n11506 ? n11470 : n11344_egphase;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11489 = n11507 ? n11471 : n11344_egstate;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11490 = n11508 ? n11472 : n11344_ntable;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11500 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11501 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11502 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11503 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11504 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11505 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11506 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11507 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11508 = ss_write & n11369;
  // upstream/rtl/VM2413/envelopegenerator:198
  assign n11519 = n11369 ? n11434 : 31'b0000000000000000000000000000000;
  // upstream/rtl/VM2413/envelopegenerator:177
  assign n11521 = n11520[31]; // extract
  // upstream/rtl/VM2413/envelopegenerator:177
  assign n11522 = {n11521, n11519};
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11523 = ~ss_hold;
  // upstream/rtl/VM2413/envelopegenerator:260
  assign n11525 = stage == 2'b10;
  // upstream/rtl/VM2413/envelopegenerator:261
  assign n11527 = slot == 5'b10001;
  // upstream/rtl/VM2413/envelopegenerator:264
  assign n11529 = slot + 5'b00001;
  // upstream/rtl/VM2413/envelopegenerator:261
  assign n11531 = n11527 ? 5'b00000 : n11529;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11532 = n11806 ? n11531 : n11483;
  // upstream/rtl/VM2413/envelopegenerator:259
  assign n11533 = n11525 & clkena;
  // upstream/rtl/VM2413/envelopegenerator:275
  assign n11534 = n11490[16:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11535 = n11490[0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11536 = {n11534, n11535};
  // upstream/rtl/VM2413/envelopegenerator:276
  assign n11537 = n11536[17]; // extract
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11538 = n11490[0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11539 = {n11534, n11538};
  // upstream/rtl/VM2413/envelopegenerator:276
  assign n11540 = n11539[14]; // extract
  // upstream/rtl/VM2413/envelopegenerator:276
  assign n11541 = n11537 ^ n11540;
  // upstream/rtl/VM2413/envelopegenerator:279
  assign n11544 = n11487 + 20'b00000000000000000001;
  // upstream/rtl/VM2413/envelopegenerator:280
  assign n11545 = n11544[19:15]; // extract
  // upstream/rtl/VM2413/envelopegenerator:280
  assign n11547 = n11545 == 5'b11111;
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11549 = n11544[19:15]; // extract
  // upstream/rtl/VM2413/envelopegenerator:280
  assign n11550 = n11547 ? 5'b00001 : n11549;
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11551 = n11544[14:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:284
  assign n11553 = stage == 2'b00;
  // upstream/rtl/VM2413/envelopegenerator:285
  assign n11554 = memout[1:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:286
  assign n11555 = memout[24:2]; // extract
  // upstream/rtl/VM2413/envelopegenerator:288
  assign n11557 = stage == 2'b01;
  // upstream/rtl/VM2413/envelopegenerator:291
  assign n11559 = stage == 2'b10;
  // upstream/rtl/VM2413/envelopegenerator:294
  assign n11561 = {1'b0, ar};
  // upstream/rtl/VM2413/envelopegenerator:295
  assign n11563 = {2'b00, tl};
  // upstream/rtl/VM2413/envelopegenerator:295
  assign n11565 = {n11563, 6'b000000};
  // upstream/rtl/VM2413/envelopegenerator:295
  assign n11567 = {2'b00, ardata};
  // upstream/rtl/VM2413/envelopegenerator:295
  assign n11568 = n11565 + n11567;
  // upstream/rtl/VM2413/envelopegenerator:293
  assign n11570 = n11489 == 2'b01;
  // upstream/rtl/VM2413/envelopegenerator:297
  assign n11572 = {1'b0, dr};
  // upstream/rtl/VM2413/envelopegenerator:298
  assign n11574 = {2'b00, tl};
  // upstream/rtl/VM2413/envelopegenerator:298
  assign n11576 = {n11574, 6'b000000};
  // upstream/rtl/VM2413/envelopegenerator:298
  assign n11577 = n11488[21:9]; // extract
  // upstream/rtl/VM2413/envelopegenerator:298
  assign n11579 = {2'b00, n11577};
  // upstream/rtl/VM2413/envelopegenerator:298
  assign n11580 = n11576 + n11579;
  // upstream/rtl/VM2413/envelopegenerator:296
  assign n11582 = n11489 == 2'b10;
  // upstream/rtl/VM2413/envelopegenerator:300
  assign n11584 = {1'b0, rr};
  // upstream/rtl/VM2413/envelopegenerator:301
  assign n11586 = {2'b00, tl};
  // upstream/rtl/VM2413/envelopegenerator:301
  assign n11588 = {n11586, 6'b000000};
  // upstream/rtl/VM2413/envelopegenerator:301
  assign n11589 = n11488[21:9]; // extract
  // upstream/rtl/VM2413/envelopegenerator:301
  assign n11591 = {2'b00, n11589};
  // upstream/rtl/VM2413/envelopegenerator:301
  assign n11592 = n11588 + n11591;
  // upstream/rtl/VM2413/envelopegenerator:299
  assign n11594 = n11489 == 2'b11;
  // upstream/rtl/VM2413/envelopegenerator:302
  assign n11598 = n11489 == 2'b00;
  // upstream/rtl/VM2413/envelopegenerator:292
  assign n11599 = {n11598, n11594, n11582, n11570};
  // upstream/rtl/VM2413/envelopegenerator:292
  always @*
    case (n11599)
      4'b1000: n11601 = n11344_rm;
      4'b0100: n11601 = n11584;
      4'b0010: n11601 = n11572;
      4'b0001: n11601 = n11561;
      default: n11601 = 5'bX;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:295
  assign n11602 = n11568[12:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:298
  assign n11603 = n11580[12:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:301
  assign n11604 = n11592[12:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:292
  always @*
    case (n11599)
      4'b1000: n11606 = 13'b1111111111111;
      4'b0100: n11606 = n11604;
      4'b0010: n11606 = n11603;
      4'b0001: n11606 = n11602;
      default: n11606 = 13'bX;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:295
  assign n11607 = n11568[14:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:298
  assign n11608 = n11580[14:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:301
  assign n11609 = n11592[14:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:292
  always @*
    case (n11599)
      4'b1000: n11611 = 2'b00;
      4'b0100: n11611 = n11609;
      4'b0010: n11611 = n11608;
      4'b0001: n11611 = n11607;
      default: n11611 = 2'bX;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:166
  assign n11612 = {n11534, n11541};
  // upstream/rtl/VM2413/envelopegenerator:308
  assign n11613 = n11612[0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:308
  assign n11614 = {27'b0, slot};  // uext
  // upstream/rtl/VM2413/envelopegenerator:308
  assign n11616 = $signed(n11614) / $signed(32'b00000000000000000000000000000010); // sdiv
  // upstream/rtl/VM2413/envelopegenerator:308
  assign n11618 = n11616 == 32'b00000000000000000000000000000111;
  // upstream/rtl/VM2413/envelopegenerator:308
  assign n11619 = n11618 & n11613;
  // upstream/rtl/VM2413/envelopegenerator:308
  assign n11620 = rhythm & n11619;
  // upstream/rtl/VM2413/envelopegenerator:161
  assign n11621 = {n11611, n11606};
  // upstream/rtl/VM2413/envelopegenerator:309
  assign n11623 = n11621 + 15'b010000000000000;
  // upstream/rtl/VM2413/envelopegenerator:161
  assign n11624 = {n11611, n11606};
  // upstream/rtl/VM2413/envelopegenerator:308
  assign n11625 = n11620 ? n11623 : n11624;
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11626 = {n11550, n11551};
  // upstream/rtl/VM2413/envelopegenerator:314
  assign n11627 = n11626[19]; // extract
  // upstream/rtl/VM2413/envelopegenerator:314
  assign n11628 = ~n11627;
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11629 = {n11550, n11551};
  // upstream/rtl/VM2413/envelopegenerator:316
  assign n11630 = n11629[18:9]; // extract
  // upstream/rtl/VM2413/envelopegenerator:316
  assign n11632 = n11630 - 10'b0001000000;
  // upstream/rtl/VM2413/envelopegenerator:316
  assign n11634 = {5'b00000, n11632};
  // upstream/rtl/VM2413/envelopegenerator:316
  assign n11635 = n11625 + n11634;
  // upstream/rtl/VM2413/envelopegenerator:162
  assign n11636 = {n11550, n11551};
  // upstream/rtl/VM2413/envelopegenerator:319
  assign n11637 = n11636[18:9]; // extract
  // upstream/rtl/VM2413/envelopegenerator:319
  assign n11639 = 10'b1111000000 - n11637;
  // upstream/rtl/VM2413/envelopegenerator:319
  assign n11641 = {5'b00000, n11639};
  // upstream/rtl/VM2413/envelopegenerator:319
  assign n11642 = n11625 + n11641;
  // upstream/rtl/VM2413/envelopegenerator:314
  assign n11643 = n11628 ? n11635 : n11642;
  // upstream/rtl/VM2413/envelopegenerator:313
  assign n11644 = am ? n11643 : n11625;
  // upstream/rtl/VM2413/envelopegenerator:324
  assign n11645 = n11644[14:13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:324
  assign n11647 = n11645 == 2'b00;
  // upstream/rtl/VM2413/envelopegenerator:325
  assign n11648 = n11644[12:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:324
  assign n11650 = n11647 ? n11648 : 13'b1111111111111;
  // upstream/rtl/VM2413/envelopegenerator:330
  assign n11652 = n11601 != 5'b00000;
  // upstream/rtl/VM2413/envelopegenerator:332
  assign n11653 = rks[3:2]; // extract
  // upstream/rtl/VM2413/envelopegenerator:332
  assign n11654 = {3'b0, n11653};  // uext
  // upstream/rtl/VM2413/envelopegenerator:332
  assign n11655 = n11601 + n11654;
  // upstream/rtl/VM2413/envelopegenerator:333
  assign n11656 = n11655[4]; // extract
  // upstream/rtl/VM2413/envelopegenerator:160
  assign n11658 = n11655[3:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:333
  assign n11659 = n11656 ? 4'b1111 : n11658;
  // upstream/rtl/VM2413/envelopegenerator:160
  assign n11660 = n11655[4]; // extract
  // upstream/rtl/VM2413/envelopegenerator:340
  assign n11662 = rks[1:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:340
  assign n11664 = {1'b1, n11662};
  // upstream/rtl/VM2413/envelopegenerator:340
  assign n11667 = {3'b0, n11664};  // uext
  // upstream/rtl/VM2413/envelopegenerator:340
  assign n11668 = 6'b000110 * n11667; // umul
  // upstream/rtl/VM2413/envelopegenerator:165
  assign n11669 = n11661[17:1]; // extract
  // upstream/rtl/VM2413/envelopegenerator:160
  assign n11670 = {n11660, n11659};
  // upstream/rtl/VM2413/envelopegenerator:341
  assign n11671 = n11670[3:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:165
  assign n11672 = {n11669, n11668};
  // upstream/rtl/VM2413/envelopegenerator:341
  assign n11673 = n11672 << n11671;
  // upstream/rtl/VM2413/envelopegenerator:342
  assign n11674 = n11488 - n11673;
  // upstream/rtl/VM2413/envelopegenerator:338
  assign n11676 = n11489 == 2'b01;
  // upstream/rtl/VM2413/envelopegenerator:345
  assign n11678 = rks[1:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:345
  assign n11680 = {1'b1, n11678};
  // upstream/rtl/VM2413/envelopegenerator:160
  assign n11681 = {n11660, n11659};
  // upstream/rtl/VM2413/envelopegenerator:346
  assign n11682 = n11681[3:0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:346
  assign n11685 = n11682 - 4'b0001;
  // upstream/rtl/VM2413/envelopegenerator:165
  assign n11686 = {20'b00000000000000000000, n11680};
  // upstream/rtl/VM2413/envelopegenerator:346
  assign n11687 = n11686 << n11685;
  // upstream/rtl/VM2413/envelopegenerator:347
  assign n11688 = n11488 + n11687;
  // upstream/rtl/VM2413/envelopegenerator:343
  assign n11690 = n11489 == 2'b10;
  // upstream/rtl/VM2413/envelopegenerator:343
  assign n11692 = n11489 == 2'b11;
  // upstream/rtl/VM2413/envelopegenerator:343
  assign n11693 = n11690 | n11692;
  // upstream/rtl/VM2413/envelopegenerator:348
  assign n11695 = n11489 == 2'b00;
  // upstream/rtl/VM2413/envelopegenerator:337
  assign n11696 = {n11695, n11693, n11676};
  // upstream/rtl/VM2413/envelopegenerator:337
  always @*
    case (n11696)
      3'b100: n11698 = n11488;
      3'b010: n11698 = n11688;
      3'b001: n11698 = n11674;
      default: n11698 = 23'bX;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:330
  assign n11701 = {n11660, n11659};
  // upstream/rtl/VM2413/envelopegenerator:330
  assign n11702 = n11652 ? n11701 : n11601;
  // upstream/rtl/VM2413/envelopegenerator:330
  assign n11703 = n11652 ? n11698 : n11488;
  // upstream/rtl/VM2413/envelopegenerator:356
  assign n11705 = n11703[22]; // extract
  // upstream/rtl/VM2413/envelopegenerator:356
  assign n11707 = n11705 ? 23'b00000000000000000000000 : n11703;
  // upstream/rtl/VM2413/envelopegenerator:356
  assign n11709 = n11705 ? 2'b10 : n11489;
  // upstream/rtl/VM2413/envelopegenerator:355
  assign n11711 = n11489 == 2'b01;
  // upstream/rtl/VM2413/envelopegenerator:361
  assign n11712 = n11703[22:18]; // extract
  // upstream/rtl/VM2413/envelopegenerator:361
  assign n11714 = {1'b0, sl};
  // upstream/rtl/VM2413/envelopegenerator:361
  assign n11715 = $unsigned(n11712) >= $unsigned(n11714);
  // upstream/rtl/VM2413/envelopegenerator:361
  assign n11717 = n11715 ? 2'b11 : n11489;
  // upstream/rtl/VM2413/envelopegenerator:360
  assign n11719 = n11489 == 2'b10;
  // upstream/rtl/VM2413/envelopegenerator:365
  assign n11720 = n11703[22:18]; // extract
  // upstream/rtl/VM2413/envelopegenerator:365
  assign n11722 = $unsigned(n11720) >= $unsigned(5'b01111);
  // upstream/rtl/VM2413/envelopegenerator:365
  assign n11724 = n11722 ? 2'b00 : n11489;
  // upstream/rtl/VM2413/envelopegenerator:364
  assign n11726 = n11489 == 2'b11;
  // upstream/rtl/VM2413/envelopegenerator:368
  assign n11728 = n11489 == 2'b00;
  // upstream/rtl/VM2413/envelopegenerator:354
  assign n11729 = {n11728, n11726, n11719, n11711};
  // upstream/rtl/VM2413/envelopegenerator:354
  always @*
    case (n11729)
      4'b1000: n11732 = 23'b11111111111111111111111;
      4'b0100: n11732 = n11703;
      4'b0010: n11732 = n11703;
      4'b0001: n11732 = n11707;
      default: n11732 = 23'bX;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:354
  always @*
    case (n11729)
      4'b1000: n11734 = n11489;
      4'b0100: n11734 = n11724;
      4'b0010: n11734 = n11717;
      4'b0001: n11734 = n11709;
      default: n11734 = 2'bX;
    endcase
  // upstream/rtl/VM2413/envelopegenerator:372
  assign n11738 = ~n11902;
  // upstream/rtl/VM2413/envelopegenerator:372
  assign n11739 = key & n11738;
  // upstream/rtl/VM2413/envelopegenerator:376
  assign n11745 = ~key;
  // upstream/rtl/VM2413/envelopegenerator:376
  assign n11746 = n11745 & n11905;
  // upstream/rtl/VM2413/envelopegenerator:376
  assign n11748 = n11734 != 2'b00;
  // upstream/rtl/VM2413/envelopegenerator:376
  assign n11749 = n11748 & n11746;
  // upstream/rtl/VM2413/envelopegenerator:376
  assign n11751 = n11749 ? 2'b11 : n11734;
  // upstream/rtl/VM2413/envelopegenerator:372
  assign n11752 = {1'b0, 22'b1111111111111111111111};
  // upstream/rtl/VM2413/envelopegenerator:372
  assign n11753 = n11739 ? n11752 : n11732;
  // upstream/rtl/VM2413/envelopegenerator:372
  assign n11755 = n11739 ? 2'b01 : n11751;
  // upstream/rtl/VM2413/envelopegenerator:382
  assign n11759 = {n11753, n11755};
  // upstream/rtl/VM2413/envelopegenerator:384
  assign n11761 = stage == 2'b11;
  // upstream/rtl/VM2413/envelopegenerator:384
  assign n11763 = n11761 ? 1'b0 : n11485;
  // upstream/rtl/VM2413/envelopegenerator:291
  assign n11764 = n11559 ? n11650 : n11482;
  // upstream/rtl/VM2413/envelopegenerator:291
  assign n11765 = n11559 ? n11759 : n11484;
  // upstream/rtl/VM2413/envelopegenerator:291
  assign n11767 = n11559 ? 1'b1 : n11763;
  // upstream/rtl/VM2413/envelopegenerator:291
  assign n11768 = n11559 ? n11987 : n11486;
  // upstream/rtl/VM2413/envelopegenerator:291
  assign n11769 = n11559 ? n11702 : n11344_rm;
  // upstream/rtl/VM2413/envelopegenerator:291
  assign n11771 = n11559 ? n11753 : n11488;
  // upstream/rtl/VM2413/envelopegenerator:291
  assign n11772 = n11559 ? n11755 : n11489;
  // upstream/rtl/VM2413/envelopegenerator:288
  assign n11774 = n11557 ? n11482 : n11764;
  // upstream/rtl/VM2413/envelopegenerator:288
  assign n11775 = n11557 ? n11484 : n11765;
  // upstream/rtl/VM2413/envelopegenerator:288
  assign n11776 = n11557 ? n11485 : n11767;
  // upstream/rtl/VM2413/envelopegenerator:288
  assign n11777 = n11557 ? n11486 : n11768;
  // upstream/rtl/VM2413/envelopegenerator:288
  assign n11778 = n11557 ? n11344_rm : n11769;
  // upstream/rtl/VM2413/envelopegenerator:288
  assign n11780 = n11557 ? n11488 : n11771;
  // upstream/rtl/VM2413/envelopegenerator:288
  assign n11781 = n11557 ? n11489 : n11772;
  // upstream/rtl/VM2413/envelopegenerator:284
  assign n11783 = n11553 ? n11482 : n11774;
  // upstream/rtl/VM2413/envelopegenerator:284
  assign n11784 = n11553 ? n11484 : n11775;
  // upstream/rtl/VM2413/envelopegenerator:284
  assign n11785 = n11553 ? n11485 : n11776;
  // upstream/rtl/VM2413/envelopegenerator:284
  assign n11786 = n11553 ? n11486 : n11777;
  // upstream/rtl/VM2413/envelopegenerator:284
  assign n11787 = n11553 ? n11344_rm : n11778;
  // upstream/rtl/VM2413/envelopegenerator:284
  assign n11789 = n11553 ? n11555 : n11780;
  // upstream/rtl/VM2413/envelopegenerator:284
  assign n11790 = n11553 ? n11554 : n11781;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11792 = n11805 ? n11783 : n11482;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11793 = n11807 ? n11784 : n11484;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11794 = n11808 ? n11785 : n11485;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11795 = n11809 ? n11786 : n11486;
  // upstream/rtl/VM2413/envelopegenerator:273
  assign n11798 = {n11550, n11551};
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11799 = n11812 ? n11798 : n11487;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11800 = n11813 ? n11789 : n11488;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11801 = n11814 ? n11790 : n11489;
  // upstream/rtl/VM2413/envelopegenerator:273
  assign n11803 = {n11534, n11541};
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11804 = n11816 ? n11803 : n11490;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11805 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11806 = n11533 & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11807 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11808 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11809 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11810 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11812 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11813 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11814 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:257
  assign n11816 = clkena & n11523;
  // upstream/rtl/VM2413/envelopegenerator:179
  assign n11856 = {5'b00001, 15'b000000000000000};
  // upstream/rtl/VM2413/envelopegenerator:398
  assign n11876 = ss_local_data | ss_u_envelope_memory_data;
  // upstream/rtl/VM2413/envelopegenerator:398
  assign n11877 = n11876 | ss_u_attack_table_data;
  // upstream/rtl/VM2413/envelopegenerator:399
  assign n11879 = 1'b1 & ss_u_envelope_memory_ready;
  // upstream/rtl/VM2413/envelopegenerator:399
  assign n11880 = n11879 & ss_u_attack_table_ready;
  // upstream/rtl/VM2413/envelopegenerator:62
  assign n11881 = ~reset;
  // upstream/rtl/VM2413/envelopegenerator:195
  assign n11882 = n11881 ? n11792 : n11883;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk)
    n11883 <= n11882;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11884 <= 5'b00000;
    else
      n11884 <= n11532;
  // upstream/rtl/VM2413/envelopegenerator:118
  assign n11885 = ~reset;
  // upstream/rtl/VM2413/envelopegenerator:195
  assign n11886 = n11885 ? n11793 : memin;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk)
    n11887 <= n11886;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11888 <= 1'b0;
    else
      n11888 <= n11794;
  // upstream/rtl/VM2413/envelopegenerator:122
  assign n11889 = ~reset;
  // upstream/rtl/VM2413/envelopegenerator:195
  assign n11890 = n11889 ? n11367 : aridx;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk)
    n11891 <= n11890;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11892 <= 32'b00000000000000000000000000000000;
    else
      n11892 <= n11522;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11893 <= 18'b000000000000000000;
    else
      n11893 <= n11795;
  // upstream/rtl/VM2413/envelopegenerator:195
  assign n11894 = n11810 ? n11787 : n11344_rm;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11895 <= 5'b00000;
    else
      n11895 <= n11894;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11896 <= n11856;
    else
      n11896 <= n11799;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11897 <= 23'b00000000000000000000000;
    else
      n11897 <= n11800;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11898 <= 2'b00;
    else
      n11898 <= n11801;
  // upstream/rtl/VM2413/envelopegenerator:195
  always @(posedge clk or posedge reset)
    if (reset)
      n11899 <= 18'b111111111111111111;
    else
      n11899 <= n11804;
  // upstream/rtl/VM2413/envelopegenerator:372
  assign n11901 = {14'bX, n11486};
  // upstream/rtl/VM2413/envelopegenerator:372
  assign n11902 = n11901[slot * 1 +: 1]; //(Bmux)
  // upstream/rtl/VM2413/envelopegenerator:376
  assign n11904 = {14'bX, n11486};
  // upstream/rtl/VM2413/envelopegenerator:376
  assign n11905 = n11904[slot * 1 +: 1]; //(Bmux)
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11906 = slot[4]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11907 = ~n11906;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11908 = slot[3]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11909 = ~n11908;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11910 = n11907 & n11909;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11911 = n11907 & n11908;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11912 = n11906 & n11909;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11913 = slot[2]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11914 = ~n11913;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11915 = n11910 & n11914;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11916 = n11910 & n11913;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11917 = n11911 & n11914;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11918 = n11911 & n11913;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11919 = n11912 & n11914;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11920 = slot[1]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11921 = ~n11920;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11922 = n11915 & n11921;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11923 = n11915 & n11920;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11924 = n11916 & n11921;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11925 = n11916 & n11920;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11926 = n11917 & n11921;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11927 = n11917 & n11920;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11928 = n11918 & n11921;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11929 = n11918 & n11920;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11930 = n11919 & n11921;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11931 = slot[0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11932 = ~n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11933 = n11922 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11934 = n11922 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11935 = n11923 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11936 = n11923 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11937 = n11924 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11938 = n11924 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11939 = n11925 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11940 = n11925 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11941 = n11926 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11942 = n11926 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11943 = n11927 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11944 = n11927 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11945 = n11928 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11946 = n11928 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11947 = n11929 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11948 = n11929 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11949 = n11930 & n11932;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11950 = n11930 & n11931;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11951 = n11486[0]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11952 = n11933 ? key : n11951;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11953 = n11486[1]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11954 = n11934 ? key : n11953;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11955 = n11486[2]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11956 = n11935 ? key : n11955;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11957 = n11486[3]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11958 = n11936 ? key : n11957;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11959 = n11486[4]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11960 = n11937 ? key : n11959;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11961 = n11486[5]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11962 = n11938 ? key : n11961;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11963 = n11486[6]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11964 = n11939 ? key : n11963;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11965 = n11486[7]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11966 = n11940 ? key : n11965;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11967 = n11486[8]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11968 = n11941 ? key : n11967;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11969 = n11486[9]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11970 = n11942 ? key : n11969;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11971 = n11486[10]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11972 = n11943 ? key : n11971;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11973 = n11486[11]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11974 = n11944 ? key : n11973;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11975 = n11486[12]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11976 = n11945 ? key : n11975;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11977 = n11486[13]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11978 = n11946 ? key : n11977;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11979 = n11486[14]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11980 = n11947 ? key : n11979;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11981 = n11486[15]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11982 = n11948 ? key : n11981;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11983 = n11486[16]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11984 = n11949 ? key : n11983;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11985 = n11486[17]; // extract
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11986 = n11950 ? key : n11985;
  // upstream/rtl/VM2413/envelopegenerator:379
  assign n11987 = {n11986, n11984, n11982, n11980, n11978, n11976, n11974, n11972, n11970, n11968, n11966, n11964, n11962, n11960, n11958, n11956, n11954, n11952};
endmodule
