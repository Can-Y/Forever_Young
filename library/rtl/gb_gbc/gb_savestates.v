// TV24 Game Boy. Derived from gb_savestates via GHDL 6; see STATUS.md for provenance.
module gb_savestates
  (input  clk,
   input  reset_in,
   output reset_out,
   output load_done,
   input  increaseSSHeaderCount,
   input  save,
   input  load,
   input  [31:0] savestate_address,
   output savestate_busy,
   input  [7:0] cart_ram_size,
   input  lcd_vsync,
   output [63:0] BUS_Din,
   output [9:0] BUS_Adr,
   output BUS_wren,
   output BUS_rst,
   input  [63:0] BUS_Dout,
   output loading_savestate,
   output saving_savestate,
   output sleep_savestate,
   input  clock_ena_in,
   input  memory_busy,
   output [19:0] Save_RAMAddr,
   output [4:0] Save_RAMRdEn,
   output [4:0] Save_RAMWrEn,
   output [15:0] Save_RAMWriteData,
   input  [7:0] Save_RAMReadData_WRAM,
   input  [7:0] Save_RAMReadData_VRAM,
   input  [7:0] Save_RAMReadData_ORAM,
   input  [7:0] Save_RAMReadData_ZRAM,
   input  [15:0] Save_RAMReadData_CRAM,
   output [63:0] bus_out_Din,
   input  [63:0] bus_out_Dout,
   output [25:0] bus_out_Adr,
   output bus_out_rnw,
   output bus_out_ena,
   output [7:0] bus_out_be,
   input  bus_out_done);
  wire [2:0] savetype_counter;
  localparam [159:0] n37 = 160'b0000000000000000100000000000000000000000000000000100000000000000000000000000000000000000101000000000000000000000000000001000000000000000000000100000000000000000;
  wire [159:0] savetypes;
  wire [4:0] state;
  wire [17:0] count;
  wire [17:0] maxcount;
  wire [6:0] settle;
  wire [2:0] bytecounter;
  wire [7:0] save_ramreaddata;
  wire [7:0] save_ramreaddatah;
  wire [19:0] ramaddrnext;
  wire [31:0] header_amount;
  wire memory_is_slow;
  wire memory_is_word;
  wire memory_ready;
  wire n46;
  wire n47;
  wire [31:0] n49;
  wire n51;
  wire [7:0] n52;
  wire [31:0] n53;
  wire n55;
  wire [7:0] n56;
  wire [31:0] n57;
  wire n59;
  wire [7:0] n60;
  wire [31:0] n61;
  wire n63;
  wire [7:0] n64;
  wire [7:0] n65;
  wire [7:0] n66;
  wire [31:0] n68;
  wire n70;
  wire n71;
  wire [31:0] n74;
  wire n76;
  wire n77;
  wire n80;
  wire n81;
  wire n83;
  wire n84;
  wire n86;
  wire n87;
  wire n88;
  wire n89;
  wire n96;
  wire n99;
  wire n102;
  wire n105;
  wire [3:0] n107;
  reg [31:0] n108;
  wire n109;
  wire n110;
  wire [4:0] n112;
  wire [4:0] n114;
  wire [31:0] n116;
  wire n118;
  wire [4:0] n120;
  wire [6:0] n122;
  wire n123;
  wire [4:0] n125;
  wire [6:0] n126;
  wire [31:0] n127;
  wire n130;
  wire n133;
  wire n134;
  wire [4:0] n135;
  wire [6:0] n136;
  wire [31:0] n137;
  wire n139;
  wire n141;
  wire [4:0] n143;
  wire [6:0] n145;
  wire n147;
  wire [31:0] n148;
  wire n150;
  wire [31:0] n151;
  wire [31:0] n153;
  wire [6:0] n154;
  wire [30:0] n155;
  wire [31:0] n156;
  wire [31:0] n158;
  wire [30:0] n159;
  wire [25:0] n160;
  wire [9:0] n162;
  wire n164;
  wire [25:0] n165;
  wire n167;
  wire [4:0] n169;
  wire [17:0] n171;
  wire [6:0] n172;
  wire [9:0] n173;
  wire n174;
  wire [25:0] n175;
  wire n176;
  wire [4:0] n177;
  wire [17:0] n178;
  wire [6:0] n180;
  wire n182;
  wire n184;
  wire [25:0] n186;
  wire [31:0] n187;
  wire n189;
  wire [31:0] n190;
  wire [31:0] n192;
  wire [17:0] n193;
  wire [9:0] n195;
  wire [9:0] n196;
  wire [4:0] n199;
  wire [17:0] n201;
  wire n202;
  wire [25:0] n203;
  wire [4:0] n204;
  wire [17:0] n205;
  wire n207;
  wire [31:0] n208;
  wire n210;
  wire [4:0] n213;
  wire [2:0] n215;
  wire [17:0] n218;
  wire [30:0] n222;
  wire [25:0] n223;
  wire [63:0] n225;
  wire n226;
  wire [7:0] n229;
  wire [19:0] n231;
  wire [4:0] n232;
  wire [63:0] n233;
  wire [25:0] n234;
  wire n237;
  wire [7:0] n239;
  wire [4:0] n241;
  wire [17:0] n243;
  wire [17:0] n244;
  wire [2:0] n246;
  wire n248;
  wire [19:0] n250;
  wire [19:0] n252;
  wire [19:0] n253;
  wire n258;
  wire [15:0] n268;
  wire [63:0] n280;
  wire [31:0] n281;
  wire n283;
  wire n284;
  wire [31:0] n285;
  wire [31:0] n287;
  wire [2:0] n288;
  wire [19:0] n290;
  wire n294;
  wire [31:0] n295;
  wire n297;
  wire n298;
  wire [31:0] n299;
  wire [31:0] n301;
  wire [2:0] n302;
  wire [19:0] n304;
  wire [19:0] n308;
  wire [4:0] n309;
  wire n312;
  wire [4:0] n314;
  wire [2:0] n315;
  wire [19:0] n316;
  wire [4:0] n317;
  wire n319;
  wire [4:0] n320;
  wire [2:0] n321;
  wire [19:0] n322;
  wire [4:0] n323;
  wire [63:0] n324;
  wire n326;
  wire [4:0] n327;
  wire [2:0] n328;
  wire n330;
  wire [25:0] n332;
  wire [31:0] n333;
  wire [31:0] n334;
  wire n335;
  wire [31:0] n336;
  wire [31:0] n338;
  wire [17:0] n339;
  wire [31:0] n340;
  wire [31:0] n342;
  wire [2:0] n343;
  wire [2:0] n344;
  wire [4:0] n347;
  wire [17:0] n348;
  wire [2:0] n350;
  wire [25:0] n351;
  wire [2:0] n352;
  wire [4:0] n353;
  wire n354;
  wire n355;
  wire n357;
  wire n359;
  wire n361;
  wire [4:0] n363;
  wire n365;
  wire [31:0] n366;
  wire n368;
  wire [31:0] n369;
  wire [31:0] n371;
  wire [6:0] n372;
  wire [30:0] n373;
  wire [25:0] n374;
  wire [25:0] n375;
  wire n377;
  wire n380;
  wire [4:0] n382;
  wire [6:0] n383;
  wire [25:0] n384;
  wire n385;
  wire n387;
  wire [4:0] n388;
  wire [6:0] n390;
  wire n392;
  wire [31:0] n393;
  wire n395;
  wire [31:0] n396;
  wire [30:0] n397;
  wire [31:0] n398;
  wire [31:0] n400;
  wire [30:0] n401;
  wire [25:0] n402;
  wire [9:0] n404;
  wire n406;
  wire n408;
  wire [25:0] n409;
  wire n412;
  wire [4:0] n415;
  wire [17:0] n417;
  wire [31:0] n418;
  wire n419;
  wire n420;
  wire n421;
  wire n422;
  wire n424;
  wire [4:0] n425;
  wire n426;
  wire n427;
  wire n429;
  wire [63:0] n430;
  wire n433;
  wire [4:0] n435;
  wire n437;
  wire [25:0] n439;
  wire [31:0] n440;
  wire n442;
  wire [31:0] n443;
  wire [31:0] n445;
  wire [17:0] n446;
  wire [9:0] n448;
  wire [9:0] n449;
  wire n452;
  wire [4:0] n455;
  wire [17:0] n457;
  wire n459;
  wire [31:0] n460;
  wire n462;
  wire [2:0] n464;
  wire [17:0] n467;
  wire n470;
  wire n473;
  wire [19:0] n475;
  wire n478;
  wire [4:0] n481;
  wire [17:0] n483;
  wire [17:0] n484;
  wire [2:0] n486;
  wire [19:0] n488;
  wire n490;
  wire [4:0] n492;
  wire n494;
  wire [19:0] n496;
  wire [19:0] n498;
  wire [19:0] n499;
  wire [5:0] n523;
  wire [5:0] n525;
  wire [31:0] n528;
  wire n530;
  wire n531;
  wire [31:0] n532;
  wire [31:0] n534;
  wire [2:0] n535;
  wire n536;
  wire [31:0] n537;
  wire n539;
  wire n540;
  wire [31:0] n541;
  wire [31:0] n543;
  wire [2:0] n544;
  wire [25:0] n546;
  wire [31:0] n547;
  wire [31:0] n548;
  wire n549;
  wire [31:0] n550;
  wire [31:0] n552;
  wire [17:0] n553;
  wire n556;
  wire [4:0] n559;
  wire [17:0] n560;
  wire [2:0] n562;
  wire [25:0] n563;
  wire n565;
  wire [4:0] n566;
  wire [17:0] n567;
  wire [2:0] n568;
  wire [25:0] n569;
  wire n571;
  wire [4:0] n572;
  wire [17:0] n573;
  wire [2:0] n574;
  wire [19:0] n575;
  wire [4:0] n576;
  wire [15:0] n577;
  wire [15:0] n578;
  wire [25:0] n579;
  wire n581;
  wire [4:0] n582;
  wire [17:0] n583;
  wire [2:0] n584;
  wire [19:0] n585;
  wire n587;
  wire [31:0] n588;
  wire [31:0] n590;
  wire [2:0] n591;
  wire [2:0] n592;
  wire [4:0] n594;
  wire n596;
  wire n598;
  wire [18:0] n599;
  reg n602;
  reg n606;
  reg [63:0] n609;
  reg [9:0] n611;
  reg n614;
  reg n618;
  reg n622;
  reg n624;
  reg n627;
  reg [19:0] n629;
  reg [4:0] n631;
  reg [4:0] n633;
  reg [15:0] n635;
  reg [63:0] n637;
  reg [25:0] n639;
  reg n641;
  reg n645;
  reg [7:0] n649;
  reg [2:0] n653;
  reg [4:0] n658;
  reg [17:0] n660;
  reg [17:0] n662;
  reg [6:0] n664;
  reg [2:0] n666;
  reg [19:0] n668;
  reg [31:0] n670;
  wire [127:0] n700;
  wire [159:0] n701;
  reg n702;
  reg n703;
  reg [63:0] n704;
  reg [9:0] n705;
  reg n706;
  reg n707;
  reg n708;
  reg n709;
  reg n710;
  reg [19:0] n711;
  reg [4:0] n712;
  reg [4:0] n713;
  reg [15:0] n714;
  reg [63:0] n715;
  reg [25:0] n716;
  reg n717;
  reg n718;
  reg [7:0] n719;
  reg [2:0] n720;
  wire [31:0] n721;
  reg [31:0] n722;
  reg [4:0] n723;
  reg [17:0] n724;
  reg [17:0] n725;
  reg [6:0] n726;
  reg [2:0] n727;
  reg [19:0] n728;
  reg [31:0] n729;
  wire [255:0] n731;
  wire [31:0] n732;
  wire n733;
  wire n734;
  wire n735;
  wire n736;
  wire n737;
  wire n738;
  wire n739;
  wire n740;
  wire n741;
  wire n742;
  wire n743;
  wire n744;
  wire n745;
  wire n746;
  wire n747;
  wire n748;
  wire n749;
  wire n750;
  wire n751;
  wire n752;
  wire n753;
  wire n754;
  wire n755;
  wire n756;
  wire [4:0] n757;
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
  wire n772;
  wire n773;
  wire n774;
  wire n775;
  wire n776;
  wire n777;
  wire n778;
  wire n779;
  wire n780;
  wire n781;
  wire [4:0] n782;
  wire n783;
  wire n784;
  wire n785;
  wire n786;
  wire n787;
  wire n788;
  wire n789;
  wire n790;
  wire n791;
  wire n792;
  wire n793;
  wire n794;
  wire n795;
  wire n796;
  wire n797;
  wire n798;
  wire n799;
  wire [15:0] n800;
  wire [15:0] n801;
  wire [7:0] n802;
  wire [7:0] n803;
  wire [7:0] n804;
  wire [15:0] n805;
  wire [15:0] n806;
  wire [7:0] n807;
  wire [7:0] n808;
  wire [7:0] n809;
  wire [15:0] n810;
  wire [15:0] n811;
  wire [7:0] n812;
  wire [7:0] n813;
  wire [7:0] n814;
  wire [15:0] n815;
  wire [15:0] n816;
  wire [7:0] n817;
  wire [7:0] n818;
  wire [7:0] n819;
  wire [15:0] n820;
  wire [15:0] n821;
  wire [7:0] n822;
  wire [7:0] n823;
  wire [7:0] n824;
  wire [15:0] n825;
  wire [15:0] n826;
  wire [7:0] n827;
  wire [7:0] n828;
  wire [7:0] n829;
  wire [15:0] n830;
  wire [15:0] n831;
  wire [63:0] n832;
  wire n833;
  wire n834;
  wire n835;
  wire n836;
  wire n837;
  wire n838;
  wire n839;
  wire n840;
  wire n841;
  wire n842;
  wire n843;
  wire n844;
  wire n845;
  wire n846;
  wire n847;
  wire n848;
  wire n849;
  wire n850;
  wire [7:0] n851;
  wire [7:0] n852;
  wire [7:0] n853;
  wire [7:0] n854;
  wire [7:0] n855;
  wire [7:0] n856;
  wire [7:0] n857;
  wire [7:0] n858;
  wire [7:0] n859;
  wire [7:0] n860;
  wire [7:0] n861;
  wire [7:0] n862;
  wire [7:0] n863;
  wire [7:0] n864;
  wire [7:0] n865;
  wire [7:0] n866;
  wire [63:0] n867;
  wire n868;
  wire n869;
  wire n870;
  wire n871;
  wire n872;
  wire n873;
  wire n874;
  wire n875;
  wire n876;
  wire n877;
  wire n878;
  wire n879;
  wire n880;
  wire n881;
  wire n882;
  wire n883;
  wire n884;
  wire n885;
  wire n886;
  wire n887;
  wire n888;
  wire n889;
  wire n890;
  wire n891;
  wire [4:0] n892;
  wire n893;
  wire n894;
  wire n895;
  wire n896;
  wire n897;
  wire n898;
  wire n899;
  wire n900;
  wire n901;
  wire n902;
  wire n903;
  wire n904;
  wire n905;
  wire n906;
  wire n907;
  wire n908;
  wire n909;
  wire n910;
  wire n911;
  wire n912;
  wire n913;
  wire n914;
  wire n915;
  wire n916;
  wire [4:0] n917;
  wire [255:0] n919;
  wire [31:0] n920;
  wire n921;
  wire n922;
  wire n923;
  wire n924;
  wire n925;
  wire n926;
  wire n927;
  wire n928;
  wire n929;
  wire n930;
  wire n931;
  wire n932;
  wire n933;
  wire n934;
  wire n935;
  wire n936;
  wire n937;
  wire n938;
  wire n939;
  wire n940;
  wire n941;
  wire n942;
  wire n943;
  wire n944;
  wire [4:0] n945;
  wire [7:0] n946;
  wire [511:0] n948;
  wire [7:0] n949;
  assign reset_out = n702; //(module output)
  assign load_done = n703; //(module output)
  assign savestate_busy = n47; //(module output)
  assign BUS_Din = n704; //(module output)
  assign BUS_Adr = n705; //(module output)
  assign BUS_wren = n706; //(module output)
  assign BUS_rst = n707; //(module output)
  assign loading_savestate = n708; //(module output)
  assign saving_savestate = n709; //(module output)
  assign sleep_savestate = n710; //(module output)
  assign Save_RAMAddr = n711; //(module output)
  assign Save_RAMRdEn = n712; //(module output)
  assign Save_RAMWrEn = n713; //(module output)
  assign Save_RAMWriteData = n714; //(module output)
  assign bus_out_Din = n715; //(module output)
  assign bus_out_Adr = n716; //(module output)
  assign bus_out_rnw = n717; //(module output)
  assign bus_out_ena = n718; //(module output)
  assign bus_out_be = n719; //(module output)
  assign savetype_counter = n720; // (signal)
  assign savetypes = n701;
  assign state = n723;
  assign count = n724;
  assign maxcount = n725; // (signal)
  assign settle = n726;
  assign bytecounter = n727;
  assign save_ramreaddata = n52; // (signal)
  assign save_ramreaddatah = n66; // (signal)
  assign ramaddrnext = n728;
  assign header_amount = n729;
  assign memory_is_slow = n71; // (signal)
  assign memory_is_word = n77; // (signal)
  assign memory_ready = n89; // (signal)
  assign n46 = state == 5'b00000;
  assign n47 = n46 ? 1'b0 : 1'b1;
  assign n49 = {29'b0, savetype_counter};  // uext
  assign n51 = n49 == 32'b00000000000000000000000000000000;
  assign n52 = n51 ? Save_RAMReadData_WRAM : n56;
  assign n53 = {29'b0, savetype_counter};  // uext
  assign n55 = n53 == 32'b00000000000000000000000000000001;
  assign n56 = n55 ? Save_RAMReadData_VRAM : n60;
  assign n57 = {29'b0, savetype_counter};  // uext
  assign n59 = n57 == 32'b00000000000000000000000000000010;
  assign n60 = n59 ? Save_RAMReadData_ORAM : n64;
  assign n61 = {29'b0, savetype_counter};  // uext
  assign n63 = n61 == 32'b00000000000000000000000000000011;
  assign n64 = n63 ? Save_RAMReadData_ZRAM : n65;
  assign n65 = Save_RAMReadData_CRAM[7:0]; // extract
  assign n66 = Save_RAMReadData_CRAM[15:8]; // extract
  assign n68 = {29'b0, savetype_counter};  // uext
  assign n70 = n68 == 32'b00000000000000000000000000000100;
  assign n71 = n70 ? 1'b1 : 1'b0;
  assign n74 = {29'b0, savetype_counter};  // uext
  assign n76 = n74 == 32'b00000000000000000000000000000100;
  assign n77 = n76 ? 1'b1 : 1'b0;
  assign n80 = ~memory_is_slow;
  assign n81 = ~memory_busy;
  assign n83 = n712 == 5'b00000;
  assign n84 = n83 & n81;
  assign n86 = n713 == 5'b00000;
  assign n87 = n86 & n84;
  assign n88 = n80 | n87;
  assign n89 = n88 ? 1'b1 : 1'b0;
  assign n96 = cart_ram_size == 8'b00000000;
  assign n99 = cart_ram_size == 8'b00000001;
  assign n102 = cart_ram_size == 8'b00000010;
  assign n105 = cart_ram_size == 8'b00000011;
  assign n107 = {n105, n102, n99, n96};
  always @*
    case (n107)
      4'b1000: n108 = 32'b00000000000000001000000000000000;
      4'b0100: n108 = 32'b00000000000000000010000000000000;
      4'b0010: n108 = 32'b00000000000000000000100000000000;
      4'b0001: n108 = 32'b00000000000000000000001000000000;
      default: n108 = 32'b00000000000000100000000000000000;
    endcase
  assign n109 = ~memory_is_slow;
  assign n110 = n109 | memory_busy;
  assign n112 = n110 ? 5'b00000 : n712;
  assign n114 = n110 ? 5'b00000 : n713;
  assign n116 = header_amount + 32'b00000000000000000000000000000001;
  assign n118 = load ? 1'b1 : n710;
  assign n120 = load ? 5'b01010 : state;
  assign n122 = load ? 7'b0000000 : settle;
  assign n123 = save ? n710 : n118;
  assign n125 = save ? 5'b00001 : n120;
  assign n126 = save ? settle : n122;
  assign n127 = save ? n116 : header_amount;
  assign n130 = reset_in ? 1'b1 : 1'b0;
  assign n133 = reset_in ? 1'b1 : 1'b0;
  assign n134 = reset_in ? n710 : n123;
  assign n135 = reset_in ? state : n125;
  assign n136 = reset_in ? settle : n126;
  assign n137 = reset_in ? header_amount : n127;
  assign n139 = state == 5'b00000;
  assign n141 = lcd_vsync ? 1'b1 : n710;
  assign n143 = lcd_vsync ? 5'b00010 : state;
  assign n145 = lcd_vsync ? 7'b0000000 : settle;
  assign n147 = state == 5'b00001;
  assign n148 = {25'b0, settle};  // uext
  assign n150 = $signed(n148) < $signed(32'b00000000000000000000000001100100);
  assign n151 = {25'b0, settle};  // uext
  assign n153 = n151 + 32'b00000000000000000000000000000001;
  assign n154 = n153[6:0];  // trunc
  assign n155 = savestate_address[30:0];  // trunc
  assign n156 = {1'b0, n155};  // uext
  assign n158 = n156 + 32'b00000000000000000000000000000010;
  assign n159 = n158[30:0];  // trunc
  assign n160 = n159[25:0];  // trunc
  assign n162 = n150 ? n705 : 10'b0000000000;
  assign n164 = n150 ? n709 : 1'b1;
  assign n165 = n150 ? n716 : n160;
  assign n167 = n150 ? n717 : 1'b0;
  assign n169 = n150 ? state : 5'b00011;
  assign n171 = n150 ? count : 18'b000000000000000001;
  assign n172 = n150 ? n154 : settle;
  assign n173 = clock_ena_in ? n705 : n162;
  assign n174 = clock_ena_in ? n709 : n164;
  assign n175 = clock_ena_in ? n716 : n165;
  assign n176 = clock_ena_in ? n717 : n167;
  assign n177 = clock_ena_in ? state : n169;
  assign n178 = clock_ena_in ? count : n171;
  assign n180 = clock_ena_in ? 7'b0000000 : n172;
  assign n182 = state == 5'b00010;
  assign n184 = state == 5'b00011;
  assign n186 = n716 + 26'b00000000000000000000000010;
  assign n187 = {14'b0, count};  // uext
  assign n189 = $signed(n187) < $signed(32'b00000000000000000000000001000000);
  assign n190 = {14'b0, count};  // uext
  assign n192 = n190 + 32'b00000000000000000000000000000001;
  assign n193 = n192[17:0];  // trunc
  assign n195 = n705 + 10'b0000000001;
  assign n196 = n202 ? n195 : n705;
  assign n199 = n189 ? 5'b00011 : 5'b00101;
  assign n201 = n189 ? n193 : 18'b000000000000001000;
  assign n202 = n189 & bus_out_done;
  assign n203 = bus_out_done ? n186 : n716;
  assign n204 = bus_out_done ? n199 : state;
  assign n205 = bus_out_done ? n201 : count;
  assign n207 = state == 5'b00100;
  assign n208 = {29'b0, savetype_counter};  // uext
  assign n210 = $signed(n208) < $signed(32'b00000000000000000000000000000101);
  assign n213 = memory_is_slow ? 5'b00111 : 5'b00110;
  assign n215 = 3'b100 - savetype_counter;
  assign n218 = n732[17:0];  // trunc
  assign n222 = savestate_address[30:0];  // trunc
  assign n223 = n222[25:0];  // trunc
  assign n225 = {32'b00000000000000001011000011001010, header_amount};
  assign n226 = ~increaseSSHeaderCount;
  assign n229 = n226 ? 8'b11110000 : 8'b11111111;
  assign n231 = n210 ? 20'b00000000000000000000 : n711;
  assign n232 = n210 ? n757 : n112;
  assign n233 = n210 ? n715 : n225;
  assign n234 = n210 ? n716 : n223;
  assign n237 = n210 ? 1'b0 : 1'b1;
  assign n239 = n210 ? 8'b11111111 : n229;
  assign n241 = n210 ? n213 : 5'b01001;
  assign n243 = n210 ? 18'b000000000000001000 : count;
  assign n244 = n210 ? n218 : maxcount;
  assign n246 = n210 ? 3'b000 : bytecounter;
  assign n248 = state == 5'b00101;
  assign n250 = n711 + 20'b00000000000000000010;
  assign n252 = n711 + 20'b00000000000000000001;
  assign n253 = memory_is_word ? n250 : n252;
  assign n258 = state == 5'b00110;
  assign n268 = {save_ramreaddatah, save_ramreaddata};
  assign n280 = memory_is_word ? n832 : n867;
  assign n281 = {29'b0, bytecounter};  // uext
  assign n283 = $signed(n281) < $signed(32'b00000000000000000000000000000110);
  assign n284 = n283 & memory_is_word;
  assign n285 = {29'b0, bytecounter};  // uext
  assign n287 = n285 + 32'b00000000000000000000000000000010;
  assign n288 = n287[2:0];  // trunc
  assign n290 = n711 + 20'b00000000000000000010;
  assign n294 = ~memory_is_word;
  assign n295 = {29'b0, bytecounter};  // uext
  assign n297 = $signed(n295) < $signed(32'b00000000000000000000000000000111);
  assign n298 = n297 & n294;
  assign n299 = {29'b0, bytecounter};  // uext
  assign n301 = n299 + 32'b00000000000000000000000000000001;
  assign n302 = n301[2:0];  // trunc
  assign n304 = n711 + 20'b00000000000000000001;
  assign n308 = n298 ? n304 : n711;
  assign n309 = n298 ? n917 : n112;
  assign n312 = n298 ? 1'b0 : 1'b1;
  assign n314 = n298 ? state : 5'b01000;
  assign n315 = n298 ? n302 : bytecounter;
  assign n316 = n284 ? n290 : n308;
  assign n317 = n284 ? n892 : n309;
  assign n319 = n284 ? 1'b0 : n312;
  assign n320 = n284 ? state : n314;
  assign n321 = n284 ? n288 : n315;
  assign n322 = memory_ready ? n316 : n711;
  assign n323 = memory_ready ? n317 : n112;
  assign n324 = memory_ready ? n280 : n715;
  assign n326 = memory_ready ? n319 : 1'b0;
  assign n327 = memory_ready ? n320 : state;
  assign n328 = memory_ready ? n321 : bytecounter;
  assign n330 = state == 5'b00111;
  assign n332 = n716 + 26'b00000000000000000000000010;
  assign n333 = {14'b0, count};  // uext
  assign n334 = {14'b0, maxcount};  // uext
  assign n335 = $signed(n333) < $signed(n334);
  assign n336 = {14'b0, count};  // uext
  assign n338 = n336 + 32'b00000000000000000000000000001000;
  assign n339 = n338[17:0];  // trunc
  assign n340 = {29'b0, savetype_counter};  // uext
  assign n342 = n340 + 32'b00000000000000000000000000000001;
  assign n343 = n342[2:0];  // trunc
  assign n344 = n335 ? savetype_counter : n343;
  assign n347 = n335 ? 5'b00110 : 5'b00101;
  assign n348 = n354 ? n339 : count;
  assign n350 = n355 ? 3'b000 : bytecounter;
  assign n351 = bus_out_done ? n332 : n716;
  assign n352 = bus_out_done ? n344 : savetype_counter;
  assign n353 = bus_out_done ? n347 : state;
  assign n354 = n335 & bus_out_done;
  assign n355 = n335 & bus_out_done;
  assign n357 = state == 5'b01000;
  assign n359 = bus_out_done ? 1'b0 : n709;
  assign n361 = bus_out_done ? 1'b0 : n710;
  assign n363 = bus_out_done ? 5'b00000 : state;
  assign n365 = state == 5'b01001;
  assign n366 = {25'b0, settle};  // uext
  assign n368 = $signed(n366) < $signed(32'b00000000000000000000000001100100);
  assign n369 = {25'b0, settle};  // uext
  assign n371 = n369 + 32'b00000000000000000000000000000001;
  assign n372 = n371[6:0];  // trunc
  assign n373 = savestate_address[30:0];  // trunc
  assign n374 = n373[25:0];  // trunc
  assign n375 = n368 ? n716 : n374;
  assign n377 = n368 ? n717 : 1'b1;
  assign n380 = n368 ? 1'b0 : 1'b1;
  assign n382 = n368 ? state : 5'b01011;
  assign n383 = n368 ? n372 : settle;
  assign n384 = clock_ena_in ? n716 : n375;
  assign n385 = clock_ena_in ? n717 : n377;
  assign n387 = clock_ena_in ? 1'b0 : n380;
  assign n388 = clock_ena_in ? state : n382;
  assign n390 = clock_ena_in ? 7'b0000000 : n383;
  assign n392 = state == 5'b01010;
  assign n393 = bus_out_Dout[63:32]; // extract
  assign n395 = n393 == 32'b00000000000000001011000011001010;
  assign n396 = bus_out_Dout[31:0]; // extract
  assign n397 = savestate_address[30:0];  // trunc
  assign n398 = {1'b0, n397};  // uext
  assign n400 = n398 + 32'b00000000000000000000000000000010;
  assign n401 = n400[30:0];  // trunc
  assign n402 = n401[25:0];  // trunc
  assign n404 = n419 ? 10'b0000000000 : n705;
  assign n406 = n420 ? 1'b1 : n708;
  assign n408 = n395 ? n710 : 1'b0;
  assign n409 = n422 ? n402 : n716;
  assign n412 = n395 ? 1'b1 : 1'b0;
  assign n415 = n395 ? 5'b01100 : 5'b00000;
  assign n417 = n426 ? 18'b000000000000000001 : count;
  assign n418 = n427 ? n396 : header_amount;
  assign n419 = n395 & bus_out_done;
  assign n420 = n395 & bus_out_done;
  assign n421 = bus_out_done ? n408 : n710;
  assign n422 = n395 & bus_out_done;
  assign n424 = bus_out_done ? n412 : 1'b0;
  assign n425 = bus_out_done ? n415 : state;
  assign n426 = n395 & bus_out_done;
  assign n427 = n395 & bus_out_done;
  assign n429 = state == 5'b01011;
  assign n430 = bus_out_done ? bus_out_Dout : n704;
  assign n433 = bus_out_done ? 1'b1 : 1'b0;
  assign n435 = bus_out_done ? 5'b01101 : state;
  assign n437 = state == 5'b01100;
  assign n439 = n716 + 26'b00000000000000000000000010;
  assign n440 = {14'b0, count};  // uext
  assign n442 = $signed(n440) < $signed(32'b00000000000000000000000001000000);
  assign n443 = {14'b0, count};  // uext
  assign n445 = n443 + 32'b00000000000000000000000000000001;
  assign n446 = n445[17:0];  // trunc
  assign n448 = n705 + 10'b0000000001;
  assign n449 = n442 ? n448 : n705;
  assign n452 = n442 ? 1'b1 : 1'b0;
  assign n455 = n442 ? 5'b01100 : 5'b01110;
  assign n457 = n442 ? n446 : 18'b000000000000001000;
  assign n459 = state == 5'b01101;
  assign n460 = {29'b0, savetype_counter};  // uext
  assign n462 = $signed(n460) < $signed(32'b00000000000000000000000000000101);
  assign n464 = 3'b100 - savetype_counter;
  assign n467 = n920[17:0];  // trunc
  assign n470 = n462 ? 1'b0 : 1'b1;
  assign n473 = n462 ? 1'b0 : 1'b1;
  assign n475 = n462 ? 20'b00000000000000000000 : n711;
  assign n478 = n462 ? 1'b1 : 1'b0;
  assign n481 = n462 ? 5'b10000 : 5'b10010;
  assign n483 = n462 ? 18'b000000000000001000 : count;
  assign n484 = n462 ? n467 : maxcount;
  assign n486 = n462 ? 3'b000 : bytecounter;
  assign n488 = n462 ? 20'b00000000000000000000 : ramaddrnext;
  assign n490 = state == 5'b01110;
  assign n492 = bus_out_done ? 5'b10001 : state;
  assign n494 = state == 5'b10000;
  assign n496 = ramaddrnext + 20'b00000000000000000010;
  assign n498 = ramaddrnext + 20'b00000000000000000001;
  assign n499 = memory_is_word ? n496 : n498;
  assign n523 = {3'b0, bytecounter};  // uext
  assign n525 = n523 + 6'b000001;
  assign n528 = {29'b0, bytecounter};  // uext
  assign n530 = $signed(n528) < $signed(32'b00000000000000000000000000000110);
  assign n531 = n530 & memory_is_word;
  assign n532 = {29'b0, bytecounter};  // uext
  assign n534 = n532 + 32'b00000000000000000000000000000010;
  assign n535 = n534[2:0];  // trunc
  assign n536 = ~memory_is_word;
  assign n537 = {29'b0, bytecounter};  // uext
  assign n539 = $signed(n537) < $signed(32'b00000000000000000000000000000111);
  assign n540 = n539 & n536;
  assign n541 = {29'b0, bytecounter};  // uext
  assign n543 = n541 + 32'b00000000000000000000000000000001;
  assign n544 = n543[2:0];  // trunc
  assign n546 = n716 + 26'b00000000000000000000000010;
  assign n547 = {14'b0, count};  // uext
  assign n548 = {14'b0, maxcount};  // uext
  assign n549 = $signed(n547) < $signed(n548);
  assign n550 = {14'b0, count};  // uext
  assign n552 = n550 + 32'b00000000000000000000000000001000;
  assign n553 = n552[17:0];  // trunc
  assign n556 = n549 ? 1'b1 : 1'b0;
  assign n559 = n549 ? 5'b10000 : 5'b01111;
  assign n560 = n549 ? n553 : count;
  assign n562 = n549 ? 3'b000 : bytecounter;
  assign n563 = n540 ? n716 : n546;
  assign n565 = n540 ? 1'b0 : n556;
  assign n566 = n540 ? state : n559;
  assign n567 = n540 ? count : n560;
  assign n568 = n540 ? n544 : n562;
  assign n569 = n531 ? n716 : n563;
  assign n571 = n531 ? 1'b0 : n565;
  assign n572 = n531 ? state : n566;
  assign n573 = n531 ? count : n567;
  assign n574 = n531 ? n535 : n568;
  assign n575 = memory_ready ? ramaddrnext : n711;
  assign n576 = memory_ready ? n945 : n114;
  assign n577 = {n949, n946};
  assign n578 = memory_ready ? n577 : n714;
  assign n579 = memory_ready ? n569 : n716;
  assign n581 = memory_ready ? n571 : 1'b0;
  assign n582 = memory_ready ? n572 : state;
  assign n583 = memory_ready ? n573 : count;
  assign n584 = memory_ready ? n574 : bytecounter;
  assign n585 = memory_ready ? n499 : ramaddrnext;
  assign n587 = state == 5'b10001;
  assign n588 = {29'b0, savetype_counter};  // uext
  assign n590 = n588 + 32'b00000000000000000000000000000001;
  assign n591 = n590[2:0];  // trunc
  assign n592 = memory_ready ? n591 : savetype_counter;
  assign n594 = memory_ready ? 5'b01110 : state;
  assign n596 = state == 5'b01111;
  assign n598 = state == 5'b10010;
  assign n599 = {n598, n596, n587, n494, n490, n459, n437, n429, n392, n365, n357, n330, n258, n248, n207, n184, n182, n147, n139};
  always @*
    case (n599)
      19'b1000000000000000000: n602 = 1'b0;
      19'b0100000000000000000: n602 = 1'b0;
      19'b0010000000000000000: n602 = 1'b0;
      19'b0001000000000000000: n602 = 1'b0;
      19'b0000100000000000000: n602 = n470;
      19'b0000010000000000000: n602 = 1'b0;
      19'b0000001000000000000: n602 = 1'b0;
      19'b0000000100000000000: n602 = 1'b0;
      19'b0000000010000000000: n602 = 1'b0;
      19'b0000000001000000000: n602 = 1'b0;
      19'b0000000000100000000: n602 = 1'b0;
      19'b0000000000010000000: n602 = 1'b0;
      19'b0000000000001000000: n602 = 1'b0;
      19'b0000000000000100000: n602 = 1'b0;
      19'b0000000000000010000: n602 = 1'b0;
      19'b0000000000000001000: n602 = 1'b0;
      19'b0000000000000000100: n602 = 1'b0;
      19'b0000000000000000010: n602 = 1'b0;
      19'b0000000000000000001: n602 = n130;
      default: n602 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n606 = 1'b0;
      19'b0100000000000000000: n606 = 1'b0;
      19'b0010000000000000000: n606 = 1'b0;
      19'b0001000000000000000: n606 = 1'b0;
      19'b0000100000000000000: n606 = n473;
      19'b0000010000000000000: n606 = 1'b0;
      19'b0000001000000000000: n606 = 1'b0;
      19'b0000000100000000000: n606 = 1'b0;
      19'b0000000010000000000: n606 = 1'b0;
      19'b0000000001000000000: n606 = 1'b0;
      19'b0000000000100000000: n606 = 1'b0;
      19'b0000000000010000000: n606 = 1'b0;
      19'b0000000000001000000: n606 = 1'b0;
      19'b0000000000000100000: n606 = 1'b0;
      19'b0000000000000010000: n606 = 1'b0;
      19'b0000000000000001000: n606 = 1'b0;
      19'b0000000000000000100: n606 = 1'b0;
      19'b0000000000000000010: n606 = 1'b0;
      19'b0000000000000000001: n606 = 1'b0;
      default: n606 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n609 = n704;
      19'b0100000000000000000: n609 = n704;
      19'b0010000000000000000: n609 = n704;
      19'b0001000000000000000: n609 = n704;
      19'b0000100000000000000: n609 = n704;
      19'b0000010000000000000: n609 = n704;
      19'b0000001000000000000: n609 = n430;
      19'b0000000100000000000: n609 = n704;
      19'b0000000010000000000: n609 = n704;
      19'b0000000001000000000: n609 = n704;
      19'b0000000000100000000: n609 = n704;
      19'b0000000000010000000: n609 = n704;
      19'b0000000000001000000: n609 = n704;
      19'b0000000000000100000: n609 = n704;
      19'b0000000000000010000: n609 = n704;
      19'b0000000000000001000: n609 = n704;
      19'b0000000000000000100: n609 = n704;
      19'b0000000000000000010: n609 = n704;
      19'b0000000000000000001: n609 = n704;
      default: n609 = 64'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n611 = n705;
      19'b0100000000000000000: n611 = n705;
      19'b0010000000000000000: n611 = n705;
      19'b0001000000000000000: n611 = n705;
      19'b0000100000000000000: n611 = n705;
      19'b0000010000000000000: n611 = n449;
      19'b0000001000000000000: n611 = n705;
      19'b0000000100000000000: n611 = n404;
      19'b0000000010000000000: n611 = n705;
      19'b0000000001000000000: n611 = n705;
      19'b0000000000100000000: n611 = n705;
      19'b0000000000010000000: n611 = n705;
      19'b0000000000001000000: n611 = n705;
      19'b0000000000000100000: n611 = n705;
      19'b0000000000000010000: n611 = n196;
      19'b0000000000000001000: n611 = n705;
      19'b0000000000000000100: n611 = n173;
      19'b0000000000000000010: n611 = n705;
      19'b0000000000000000001: n611 = n705;
      default: n611 = 10'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n614 = 1'b0;
      19'b0100000000000000000: n614 = 1'b0;
      19'b0010000000000000000: n614 = 1'b0;
      19'b0001000000000000000: n614 = 1'b0;
      19'b0000100000000000000: n614 = 1'b0;
      19'b0000010000000000000: n614 = 1'b0;
      19'b0000001000000000000: n614 = n433;
      19'b0000000100000000000: n614 = 1'b0;
      19'b0000000010000000000: n614 = 1'b0;
      19'b0000000001000000000: n614 = 1'b0;
      19'b0000000000100000000: n614 = 1'b0;
      19'b0000000000010000000: n614 = 1'b0;
      19'b0000000000001000000: n614 = 1'b0;
      19'b0000000000000100000: n614 = 1'b0;
      19'b0000000000000010000: n614 = 1'b0;
      19'b0000000000000001000: n614 = 1'b0;
      19'b0000000000000000100: n614 = 1'b0;
      19'b0000000000000000010: n614 = 1'b0;
      19'b0000000000000000001: n614 = 1'b0;
      default: n614 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n618 = 1'b0;
      19'b0100000000000000000: n618 = 1'b0;
      19'b0010000000000000000: n618 = 1'b0;
      19'b0001000000000000000: n618 = 1'b0;
      19'b0000100000000000000: n618 = 1'b0;
      19'b0000010000000000000: n618 = 1'b0;
      19'b0000001000000000000: n618 = 1'b0;
      19'b0000000100000000000: n618 = 1'b0;
      19'b0000000010000000000: n618 = 1'b0;
      19'b0000000001000000000: n618 = 1'b0;
      19'b0000000000100000000: n618 = 1'b0;
      19'b0000000000010000000: n618 = 1'b0;
      19'b0000000000001000000: n618 = 1'b0;
      19'b0000000000000100000: n618 = 1'b0;
      19'b0000000000000010000: n618 = 1'b0;
      19'b0000000000000001000: n618 = 1'b0;
      19'b0000000000000000100: n618 = 1'b0;
      19'b0000000000000000010: n618 = 1'b0;
      19'b0000000000000000001: n618 = n133;
      default: n618 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n622 = 1'b0;
      19'b0100000000000000000: n622 = n708;
      19'b0010000000000000000: n622 = n708;
      19'b0001000000000000000: n622 = n708;
      19'b0000100000000000000: n622 = n708;
      19'b0000010000000000000: n622 = n708;
      19'b0000001000000000000: n622 = n708;
      19'b0000000100000000000: n622 = n406;
      19'b0000000010000000000: n622 = n708;
      19'b0000000001000000000: n622 = n708;
      19'b0000000000100000000: n622 = n708;
      19'b0000000000010000000: n622 = n708;
      19'b0000000000001000000: n622 = n708;
      19'b0000000000000100000: n622 = n708;
      19'b0000000000000010000: n622 = n708;
      19'b0000000000000001000: n622 = n708;
      19'b0000000000000000100: n622 = n708;
      19'b0000000000000000010: n622 = n708;
      19'b0000000000000000001: n622 = n708;
      default: n622 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n624 = n709;
      19'b0100000000000000000: n624 = n709;
      19'b0010000000000000000: n624 = n709;
      19'b0001000000000000000: n624 = n709;
      19'b0000100000000000000: n624 = n709;
      19'b0000010000000000000: n624 = n709;
      19'b0000001000000000000: n624 = n709;
      19'b0000000100000000000: n624 = n709;
      19'b0000000010000000000: n624 = n709;
      19'b0000000001000000000: n624 = n359;
      19'b0000000000100000000: n624 = n709;
      19'b0000000000010000000: n624 = n709;
      19'b0000000000001000000: n624 = n709;
      19'b0000000000000100000: n624 = n709;
      19'b0000000000000010000: n624 = n709;
      19'b0000000000000001000: n624 = n709;
      19'b0000000000000000100: n624 = n174;
      19'b0000000000000000010: n624 = n709;
      19'b0000000000000000001: n624 = n709;
      default: n624 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n627 = 1'b0;
      19'b0100000000000000000: n627 = n710;
      19'b0010000000000000000: n627 = n710;
      19'b0001000000000000000: n627 = n710;
      19'b0000100000000000000: n627 = n710;
      19'b0000010000000000000: n627 = n710;
      19'b0000001000000000000: n627 = n710;
      19'b0000000100000000000: n627 = n421;
      19'b0000000010000000000: n627 = n710;
      19'b0000000001000000000: n627 = n361;
      19'b0000000000100000000: n627 = n710;
      19'b0000000000010000000: n627 = n710;
      19'b0000000000001000000: n627 = n710;
      19'b0000000000000100000: n627 = n710;
      19'b0000000000000010000: n627 = n710;
      19'b0000000000000001000: n627 = n710;
      19'b0000000000000000100: n627 = n710;
      19'b0000000000000000010: n627 = n141;
      19'b0000000000000000001: n627 = n134;
      default: n627 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n629 = n711;
      19'b0100000000000000000: n629 = n711;
      19'b0010000000000000000: n629 = n575;
      19'b0001000000000000000: n629 = n711;
      19'b0000100000000000000: n629 = n475;
      19'b0000010000000000000: n629 = n711;
      19'b0000001000000000000: n629 = n711;
      19'b0000000100000000000: n629 = n711;
      19'b0000000010000000000: n629 = n711;
      19'b0000000001000000000: n629 = n711;
      19'b0000000000100000000: n629 = n711;
      19'b0000000000010000000: n629 = n322;
      19'b0000000000001000000: n629 = n253;
      19'b0000000000000100000: n629 = n231;
      19'b0000000000000010000: n629 = n711;
      19'b0000000000000001000: n629 = n711;
      19'b0000000000000000100: n629 = n711;
      19'b0000000000000000010: n629 = n711;
      19'b0000000000000000001: n629 = n711;
      default: n629 = 20'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n631 = n112;
      19'b0100000000000000000: n631 = n112;
      19'b0010000000000000000: n631 = n112;
      19'b0001000000000000000: n631 = n112;
      19'b0000100000000000000: n631 = n112;
      19'b0000010000000000000: n631 = n112;
      19'b0000001000000000000: n631 = n112;
      19'b0000000100000000000: n631 = n112;
      19'b0000000010000000000: n631 = n112;
      19'b0000000001000000000: n631 = n112;
      19'b0000000000100000000: n631 = n112;
      19'b0000000000010000000: n631 = n323;
      19'b0000000000001000000: n631 = n782;
      19'b0000000000000100000: n631 = n232;
      19'b0000000000000010000: n631 = n112;
      19'b0000000000000001000: n631 = n112;
      19'b0000000000000000100: n631 = n112;
      19'b0000000000000000010: n631 = n112;
      19'b0000000000000000001: n631 = n112;
      default: n631 = 5'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n633 = n114;
      19'b0100000000000000000: n633 = n114;
      19'b0010000000000000000: n633 = n576;
      19'b0001000000000000000: n633 = n114;
      19'b0000100000000000000: n633 = n114;
      19'b0000010000000000000: n633 = n114;
      19'b0000001000000000000: n633 = n114;
      19'b0000000100000000000: n633 = n114;
      19'b0000000010000000000: n633 = n114;
      19'b0000000001000000000: n633 = n114;
      19'b0000000000100000000: n633 = n114;
      19'b0000000000010000000: n633 = n114;
      19'b0000000000001000000: n633 = n114;
      19'b0000000000000100000: n633 = n114;
      19'b0000000000000010000: n633 = n114;
      19'b0000000000000001000: n633 = n114;
      19'b0000000000000000100: n633 = n114;
      19'b0000000000000000010: n633 = n114;
      19'b0000000000000000001: n633 = n114;
      default: n633 = 5'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n635 = n714;
      19'b0100000000000000000: n635 = n714;
      19'b0010000000000000000: n635 = n578;
      19'b0001000000000000000: n635 = n714;
      19'b0000100000000000000: n635 = n714;
      19'b0000010000000000000: n635 = n714;
      19'b0000001000000000000: n635 = n714;
      19'b0000000100000000000: n635 = n714;
      19'b0000000010000000000: n635 = n714;
      19'b0000000001000000000: n635 = n714;
      19'b0000000000100000000: n635 = n714;
      19'b0000000000010000000: n635 = n714;
      19'b0000000000001000000: n635 = n714;
      19'b0000000000000100000: n635 = n714;
      19'b0000000000000010000: n635 = n714;
      19'b0000000000000001000: n635 = n714;
      19'b0000000000000000100: n635 = n714;
      19'b0000000000000000010: n635 = n714;
      19'b0000000000000000001: n635 = n714;
      default: n635 = 16'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n637 = n715;
      19'b0100000000000000000: n637 = n715;
      19'b0010000000000000000: n637 = n715;
      19'b0001000000000000000: n637 = n715;
      19'b0000100000000000000: n637 = n715;
      19'b0000010000000000000: n637 = n715;
      19'b0000001000000000000: n637 = n715;
      19'b0000000100000000000: n637 = n715;
      19'b0000000010000000000: n637 = n715;
      19'b0000000001000000000: n637 = n715;
      19'b0000000000100000000: n637 = n715;
      19'b0000000000010000000: n637 = n324;
      19'b0000000000001000000: n637 = n715;
      19'b0000000000000100000: n637 = n233;
      19'b0000000000000010000: n637 = n715;
      19'b0000000000000001000: n637 = BUS_Dout;
      19'b0000000000000000100: n637 = n715;
      19'b0000000000000000010: n637 = n715;
      19'b0000000000000000001: n637 = n715;
      default: n637 = 64'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n639 = n716;
      19'b0100000000000000000: n639 = n716;
      19'b0010000000000000000: n639 = n579;
      19'b0001000000000000000: n639 = n716;
      19'b0000100000000000000: n639 = n716;
      19'b0000010000000000000: n639 = n439;
      19'b0000001000000000000: n639 = n716;
      19'b0000000100000000000: n639 = n409;
      19'b0000000010000000000: n639 = n384;
      19'b0000000001000000000: n639 = n716;
      19'b0000000000100000000: n639 = n351;
      19'b0000000000010000000: n639 = n716;
      19'b0000000000001000000: n639 = n716;
      19'b0000000000000100000: n639 = n234;
      19'b0000000000000010000: n639 = n203;
      19'b0000000000000001000: n639 = n716;
      19'b0000000000000000100: n639 = n175;
      19'b0000000000000000010: n639 = n716;
      19'b0000000000000000001: n639 = n716;
      default: n639 = 26'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n641 = n717;
      19'b0100000000000000000: n641 = n717;
      19'b0010000000000000000: n641 = n717;
      19'b0001000000000000000: n641 = n717;
      19'b0000100000000000000: n641 = n717;
      19'b0000010000000000000: n641 = n717;
      19'b0000001000000000000: n641 = n717;
      19'b0000000100000000000: n641 = n717;
      19'b0000000010000000000: n641 = n385;
      19'b0000000001000000000: n641 = n717;
      19'b0000000000100000000: n641 = n717;
      19'b0000000000010000000: n641 = n717;
      19'b0000000000001000000: n641 = n717;
      19'b0000000000000100000: n641 = n717;
      19'b0000000000000010000: n641 = n717;
      19'b0000000000000001000: n641 = n717;
      19'b0000000000000000100: n641 = n176;
      19'b0000000000000000010: n641 = n717;
      19'b0000000000000000001: n641 = n717;
      default: n641 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n645 = 1'b0;
      19'b0100000000000000000: n645 = 1'b0;
      19'b0010000000000000000: n645 = n581;
      19'b0001000000000000000: n645 = 1'b0;
      19'b0000100000000000000: n645 = n478;
      19'b0000010000000000000: n645 = n452;
      19'b0000001000000000000: n645 = 1'b0;
      19'b0000000100000000000: n645 = n424;
      19'b0000000010000000000: n645 = n387;
      19'b0000000001000000000: n645 = 1'b0;
      19'b0000000000100000000: n645 = 1'b0;
      19'b0000000000010000000: n645 = n326;
      19'b0000000000001000000: n645 = 1'b0;
      19'b0000000000000100000: n645 = n237;
      19'b0000000000000010000: n645 = 1'b0;
      19'b0000000000000001000: n645 = 1'b1;
      19'b0000000000000000100: n645 = 1'b0;
      19'b0000000000000000010: n645 = 1'b0;
      19'b0000000000000000001: n645 = 1'b0;
      default: n645 = 1'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n649 = 8'b11111111;
      19'b0100000000000000000: n649 = 8'b11111111;
      19'b0010000000000000000: n649 = 8'b11111111;
      19'b0001000000000000000: n649 = 8'b11111111;
      19'b0000100000000000000: n649 = 8'b11111111;
      19'b0000010000000000000: n649 = 8'b11111111;
      19'b0000001000000000000: n649 = 8'b11111111;
      19'b0000000100000000000: n649 = 8'b11111111;
      19'b0000000010000000000: n649 = 8'b11111111;
      19'b0000000001000000000: n649 = 8'b11111111;
      19'b0000000000100000000: n649 = 8'b11111111;
      19'b0000000000010000000: n649 = 8'b11111111;
      19'b0000000000001000000: n649 = 8'b11111111;
      19'b0000000000000100000: n649 = n239;
      19'b0000000000000010000: n649 = 8'b11111111;
      19'b0000000000000001000: n649 = 8'b11111111;
      19'b0000000000000000100: n649 = 8'b11111111;
      19'b0000000000000000010: n649 = 8'b11111111;
      19'b0000000000000000001: n649 = 8'b11111111;
      default: n649 = 8'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n653 = savetype_counter;
      19'b0100000000000000000: n653 = n592;
      19'b0010000000000000000: n653 = savetype_counter;
      19'b0001000000000000000: n653 = savetype_counter;
      19'b0000100000000000000: n653 = savetype_counter;
      19'b0000010000000000000: n653 = savetype_counter;
      19'b0000001000000000000: n653 = savetype_counter;
      19'b0000000100000000000: n653 = savetype_counter;
      19'b0000000010000000000: n653 = savetype_counter;
      19'b0000000001000000000: n653 = savetype_counter;
      19'b0000000000100000000: n653 = n352;
      19'b0000000000010000000: n653 = savetype_counter;
      19'b0000000000001000000: n653 = savetype_counter;
      19'b0000000000000100000: n653 = savetype_counter;
      19'b0000000000000010000: n653 = savetype_counter;
      19'b0000000000000001000: n653 = savetype_counter;
      19'b0000000000000000100: n653 = savetype_counter;
      19'b0000000000000000010: n653 = savetype_counter;
      19'b0000000000000000001: n653 = 3'b000;
      default: n653 = 3'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n658 = 5'b00000;
      19'b0100000000000000000: n658 = n594;
      19'b0010000000000000000: n658 = n582;
      19'b0001000000000000000: n658 = n492;
      19'b0000100000000000000: n658 = n481;
      19'b0000010000000000000: n658 = n455;
      19'b0000001000000000000: n658 = n435;
      19'b0000000100000000000: n658 = n425;
      19'b0000000010000000000: n658 = n388;
      19'b0000000001000000000: n658 = n363;
      19'b0000000000100000000: n658 = n353;
      19'b0000000000010000000: n658 = n327;
      19'b0000000000001000000: n658 = 5'b00111;
      19'b0000000000000100000: n658 = n241;
      19'b0000000000000010000: n658 = n204;
      19'b0000000000000001000: n658 = 5'b00100;
      19'b0000000000000000100: n658 = n177;
      19'b0000000000000000010: n658 = n143;
      19'b0000000000000000001: n658 = n135;
      default: n658 = 5'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n660 = count;
      19'b0100000000000000000: n660 = count;
      19'b0010000000000000000: n660 = n583;
      19'b0001000000000000000: n660 = count;
      19'b0000100000000000000: n660 = n483;
      19'b0000010000000000000: n660 = n457;
      19'b0000001000000000000: n660 = count;
      19'b0000000100000000000: n660 = n417;
      19'b0000000010000000000: n660 = count;
      19'b0000000001000000000: n660 = count;
      19'b0000000000100000000: n660 = n348;
      19'b0000000000010000000: n660 = count;
      19'b0000000000001000000: n660 = count;
      19'b0000000000000100000: n660 = n243;
      19'b0000000000000010000: n660 = n205;
      19'b0000000000000001000: n660 = count;
      19'b0000000000000000100: n660 = n178;
      19'b0000000000000000010: n660 = count;
      19'b0000000000000000001: n660 = count;
      default: n660 = 18'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n662 = maxcount;
      19'b0100000000000000000: n662 = maxcount;
      19'b0010000000000000000: n662 = maxcount;
      19'b0001000000000000000: n662 = maxcount;
      19'b0000100000000000000: n662 = n484;
      19'b0000010000000000000: n662 = maxcount;
      19'b0000001000000000000: n662 = maxcount;
      19'b0000000100000000000: n662 = maxcount;
      19'b0000000010000000000: n662 = maxcount;
      19'b0000000001000000000: n662 = maxcount;
      19'b0000000000100000000: n662 = maxcount;
      19'b0000000000010000000: n662 = maxcount;
      19'b0000000000001000000: n662 = maxcount;
      19'b0000000000000100000: n662 = n244;
      19'b0000000000000010000: n662 = maxcount;
      19'b0000000000000001000: n662 = maxcount;
      19'b0000000000000000100: n662 = maxcount;
      19'b0000000000000000010: n662 = maxcount;
      19'b0000000000000000001: n662 = maxcount;
      default: n662 = 18'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n664 = settle;
      19'b0100000000000000000: n664 = settle;
      19'b0010000000000000000: n664 = settle;
      19'b0001000000000000000: n664 = settle;
      19'b0000100000000000000: n664 = settle;
      19'b0000010000000000000: n664 = settle;
      19'b0000001000000000000: n664 = settle;
      19'b0000000100000000000: n664 = settle;
      19'b0000000010000000000: n664 = n390;
      19'b0000000001000000000: n664 = settle;
      19'b0000000000100000000: n664 = settle;
      19'b0000000000010000000: n664 = settle;
      19'b0000000000001000000: n664 = settle;
      19'b0000000000000100000: n664 = settle;
      19'b0000000000000010000: n664 = settle;
      19'b0000000000000001000: n664 = settle;
      19'b0000000000000000100: n664 = n180;
      19'b0000000000000000010: n664 = n145;
      19'b0000000000000000001: n664 = n136;
      default: n664 = 7'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n666 = bytecounter;
      19'b0100000000000000000: n666 = bytecounter;
      19'b0010000000000000000: n666 = n584;
      19'b0001000000000000000: n666 = bytecounter;
      19'b0000100000000000000: n666 = n486;
      19'b0000010000000000000: n666 = bytecounter;
      19'b0000001000000000000: n666 = bytecounter;
      19'b0000000100000000000: n666 = bytecounter;
      19'b0000000010000000000: n666 = bytecounter;
      19'b0000000001000000000: n666 = bytecounter;
      19'b0000000000100000000: n666 = n350;
      19'b0000000000010000000: n666 = n328;
      19'b0000000000001000000: n666 = bytecounter;
      19'b0000000000000100000: n666 = n246;
      19'b0000000000000010000: n666 = bytecounter;
      19'b0000000000000001000: n666 = bytecounter;
      19'b0000000000000000100: n666 = bytecounter;
      19'b0000000000000000010: n666 = bytecounter;
      19'b0000000000000000001: n666 = bytecounter;
      default: n666 = 3'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n668 = ramaddrnext;
      19'b0100000000000000000: n668 = ramaddrnext;
      19'b0010000000000000000: n668 = n585;
      19'b0001000000000000000: n668 = ramaddrnext;
      19'b0000100000000000000: n668 = n488;
      19'b0000010000000000000: n668 = ramaddrnext;
      19'b0000001000000000000: n668 = ramaddrnext;
      19'b0000000100000000000: n668 = ramaddrnext;
      19'b0000000010000000000: n668 = ramaddrnext;
      19'b0000000001000000000: n668 = ramaddrnext;
      19'b0000000000100000000: n668 = ramaddrnext;
      19'b0000000000010000000: n668 = ramaddrnext;
      19'b0000000000001000000: n668 = ramaddrnext;
      19'b0000000000000100000: n668 = ramaddrnext;
      19'b0000000000000010000: n668 = ramaddrnext;
      19'b0000000000000001000: n668 = ramaddrnext;
      19'b0000000000000000100: n668 = ramaddrnext;
      19'b0000000000000000010: n668 = ramaddrnext;
      19'b0000000000000000001: n668 = ramaddrnext;
      default: n668 = 20'bX;
    endcase
  always @*
    case (n599)
      19'b1000000000000000000: n670 = header_amount;
      19'b0100000000000000000: n670 = header_amount;
      19'b0010000000000000000: n670 = header_amount;
      19'b0001000000000000000: n670 = header_amount;
      19'b0000100000000000000: n670 = header_amount;
      19'b0000010000000000000: n670 = header_amount;
      19'b0000001000000000000: n670 = header_amount;
      19'b0000000100000000000: n670 = n418;
      19'b0000000010000000000: n670 = header_amount;
      19'b0000000001000000000: n670 = header_amount;
      19'b0000000000100000000: n670 = header_amount;
      19'b0000000000010000000: n670 = header_amount;
      19'b0000000000001000000: n670 = header_amount;
      19'b0000000000000100000: n670 = header_amount;
      19'b0000000000000010000: n670 = header_amount;
      19'b0000000000000001000: n670 = header_amount;
      19'b0000000000000000100: n670 = header_amount;
      19'b0000000000000000010: n670 = header_amount;
      19'b0000000000000000001: n670 = n137;
      default: n670 = 32'bX;
    endcase
  assign n700 = n37[159:32]; // extract
  assign n701 = {n700, n722};
  always @(posedge clk)
    n702 <= n602;
  initial
    n702 = 1'b0;
  always @(posedge clk)
    n703 <= n606;
  initial
    n703 = 1'b0;
  always @(posedge clk)
    n704 <= n609;
  initial
    n704 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  always @(posedge clk)
    n705 <= n611;
  initial
    n705 = 10'b0000000000;
  always @(posedge clk)
    n706 <= n614;
  initial
    n706 = 1'b0;
  always @(posedge clk)
    n707 <= n618;
  initial
    n707 = 1'b0;
  always @(posedge clk)
    n708 <= n622;
  initial
    n708 = 1'b0;
  always @(posedge clk)
    n709 <= n624;
  initial
    n709 = 1'b0;
  always @(posedge clk)
    n710 <= n627;
  initial
    n710 = 1'b0;
  always @(posedge clk)
    n711 <= n629;
  initial
    n711 = 20'b00000000000000000000;
  always @(posedge clk)
    n712 <= n631;
  initial
    n712 = 5'b00000;
  always @(posedge clk)
    n713 <= n633;
  initial
    n713 = 5'b00000;
  always @(posedge clk)
    n714 <= n635;
  initial
    n714 = 16'b0000000000000000;
  always @(posedge clk)
    n715 <= n637;
  initial
    n715 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  always @(posedge clk)
    n716 <= n639;
  initial
    n716 = 26'b00000000000000000000000000;
  always @(posedge clk)
    n717 <= n641;
  initial
    n717 = 1'b0;
  always @(posedge clk)
    n718 <= n645;
  initial
    n718 = 1'b0;
  always @(posedge clk)
    n719 <= n649;
  initial
    n719 = 8'b00000000;
  always @(posedge clk)
    n720 <= n653;
  assign n721 = n37[31:0]; // extract
  always @(posedge clk)
    n722 <= n108;
  initial
    n722 = n37[31:0];
  always @(posedge clk)
    n723 <= n658;
  initial
    n723 = 5'b00000;
  always @(posedge clk)
    n724 <= n660;
  initial
    n724 = 18'b000000000000000000;
  always @(posedge clk)
    n725 <= n662;
  always @(posedge clk)
    n726 <= n664;
  initial
    n726 = 7'b0000000;
  always @(posedge clk)
    n727 <= n666;
  initial
    n727 = 3'b000;
  always @(posedge clk)
    n728 <= n668;
  initial
    n728 = 20'b00000000000000000000;
  always @(posedge clk)
    n729 <= n670;
  initial
    n729 = 32'b00000000000000000000000000000000;
  assign n731 = {96'bX, savetypes};
  assign n732 = n731[n215 * 32 +: 32]; //(Bmux)
  assign n733 = savetype_counter[2]; // extract
  assign n734 = ~n733;
  assign n735 = savetype_counter[1]; // extract
  assign n736 = ~n735;
  assign n737 = n734 & n736;
  assign n738 = n734 & n735;
  assign n739 = n733 & n736;
  assign n740 = savetype_counter[0]; // extract
  assign n741 = ~n740;
  assign n742 = n737 & n741;
  assign n743 = n737 & n740;
  assign n744 = n738 & n741;
  assign n745 = n738 & n740;
  assign n746 = n739 & n741;
  assign n747 = n112[0]; // extract
  assign n748 = n742 ? 1'b1 : n747;
  assign n749 = n112[1]; // extract
  assign n750 = n743 ? 1'b1 : n749;
  assign n751 = n112[2]; // extract
  assign n752 = n744 ? 1'b1 : n751;
  assign n753 = n112[3]; // extract
  assign n754 = n745 ? 1'b1 : n753;
  assign n755 = n112[4]; // extract
  assign n756 = n746 ? 1'b1 : n755;
  assign n757 = {n756, n754, n752, n750, n748};
  assign n758 = savetype_counter[2]; // extract
  assign n759 = ~n758;
  assign n760 = savetype_counter[1]; // extract
  assign n761 = ~n760;
  assign n762 = n759 & n761;
  assign n763 = n759 & n760;
  assign n764 = n758 & n761;
  assign n765 = savetype_counter[0]; // extract
  assign n766 = ~n765;
  assign n767 = n762 & n766;
  assign n768 = n762 & n765;
  assign n769 = n763 & n766;
  assign n770 = n763 & n765;
  assign n771 = n764 & n766;
  assign n772 = n112[0]; // extract
  assign n773 = n767 ? 1'b1 : n772;
  assign n774 = n112[1]; // extract
  assign n775 = n768 ? 1'b1 : n774;
  assign n776 = n112[2]; // extract
  assign n777 = n769 ? 1'b1 : n776;
  assign n778 = n112[3]; // extract
  assign n779 = n770 ? 1'b1 : n778;
  assign n780 = n112[4]; // extract
  assign n781 = n771 ? 1'b1 : n780;
  assign n782 = {n781, n779, n777, n775, n773};
  assign n783 = bytecounter[2]; // extract
  assign n784 = ~n783;
  assign n785 = bytecounter[1]; // extract
  assign n786 = ~n785;
  assign n787 = n784 & n786;
  assign n788 = n784 & n785;
  assign n789 = n783 & n786;
  assign n790 = n783 & n785;
  assign n791 = bytecounter[0]; // extract
  assign n792 = ~n791;
  assign n793 = n787 & n792;
  assign n794 = n787 & n791;
  assign n795 = n788 & n792;
  assign n796 = n788 & n791;
  assign n797 = n789 & n792;
  assign n798 = n789 & n791;
  assign n799 = n790 & n792;
  assign n800 = n715[15:0]; // extract
  assign n801 = n793 ? n268 : n800;
  assign n802 = n801[7:0]; // extract
  assign n803 = n801[15:8]; // extract
  assign n804 = n715[23:16]; // extract
  assign n805 = {n804, n803};
  assign n806 = n794 ? n268 : n805;
  assign n807 = n806[7:0]; // extract
  assign n808 = n806[15:8]; // extract
  assign n809 = n715[31:24]; // extract
  assign n810 = {n809, n808};
  assign n811 = n795 ? n268 : n810;
  assign n812 = n811[7:0]; // extract
  assign n813 = n811[15:8]; // extract
  assign n814 = n715[39:32]; // extract
  assign n815 = {n814, n813};
  assign n816 = n796 ? n268 : n815;
  assign n817 = n816[7:0]; // extract
  assign n818 = n816[15:8]; // extract
  assign n819 = n715[47:40]; // extract
  assign n820 = {n819, n818};
  assign n821 = n797 ? n268 : n820;
  assign n822 = n821[7:0]; // extract
  assign n823 = n821[15:8]; // extract
  assign n824 = n715[55:48]; // extract
  assign n825 = {n824, n823};
  assign n826 = n798 ? n268 : n825;
  assign n827 = n826[7:0]; // extract
  assign n828 = n826[15:8]; // extract
  assign n829 = n715[63:56]; // extract
  assign n830 = {n829, n828};
  assign n831 = n799 ? n268 : n830;
  assign n832 = {n831, n827, n822, n817, n812, n807, n802};
  assign n833 = bytecounter[2]; // extract
  assign n834 = ~n833;
  assign n835 = bytecounter[1]; // extract
  assign n836 = ~n835;
  assign n837 = n834 & n836;
  assign n838 = n834 & n835;
  assign n839 = n833 & n836;
  assign n840 = n833 & n835;
  assign n841 = bytecounter[0]; // extract
  assign n842 = ~n841;
  assign n843 = n837 & n842;
  assign n844 = n837 & n841;
  assign n845 = n838 & n842;
  assign n846 = n838 & n841;
  assign n847 = n839 & n842;
  assign n848 = n839 & n841;
  assign n849 = n840 & n842;
  assign n850 = n840 & n841;
  assign n851 = n715[7:0]; // extract
  assign n852 = n843 ? save_ramreaddata : n851;
  assign n853 = n715[15:8]; // extract
  assign n854 = n844 ? save_ramreaddata : n853;
  assign n855 = n715[23:16]; // extract
  assign n856 = n845 ? save_ramreaddata : n855;
  assign n857 = n715[31:24]; // extract
  assign n858 = n846 ? save_ramreaddata : n857;
  assign n859 = n715[39:32]; // extract
  assign n860 = n847 ? save_ramreaddata : n859;
  assign n861 = n715[47:40]; // extract
  assign n862 = n848 ? save_ramreaddata : n861;
  assign n863 = n715[55:48]; // extract
  assign n864 = n849 ? save_ramreaddata : n863;
  assign n865 = n715[63:56]; // extract
  assign n866 = n850 ? save_ramreaddata : n865;
  assign n867 = {n866, n864, n862, n860, n858, n856, n854, n852};
  assign n868 = savetype_counter[2]; // extract
  assign n869 = ~n868;
  assign n870 = savetype_counter[1]; // extract
  assign n871 = ~n870;
  assign n872 = n869 & n871;
  assign n873 = n869 & n870;
  assign n874 = n868 & n871;
  assign n875 = savetype_counter[0]; // extract
  assign n876 = ~n875;
  assign n877 = n872 & n876;
  assign n878 = n872 & n875;
  assign n879 = n873 & n876;
  assign n880 = n873 & n875;
  assign n881 = n874 & n876;
  assign n882 = n112[0]; // extract
  assign n883 = n877 ? 1'b1 : n882;
  assign n884 = n112[1]; // extract
  assign n885 = n878 ? 1'b1 : n884;
  assign n886 = n112[2]; // extract
  assign n887 = n879 ? 1'b1 : n886;
  assign n888 = n112[3]; // extract
  assign n889 = n880 ? 1'b1 : n888;
  assign n890 = n112[4]; // extract
  assign n891 = n881 ? 1'b1 : n890;
  assign n892 = {n891, n889, n887, n885, n883};
  assign n893 = savetype_counter[2]; // extract
  assign n894 = ~n893;
  assign n895 = savetype_counter[1]; // extract
  assign n896 = ~n895;
  assign n897 = n894 & n896;
  assign n898 = n894 & n895;
  assign n899 = n893 & n896;
  assign n900 = savetype_counter[0]; // extract
  assign n901 = ~n900;
  assign n902 = n897 & n901;
  assign n903 = n897 & n900;
  assign n904 = n898 & n901;
  assign n905 = n898 & n900;
  assign n906 = n899 & n901;
  assign n907 = n112[0]; // extract
  assign n908 = n902 ? 1'b1 : n907;
  assign n909 = n112[1]; // extract
  assign n910 = n903 ? 1'b1 : n909;
  assign n911 = n112[2]; // extract
  assign n912 = n904 ? 1'b1 : n911;
  assign n913 = n112[3]; // extract
  assign n914 = n905 ? 1'b1 : n913;
  assign n915 = n112[4]; // extract
  assign n916 = n906 ? 1'b1 : n915;
  assign n917 = {n916, n914, n912, n910, n908};
  assign n919 = {96'bX, savetypes};
  assign n920 = n919[n464 * 32 +: 32]; //(Bmux)
  assign n921 = savetype_counter[2]; // extract
  assign n922 = ~n921;
  assign n923 = savetype_counter[1]; // extract
  assign n924 = ~n923;
  assign n925 = n922 & n924;
  assign n926 = n922 & n923;
  assign n927 = n921 & n924;
  assign n928 = savetype_counter[0]; // extract
  assign n929 = ~n928;
  assign n930 = n925 & n929;
  assign n931 = n925 & n928;
  assign n932 = n926 & n929;
  assign n933 = n926 & n928;
  assign n934 = n927 & n929;
  assign n935 = n114[0]; // extract
  assign n936 = n930 ? 1'b1 : n935;
  assign n937 = n114[1]; // extract
  assign n938 = n931 ? 1'b1 : n937;
  assign n939 = n114[2]; // extract
  assign n940 = n932 ? 1'b1 : n939;
  assign n941 = n114[3]; // extract
  assign n942 = n933 ? 1'b1 : n941;
  assign n943 = n114[4]; // extract
  assign n944 = n934 ? 1'b1 : n943;
  assign n945 = {n944, n942, n940, n938, n936};
  assign n946 = bus_out_Dout[bytecounter * 8 +: 8]; //(Bmux)
  assign n948 = {448'bX, bus_out_Dout};
  assign n949 = n948[n525 * 8 +: 8]; //(Bmux)
endmodule
