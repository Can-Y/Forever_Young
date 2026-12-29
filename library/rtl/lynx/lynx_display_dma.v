// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_display_dma
  (input  clk,
   input  ce,
   input  reset,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  cpu_idle,
   input  displayline,
   input  frameend,
   output dma_active,
   output dma_done,
   output [15:0] ram_address,
   input  [7:0] ram_dataread,
   output [13:0] pixel_out_addr,
   output [11:0] pixel_out_data,
   output pixel_out_we,
   output [7:0] pixel_out_x,
   output [6:0] pixel_out_y,
   output [7:0] hzcountbcdout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_tim2bkup;
  wire [7:0] reg_dispadrh;
  wire [7:0] reg_dispadrl;
  wire [7:0] reg_dispctl;
  wire [191:0] color;
  wire [271:0] reg_wired_or;
  wire [2:0] state;
  wire first;
  wire [7:0] currentline;
  wire [6:0] linedmacounter;
  wire [15:0] pixeladdr;
  wire [6:0] bytesleft;
  wire dma_new;
  wire [7:0] databuffer;
  wire [13:0] pixel_addrnext;
  wire [25:0] secondcounter;
  wire [7:0] hzcountbcd;
  wire [31:0] ss_dma;
  wire [31:0] ss_dma_back;
  wire [63:0] \iss_dma.bus_dout ;
  wire [7:0] \ireg_tim2bkup.bus_dout ;
  wire [7:0] \ireg_tim2bkup.dout ;
  wire \ireg_tim2bkup.written ;
  wire [7:0] \ireg_dispadrh.bus_dout ;
  wire [7:0] \ireg_dispadrh.dout ;
  wire \ireg_dispadrh.written ;
  wire [7:0] \ireg_dispadrl.bus_dout ;
  wire [7:0] \ireg_dispadrl.dout ;
  wire \ireg_dispadrl.written ;
  wire [7:0] \ireg_dispctl.bus_dout ;
  wire [7:0] \ireg_dispctl.dout ;
  wire \ireg_dispctl.written ;
  wire [7:0] \gcolorregs_n1_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n1_ireg_green.dout ;
  wire \gcolorregs_n1_ireg_green.written ;
  wire [3:0] n556;
  wire [7:0] \gcolorregs_n1_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n1_ireg_bluered.dout ;
  wire \gcolorregs_n1_ireg_bluered.written ;
  wire [7:0] n559;
  wire [7:0] \gcolorregs_n2_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n2_ireg_green.dout ;
  wire \gcolorregs_n2_ireg_green.written ;
  wire [3:0] n562;
  wire [7:0] \gcolorregs_n2_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n2_ireg_bluered.dout ;
  wire \gcolorregs_n2_ireg_bluered.written ;
  wire [7:0] n565;
  wire [7:0] \gcolorregs_n3_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n3_ireg_green.dout ;
  wire \gcolorregs_n3_ireg_green.written ;
  wire [3:0] n568;
  wire [7:0] \gcolorregs_n3_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n3_ireg_bluered.dout ;
  wire \gcolorregs_n3_ireg_bluered.written ;
  wire [7:0] n571;
  wire [7:0] \gcolorregs_n4_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n4_ireg_green.dout ;
  wire \gcolorregs_n4_ireg_green.written ;
  wire [3:0] n574;
  wire [7:0] \gcolorregs_n4_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n4_ireg_bluered.dout ;
  wire \gcolorregs_n4_ireg_bluered.written ;
  wire [7:0] n577;
  wire [7:0] \gcolorregs_n5_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n5_ireg_green.dout ;
  wire \gcolorregs_n5_ireg_green.written ;
  wire [3:0] n580;
  wire [7:0] \gcolorregs_n5_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n5_ireg_bluered.dout ;
  wire \gcolorregs_n5_ireg_bluered.written ;
  wire [7:0] n583;
  wire [7:0] \gcolorregs_n6_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n6_ireg_green.dout ;
  wire \gcolorregs_n6_ireg_green.written ;
  wire [3:0] n586;
  wire [7:0] \gcolorregs_n6_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n6_ireg_bluered.dout ;
  wire \gcolorregs_n6_ireg_bluered.written ;
  wire [7:0] n589;
  wire [7:0] \gcolorregs_n7_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n7_ireg_green.dout ;
  wire \gcolorregs_n7_ireg_green.written ;
  wire [3:0] n592;
  wire [7:0] \gcolorregs_n7_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n7_ireg_bluered.dout ;
  wire \gcolorregs_n7_ireg_bluered.written ;
  wire [7:0] n595;
  wire [7:0] \gcolorregs_n8_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n8_ireg_green.dout ;
  wire \gcolorregs_n8_ireg_green.written ;
  wire [3:0] n598;
  wire [7:0] \gcolorregs_n8_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n8_ireg_bluered.dout ;
  wire \gcolorregs_n8_ireg_bluered.written ;
  wire [7:0] n601;
  wire [7:0] \gcolorregs_n9_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n9_ireg_green.dout ;
  wire \gcolorregs_n9_ireg_green.written ;
  wire [3:0] n604;
  wire [7:0] \gcolorregs_n9_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n9_ireg_bluered.dout ;
  wire \gcolorregs_n9_ireg_bluered.written ;
  wire [7:0] n607;
  wire [7:0] \gcolorregs_n10_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n10_ireg_green.dout ;
  wire \gcolorregs_n10_ireg_green.written ;
  wire [3:0] n610;
  wire [7:0] \gcolorregs_n10_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n10_ireg_bluered.dout ;
  wire \gcolorregs_n10_ireg_bluered.written ;
  wire [7:0] n613;
  wire [7:0] \gcolorregs_n11_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n11_ireg_green.dout ;
  wire \gcolorregs_n11_ireg_green.written ;
  wire [3:0] n616;
  wire [7:0] \gcolorregs_n11_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n11_ireg_bluered.dout ;
  wire \gcolorregs_n11_ireg_bluered.written ;
  wire [7:0] n619;
  wire [7:0] \gcolorregs_n12_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n12_ireg_green.dout ;
  wire \gcolorregs_n12_ireg_green.written ;
  wire [3:0] n622;
  wire [7:0] \gcolorregs_n12_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n12_ireg_bluered.dout ;
  wire \gcolorregs_n12_ireg_bluered.written ;
  wire [7:0] n625;
  wire [7:0] \gcolorregs_n13_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n13_ireg_green.dout ;
  wire \gcolorregs_n13_ireg_green.written ;
  wire [3:0] n628;
  wire [7:0] \gcolorregs_n13_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n13_ireg_bluered.dout ;
  wire \gcolorregs_n13_ireg_bluered.written ;
  wire [7:0] n631;
  wire [7:0] \gcolorregs_n14_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n14_ireg_green.dout ;
  wire \gcolorregs_n14_ireg_green.written ;
  wire [3:0] n634;
  wire [7:0] \gcolorregs_n14_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n14_ireg_bluered.dout ;
  wire \gcolorregs_n14_ireg_bluered.written ;
  wire [7:0] n637;
  wire [7:0] \gcolorregs_n15_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n15_ireg_green.dout ;
  wire \gcolorregs_n15_ireg_green.written ;
  wire [3:0] n640;
  wire [7:0] \gcolorregs_n15_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n15_ireg_bluered.dout ;
  wire \gcolorregs_n15_ireg_bluered.written ;
  wire [7:0] n643;
  wire [7:0] \gcolorregs_n16_ireg_green.bus_dout ;
  wire [3:0] \gcolorregs_n16_ireg_green.dout ;
  wire \gcolorregs_n16_ireg_green.written ;
  wire [3:0] n646;
  wire [7:0] \gcolorregs_n16_ireg_bluered.bus_dout ;
  wire [7:0] \gcolorregs_n16_ireg_bluered.dout ;
  wire \gcolorregs_n16_ireg_bluered.written ;
  wire [7:0] n649;
  wire [7:0] n654;
  wire [7:0] n655;
  wire [7:0] n656;
  wire [7:0] n657;
  wire [7:0] n658;
  wire [7:0] n659;
  wire [7:0] n660;
  wire [7:0] n661;
  wire [7:0] n662;
  wire [7:0] n663;
  wire [7:0] n664;
  wire [7:0] n665;
  wire [7:0] n666;
  wire [7:0] n667;
  wire [7:0] n668;
  wire [7:0] n669;
  wire [7:0] n670;
  wire [7:0] n671;
  wire [7:0] n672;
  wire [7:0] n673;
  wire [7:0] n674;
  wire [7:0] n675;
  wire [7:0] n676;
  wire [7:0] n677;
  wire [7:0] n678;
  wire [7:0] n679;
  wire [7:0] n680;
  wire [7:0] n681;
  wire [7:0] n682;
  wire [7:0] n683;
  wire [7:0] n684;
  wire [7:0] n685;
  wire [7:0] n686;
  wire [7:0] n687;
  wire [7:0] n688;
  wire [7:0] n689;
  wire [7:0] n690;
  wire [7:0] n691;
  wire [7:0] n692;
  wire [7:0] n693;
  wire [7:0] n694;
  wire [7:0] n695;
  wire [7:0] n696;
  wire [7:0] n697;
  wire [7:0] n698;
  wire [7:0] n699;
  wire [7:0] n700;
  wire [7:0] n701;
  wire [7:0] n702;
  wire [7:0] n703;
  wire [7:0] n704;
  wire [7:0] n705;
  wire [7:0] n706;
  wire [7:0] n707;
  wire [7:0] n708;
  wire [7:0] n709;
  wire [7:0] n710;
  wire [7:0] n711;
  wire [7:0] n712;
  wire [7:0] n713;
  wire [7:0] n714;
  wire [7:0] n715;
  wire [7:0] n716;
  wire [7:0] n717;
  wire [7:0] n718;
  wire [7:0] n719;
  wire [7:0] n720;
  wire n725;
  wire [3:0] n726;
  wire n728;
  wire [3:0] n729;
  wire [3:0] n731;
  wire [3:0] n732;
  wire n734;
  wire [3:0] n736;
  wire [3:0] n738;
  wire [7:0] n739;
  wire [7:0] n740;
  wire [3:0] n741;
  wire [3:0] n742;
  wire [3:0] n743;
  wire [3:0] n744;
  wire [3:0] n745;
  wire [7:0] n746;
  wire [7:0] n747;
  wire [31:0] n748;
  wire n750;
  wire [31:0] n751;
  wire [31:0] n753;
  wire [25:0] n754;
  wire [7:0] n755;
  wire [25:0] n757;
  wire [7:0] n759;
  wire n765;
  wire n766;
  wire n768;
  wire [7:0] n770;
  wire n771;
  wire n772;
  wire n773;
  wire n774;
  wire n778;
  wire n779;
  wire n780;
  wire n781;
  wire [7:0] n788;
  wire [6:0] n789;
  wire n790;
  wire [15:0] n791;
  wire n793;
  wire [7:0] n794;
  wire [6:0] n796;
  wire [7:0] n798;
  wire n799;
  wire [5:0] n800;
  wire [13:0] n801;
  wire [15:0] n803;
  wire n804;
  wire [1:0] n806;
  wire [1:0] n807;
  wire [13:0] n808;
  wire [6:0] n810;
  wire [15:0] n811;
  wire [15:0] n812;
  wire n814;
  wire [6:0] n816;
  wire [6:0] n817;
  wire [30:0] n818;
  wire [31:0] n819;
  wire [31:0] n821;
  wire [31:0] n823;
  wire [13:0] n824;
  wire [30:0] n825;
  wire [31:0] n826;
  wire [31:0] n828;
  wire [6:0] n829;
  wire [2:0] n832;
  wire [7:0] n834;
  wire [6:0] n835;
  wire [2:0] n836;
  wire n837;
  wire [6:0] n839;
  wire [13:0] n840;
  wire n842;
  wire [7:0] n844;
  wire [7:0] n845;
  wire n846;
  wire n847;
  wire n848;
  wire n849;
  wire [6:0] n850;
  wire n851;
  wire n852;
  wire n853;
  wire n855;
  wire [2:0] n858;
  wire n860;
  wire n862;
  wire n863;
  wire [15:0] n865;
  wire [15:0] n867;
  wire [15:0] n868;
  wire n870;
  wire [31:0] n871;
  wire [31:0] n873;
  wire [13:0] n874;
  wire [31:0] n875;
  wire [31:0] n877;
  wire [7:0] n878;
  wire n879;
  wire [3:0] n880;
  wire [3:0] n883;
  wire [3:0] n886;
  wire [3:0] n889;
  wire [11:0] n892;
  wire [3:0] n893;
  wire [3:0] n894;
  wire [7:0] n895;
  wire [3:0] n896;
  wire [11:0] n897;
  wire n899;
  wire [31:0] n900;
  wire n902;
  wire [31:0] n903;
  wire [31:0] n905;
  wire [13:0] n906;
  wire [13:0] n907;
  wire [31:0] n908;
  wire n910;
  wire [31:0] n911;
  wire [31:0] n913;
  wire [7:0] n914;
  wire [7:0] n915;
  wire n916;
  wire [3:0] n917;
  wire [3:0] n920;
  wire [3:0] n923;
  wire [3:0] n926;
  wire [11:0] n929;
  wire [3:0] n930;
  wire [3:0] n931;
  wire [7:0] n932;
  wire [3:0] n933;
  wire [11:0] n934;
  wire [31:0] n935;
  wire n937;
  wire [31:0] n938;
  wire [31:0] n940;
  wire [6:0] n941;
  wire n944;
  wire [2:0] n947;
  wire [6:0] n948;
  wire n950;
  wire [5:0] n951;
  reg n954;
  reg [13:0] n956;
  reg [11:0] n958;
  reg n963;
  reg [7:0] n965;
  reg [6:0] n967;
  reg [2:0] n972;
  reg [7:0] n974;
  reg [6:0] n976;
  reg [15:0] n978;
  reg [6:0] n980;
  reg [7:0] n982;
  reg [13:0] n984;
  wire n988;
  wire [13:0] n989;
  wire [11:0] n990;
  wire n992;
  wire [7:0] n993;
  wire [6:0] n994;
  wire [2:0] n995;
  wire n996;
  wire [7:0] n997;
  wire [6:0] n998;
  wire [15:0] n999;
  wire [6:0] n1000;
  wire [7:0] n1001;
  wire [13:0] n1002;
  wire n1005;
  wire [13:0] n1007;
  wire [11:0] n1008;
  wire n1010;
  wire [7:0] n1012;
  wire [6:0] n1013;
  wire [2:0] n1015;
  wire n1016;
  wire [7:0] n1017;
  wire [6:0] n1018;
  wire [15:0] n1019;
  wire [6:0] n1020;
  wire [7:0] n1021;
  wire [13:0] n1022;
  wire [191:0] n1040;
  wire [271:0] n1041;
  wire [31:0] n1042;
  reg n1043;
  reg [13:0] n1044;
  reg [11:0] n1045;
  reg n1046;
  reg [7:0] n1047;
  reg [6:0] n1048;
  reg [7:0] n1049;
  reg [2:0] n1050;
  reg n1051;
  reg [7:0] n1052;
  reg [6:0] n1053;
  reg [15:0] n1054;
  reg [6:0] n1055;
  reg [7:0] n1056;
  reg [13:0] n1057;
  reg [25:0] n1058;
  reg [7:0] n1059;
  wire [11:0] n1060;
  wire [11:0] n1061;
  wire [11:0] n1062;
  wire [11:0] n1063;
  assign regbus_dout = n720; //(module output)
  assign dma_active = n781; //(module output)
  assign dma_done = n1043; //(module output)
  assign ram_address = pixeladdr; //(module output)
  assign pixel_out_addr = n1044; //(module output)
  assign pixel_out_data = n1045; //(module output)
  assign pixel_out_we = n1046; //(module output)
  assign pixel_out_x = n1047; //(module output)
  assign pixel_out_y = n1048; //(module output)
  assign hzcountbcdout = n1049; //(module output)
  assign ssbus_dout = \iss_dma.bus_dout ; //(module output)
  // display_dma:52
  assign reg_tim2bkup = \ireg_tim2bkup.dout ;
  // display_dma:53
  assign reg_dispadrh = \ireg_dispadrh.dout ;
  // display_dma:54
  assign reg_dispadrl = \ireg_dispadrl.dout ;
  // display_dma:55
  assign reg_dispctl = \ireg_dispctl.dout ;
  // display_dma:58
  assign color = n1040;
  // display_dma:61
  assign reg_wired_or = n1041;
  // display_dma:73
  assign state = n1050;
  // display_dma:75
  assign first = n1051;
  // display_dma:76
  assign currentline = n1052;
  // display_dma:77
  assign linedmacounter = n1053;
  // display_dma:78
  assign pixeladdr = n1054;
  // display_dma:79
  assign bytesleft = n1055;
  // display_dma:81
  assign dma_new = n774;
  // display_dma:83
  assign databuffer = n1056;
  // display_dma:84
  assign pixel_addrnext = n1057;
  // display_dma:87
  assign secondcounter = n1058;
  // display_dma:88
  assign hzcountbcd = n1059;
  // display_dma:92
  assign ss_dma_back = n1042;
  // display_dma:96
  lynx_ereg_ss_0_38089662ca iss_dma (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_dma_back),
    .bus_dout(\iss_dma.bus_dout ),
    .dout(ss_dma));
  // display_dma:99
  lynx_ereg_0_a2d5c604cb ireg_tim2bkup (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_tim2bkup),
    .bus_dout(),
    .dout(\ireg_tim2bkup.dout ),
    .written());
  // display_dma:100
  lynx_ereg_0_3c4b4d7e9d ireg_dispadrh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_dispadrh),
    .bus_dout(\ireg_dispadrh.bus_dout ),
    .dout(\ireg_dispadrh.dout ),
    .written());
  // display_dma:101
  lynx_ereg_0_cd9dfd831a ireg_dispadrl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_dispadrl),
    .bus_dout(\ireg_dispadrl.bus_dout ),
    .dout(\ireg_dispadrl.dout ),
    .written());
  // display_dma:102
  lynx_ereg_0_8177b7ba8b ireg_dispctl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_dispctl),
    .bus_dout(),
    .dout(\ireg_dispctl.dout ),
    .written());
  // display_dma:106
  lynx_ereg_0_b1661500aa gcolorregs_n1_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n556),
    .bus_dout(\gcolorregs_n1_ireg_green.bus_dout ),
    .dout(\gcolorregs_n1_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n556 = color[191:188];
  // display_dma:107
  lynx_ereg_0_d5dac5be02 gcolorregs_n1_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n559),
    .bus_dout(\gcolorregs_n1_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n1_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n559 = color[187:180];
  // display_dma:106
  lynx_ereg_1_b1661500aa gcolorregs_n2_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n562),
    .bus_dout(\gcolorregs_n2_ireg_green.bus_dout ),
    .dout(\gcolorregs_n2_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n562 = color[179:176];
  // display_dma:107
  lynx_ereg_1_d5dac5be02 gcolorregs_n2_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n565),
    .bus_dout(\gcolorregs_n2_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n2_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n565 = color[175:168];
  // display_dma:106
  lynx_ereg_2_b1661500aa gcolorregs_n3_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n568),
    .bus_dout(\gcolorregs_n3_ireg_green.bus_dout ),
    .dout(\gcolorregs_n3_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n568 = color[167:164];
  // display_dma:107
  lynx_ereg_2_d5dac5be02 gcolorregs_n3_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n571),
    .bus_dout(\gcolorregs_n3_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n3_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n571 = color[163:156];
  // display_dma:106
  lynx_ereg_3_b1661500aa gcolorregs_n4_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n574),
    .bus_dout(\gcolorregs_n4_ireg_green.bus_dout ),
    .dout(\gcolorregs_n4_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n574 = color[155:152];
  // display_dma:107
  lynx_ereg_3_d5dac5be02 gcolorregs_n4_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n577),
    .bus_dout(\gcolorregs_n4_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n4_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n577 = color[151:144];
  // display_dma:106
  lynx_ereg_4_b1661500aa gcolorregs_n5_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n580),
    .bus_dout(\gcolorregs_n5_ireg_green.bus_dout ),
    .dout(\gcolorregs_n5_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n580 = color[143:140];
  // display_dma:107
  lynx_ereg_4_d5dac5be02 gcolorregs_n5_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n583),
    .bus_dout(\gcolorregs_n5_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n5_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n583 = color[139:132];
  // display_dma:106
  lynx_ereg_5_b1661500aa gcolorregs_n6_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n586),
    .bus_dout(\gcolorregs_n6_ireg_green.bus_dout ),
    .dout(\gcolorregs_n6_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n586 = color[131:128];
  // display_dma:107
  lynx_ereg_5_d5dac5be02 gcolorregs_n6_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n589),
    .bus_dout(\gcolorregs_n6_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n6_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n589 = color[127:120];
  // display_dma:106
  lynx_ereg_6_b1661500aa gcolorregs_n7_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n592),
    .bus_dout(\gcolorregs_n7_ireg_green.bus_dout ),
    .dout(\gcolorregs_n7_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n592 = color[119:116];
  // display_dma:107
  lynx_ereg_6_d5dac5be02 gcolorregs_n7_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n595),
    .bus_dout(\gcolorregs_n7_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n7_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n595 = color[115:108];
  // display_dma:106
  lynx_ereg_7_b1661500aa gcolorregs_n8_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n598),
    .bus_dout(\gcolorregs_n8_ireg_green.bus_dout ),
    .dout(\gcolorregs_n8_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n598 = color[107:104];
  // display_dma:107
  lynx_ereg_7_d5dac5be02 gcolorregs_n8_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n601),
    .bus_dout(\gcolorregs_n8_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n8_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n601 = color[103:96];
  // display_dma:106
  lynx_ereg_8_b1661500aa gcolorregs_n9_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n604),
    .bus_dout(\gcolorregs_n9_ireg_green.bus_dout ),
    .dout(\gcolorregs_n9_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n604 = color[95:92];
  // display_dma:107
  lynx_ereg_8_d5dac5be02 gcolorregs_n9_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n607),
    .bus_dout(\gcolorregs_n9_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n9_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n607 = color[91:84];
  // display_dma:106
  lynx_ereg_9_b1661500aa gcolorregs_n10_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n610),
    .bus_dout(\gcolorregs_n10_ireg_green.bus_dout ),
    .dout(\gcolorregs_n10_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n610 = color[83:80];
  // display_dma:107
  lynx_ereg_9_d5dac5be02 gcolorregs_n10_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n613),
    .bus_dout(\gcolorregs_n10_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n10_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n613 = color[79:72];
  // display_dma:106
  lynx_ereg_10_b1661500aa gcolorregs_n11_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n616),
    .bus_dout(\gcolorregs_n11_ireg_green.bus_dout ),
    .dout(\gcolorregs_n11_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n616 = color[71:68];
  // display_dma:107
  lynx_ereg_10_d5dac5be02 gcolorregs_n11_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n619),
    .bus_dout(\gcolorregs_n11_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n11_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n619 = color[67:60];
  // display_dma:106
  lynx_ereg_11_b1661500aa gcolorregs_n12_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n622),
    .bus_dout(\gcolorregs_n12_ireg_green.bus_dout ),
    .dout(\gcolorregs_n12_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n622 = color[59:56];
  // display_dma:107
  lynx_ereg_11_d5dac5be02 gcolorregs_n12_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n625),
    .bus_dout(\gcolorregs_n12_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n12_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n625 = color[55:48];
  // display_dma:106
  lynx_ereg_12_b1661500aa gcolorregs_n13_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n628),
    .bus_dout(\gcolorregs_n13_ireg_green.bus_dout ),
    .dout(\gcolorregs_n13_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n628 = color[47:44];
  // display_dma:107
  lynx_ereg_12_d5dac5be02 gcolorregs_n13_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n631),
    .bus_dout(\gcolorregs_n13_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n13_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n631 = color[43:36];
  // display_dma:106
  lynx_ereg_13_b1661500aa gcolorregs_n14_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n634),
    .bus_dout(\gcolorregs_n14_ireg_green.bus_dout ),
    .dout(\gcolorregs_n14_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n634 = color[35:32];
  // display_dma:107
  lynx_ereg_13_d5dac5be02 gcolorregs_n14_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n637),
    .bus_dout(\gcolorregs_n14_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n14_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n637 = color[31:24];
  // display_dma:106
  lynx_ereg_14_b1661500aa gcolorregs_n15_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n640),
    .bus_dout(\gcolorregs_n15_ireg_green.bus_dout ),
    .dout(\gcolorregs_n15_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n640 = color[23:20];
  // display_dma:107
  lynx_ereg_14_d5dac5be02 gcolorregs_n15_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n643),
    .bus_dout(\gcolorregs_n15_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n15_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n643 = color[19:12];
  // display_dma:106
  lynx_ereg_15_b1661500aa gcolorregs_n16_ireg_green (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n646),
    .bus_dout(\gcolorregs_n16_ireg_green.bus_dout ),
    .dout(\gcolorregs_n16_ireg_green.dout ),
    .written());
  // display_dma:106
  assign n646 = color[11:8];
  // display_dma:107
  lynx_ereg_15_d5dac5be02 gcolorregs_n16_ireg_bluered (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n649),
    .bus_dout(\gcolorregs_n16_ireg_bluered.bus_dout ),
    .dout(\gcolorregs_n16_ireg_bluered.dout ),
    .written());
  // display_dma:107
  assign n649 = color[7:0];
  // display_dma:113
  assign n654 = reg_wired_or[271:264];
  // display_dma:115
  assign n655 = reg_wired_or[263:256];
  // display_dma:115
  assign n656 = n654 | n655;
  // display_dma:115
  assign n657 = reg_wired_or[255:248];
  // display_dma:115
  assign n658 = n656 | n657;
  // display_dma:115
  assign n659 = reg_wired_or[247:240];
  // display_dma:115
  assign n660 = n658 | n659;
  // display_dma:115
  assign n661 = reg_wired_or[239:232];
  // display_dma:115
  assign n662 = n660 | n661;
  // display_dma:115
  assign n663 = reg_wired_or[231:224];
  // display_dma:115
  assign n664 = n662 | n663;
  // display_dma:115
  assign n665 = reg_wired_or[223:216];
  // display_dma:115
  assign n666 = n664 | n665;
  // display_dma:115
  assign n667 = reg_wired_or[215:208];
  // display_dma:115
  assign n668 = n666 | n667;
  // display_dma:115
  assign n669 = reg_wired_or[207:200];
  // display_dma:115
  assign n670 = n668 | n669;
  // display_dma:115
  assign n671 = reg_wired_or[199:192];
  // display_dma:115
  assign n672 = n670 | n671;
  // display_dma:115
  assign n673 = reg_wired_or[191:184];
  // display_dma:115
  assign n674 = n672 | n673;
  // display_dma:115
  assign n675 = reg_wired_or[183:176];
  // display_dma:115
  assign n676 = n674 | n675;
  // display_dma:115
  assign n677 = reg_wired_or[175:168];
  // display_dma:115
  assign n678 = n676 | n677;
  // display_dma:115
  assign n679 = reg_wired_or[167:160];
  // display_dma:115
  assign n680 = n678 | n679;
  // display_dma:115
  assign n681 = reg_wired_or[159:152];
  // display_dma:115
  assign n682 = n680 | n681;
  // display_dma:115
  assign n683 = reg_wired_or[151:144];
  // display_dma:115
  assign n684 = n682 | n683;
  // display_dma:115
  assign n685 = reg_wired_or[143:136];
  // display_dma:115
  assign n686 = n684 | n685;
  // display_dma:115
  assign n687 = reg_wired_or[135:128];
  // display_dma:115
  assign n688 = n686 | n687;
  // display_dma:115
  assign n689 = reg_wired_or[127:120];
  // display_dma:115
  assign n690 = n688 | n689;
  // display_dma:115
  assign n691 = reg_wired_or[119:112];
  // display_dma:115
  assign n692 = n690 | n691;
  // display_dma:115
  assign n693 = reg_wired_or[111:104];
  // display_dma:115
  assign n694 = n692 | n693;
  // display_dma:115
  assign n695 = reg_wired_or[103:96];
  // display_dma:115
  assign n696 = n694 | n695;
  // display_dma:115
  assign n697 = reg_wired_or[95:88];
  // display_dma:115
  assign n698 = n696 | n697;
  // display_dma:115
  assign n699 = reg_wired_or[87:80];
  // display_dma:115
  assign n700 = n698 | n699;
  // display_dma:115
  assign n701 = reg_wired_or[79:72];
  // display_dma:115
  assign n702 = n700 | n701;
  // display_dma:115
  assign n703 = reg_wired_or[71:64];
  // display_dma:115
  assign n704 = n702 | n703;
  // display_dma:115
  assign n705 = reg_wired_or[63:56];
  // display_dma:115
  assign n706 = n704 | n705;
  // display_dma:115
  assign n707 = reg_wired_or[55:48];
  // display_dma:115
  assign n708 = n706 | n707;
  // display_dma:115
  assign n709 = reg_wired_or[47:40];
  // display_dma:115
  assign n710 = n708 | n709;
  // display_dma:115
  assign n711 = reg_wired_or[39:32];
  // display_dma:115
  assign n712 = n710 | n711;
  // display_dma:115
  assign n713 = reg_wired_or[31:24];
  // display_dma:115
  assign n714 = n712 | n713;
  // display_dma:115
  assign n715 = reg_wired_or[23:16];
  // display_dma:115
  assign n716 = n714 | n715;
  // display_dma:115
  assign n717 = reg_wired_or[15:8];
  // display_dma:115
  assign n718 = n716 | n717;
  // display_dma:115
  assign n719 = reg_wired_or[7:0];
  // display_dma:115
  assign n720 = n718 | n719;
  // display_dma:124
  assign n725 = frameend & ce;
  // display_dma:125
  assign n726 = hzcountbcd[3:0];
  // display_dma:125
  assign n728 = $unsigned(n726) < $unsigned(4'b1001);
  // display_dma:126
  assign n729 = hzcountbcd[3:0];
  // display_dma:126
  assign n731 = n729 + 4'b0001;
  // display_dma:128
  assign n732 = hzcountbcd[7:4];
  // display_dma:128
  assign n734 = $unsigned(n732) < $unsigned(4'b1001);
  // display_dma:130
  assign n736 = hzcountbcd[7:4];
  // display_dma:130
  assign n738 = n736 + 4'b0001;
  // display_dma:128
  assign n739 = {n738, 4'b0000};
  // display_dma:128
  assign n740 = n734 ? n739 : hzcountbcd;
  // display_dma:128
  assign n741 = n740[3:0];
  // display_dma:125
  assign n742 = n728 ? n731 : n741;
  // display_dma:128
  assign n743 = n740[7:4];
  // display_dma:88
  assign n744 = hzcountbcd[7:4];
  // display_dma:125
  assign n745 = n728 ? n744 : n743;
  // display_dma:124
  assign n746 = {n745, n742};
  // display_dma:124
  assign n747 = n725 ? n746 : hzcountbcd;
  // display_dma:135
  assign n748 = {6'b0, secondcounter};  // uext
  // display_dma:135
  assign n750 = $signed(n748) < $signed(32'b00000011110100001000111111111111);
  // display_dma:136
  assign n751 = {6'b0, secondcounter};  // uext
  // display_dma:136
  assign n753 = n751 + 32'b00000000000000000000000000000001;
  // display_dma:136
  assign n754 = n753[25:0];  // trunc
  // display_dma:135
  assign n755 = n750 ? n1049 : hzcountbcd;
  // display_dma:135
  assign n757 = n750 ? n754 : 26'b00000000000000000000000000;
  // display_dma:135
  assign n759 = n750 ? n747 : 8'b00000000;
  // display_dma:147
  assign n765 = ~first;
  // display_dma:147
  assign n766 = n765 & displayline;
  // display_dma:147
  assign n768 = $unsigned(linedmacounter) > $unsigned(7'b0000000);
  // display_dma:147
  assign n770 = reg_tim2bkup - 8'b00000011;
  // display_dma:147
  assign n771 = currentline == n770;
  // display_dma:147
  assign n772 = n768 | n771;
  // display_dma:147
  assign n773 = n772 & n766;
  // display_dma:147
  assign n774 = n773 ? 1'b1 : 1'b0;
  // display_dma:148
  assign n778 = state == 3'b000;
  // display_dma:148
  assign n779 = ~dma_new;
  // display_dma:148
  assign n780 = n779 & n778;
  // display_dma:148
  assign n781 = n780 ? 1'b0 : 1'b1;
  // display_dma:168
  assign n788 = ss_dma[7:0];
  // display_dma:169
  assign n789 = ss_dma[14:8];
  // display_dma:170
  assign n790 = ss_dma[15];
  // display_dma:171
  assign n791 = ss_dma[31:16];
  // display_dma:173
  assign n793 = n996 ? 1'b0 : first;
  // display_dma:175
  assign n794 = frameend ? reg_tim2bkup : currentline;
  // display_dma:175
  assign n796 = frameend ? 7'b0000000 : linedmacounter;
  // display_dma:185
  assign n798 = reg_tim2bkup - 8'b00000011;
  // display_dma:185
  assign n799 = currentline == n798;
  // display_dma:187
  assign n800 = reg_dispadrl[7:2];
  // display_dma:187
  assign n801 = {reg_dispadrh, n800};
  // display_dma:187
  assign n803 = {n801, 2'b00};
  // display_dma:188
  assign n804 = reg_dispctl[1];
  // display_dma:78
  assign n806 = n803[1:0];
  // display_dma:188
  assign n807 = n804 ? 2'b11 : n806;
  // display_dma:78
  assign n808 = n803[15:2];
  // display_dma:185
  assign n810 = n799 ? 7'b1100101 : n796;
  // display_dma:185
  assign n811 = {n808, n807};
  // display_dma:184
  assign n812 = n851 ? n811 : pixeladdr;
  // display_dma:195
  assign n814 = $unsigned(linedmacounter) > $unsigned(7'b0000000);
  // display_dma:196
  assign n816 = linedmacounter - 7'b0000001;
  // display_dma:193
  assign n817 = n837 ? n816 : n810;
  // display_dma:198
  assign n818 = {23'b0, currentline};  // uext
  // display_dma:198
  assign n819 = {1'b0, n818};  // uext
  // display_dma:198
  assign n821 = 32'b00000000000000000000000001100101 - n819;
  // display_dma:198
  assign n823 = $signed(n821) * $signed(32'b00000000000000000000000010100000); // smul
  // display_dma:198
  assign n824 = n823[13:0];  // trunc
  // display_dma:200
  assign n825 = {23'b0, currentline};  // uext
  // display_dma:200
  assign n826 = {1'b0, n825};  // uext
  // display_dma:200
  assign n828 = 32'b00000000000000000000000001100101 - n826;
  // display_dma:200
  assign n829 = n828[6:0];  // trunc
  // display_dma:201
  assign n832 = cpu_idle ? 3'b010 : 3'b001;
  // display_dma:184
  assign n834 = n846 ? 8'b00000000 : n1047;
  // display_dma:184
  assign n835 = n847 ? n829 : n1048;
  // display_dma:184
  assign n836 = n848 ? n832 : state;
  // display_dma:193
  assign n837 = n814 & dma_new;
  // display_dma:184
  assign n839 = n852 ? 7'b1001111 : bytesleft;
  // display_dma:184
  assign n840 = n853 ? n824 : pixel_addrnext;
  // display_dma:208
  assign n842 = $unsigned(currentline) > $unsigned(8'b00000000);
  // display_dma:209
  assign n844 = currentline - 8'b00000001;
  // display_dma:184
  assign n845 = n849 ? n844 : n794;
  // display_dma:184
  assign n846 = dma_new & displayline;
  // display_dma:184
  assign n847 = dma_new & displayline;
  // display_dma:184
  assign n848 = dma_new & displayline;
  // display_dma:184
  assign n849 = n842 & displayline;
  // display_dma:184
  assign n850 = displayline ? n817 : n796;
  // display_dma:184
  assign n851 = n799 & displayline;
  // display_dma:184
  assign n852 = dma_new & displayline;
  // display_dma:184
  assign n853 = dma_new & displayline;
  // display_dma:183
  assign n855 = state == 3'b000;
  // display_dma:214
  assign n858 = cpu_idle ? 3'b010 : 3'b001;
  // display_dma:213
  assign n860 = state == 3'b001;
  // display_dma:220
  assign n862 = state == 3'b010;
  // display_dma:225
  assign n863 = reg_dispctl[1];
  // display_dma:226
  assign n865 = pixeladdr - 16'b0000000000000001;
  // display_dma:228
  assign n867 = pixeladdr + 16'b0000000000000001;
  // display_dma:225
  assign n868 = n863 ? n865 : n867;
  // display_dma:223
  assign n870 = state == 3'b011;
  // display_dma:234
  assign n871 = {18'b0, pixel_addrnext};  // uext
  // display_dma:234
  assign n873 = n871 + 32'b00000000000000000000000000000001;
  // display_dma:234
  assign n874 = n873[13:0];  // trunc
  // display_dma:235
  assign n875 = {24'b0, n1047};  // uext
  // display_dma:235
  assign n877 = n875 + 32'b00000000000000000000000000000001;
  // display_dma:235
  assign n878 = n877[7:0];  // trunc
  // display_dma:239
  assign n879 = reg_dispctl[1];
  // display_dma:240
  assign n880 = databuffer[3:0];
  // display_dma:240
  assign n883 = 4'b1111 - n880;
  // display_dma:242
  assign n886 = databuffer[7:4];
  // display_dma:242
  assign n889 = 4'b1111 - n886;
  // display_dma:239
  assign n892 = n879 ? n1060 : n1061;
  // display_dma:244
  assign n893 = n892[3:0];
  // display_dma:244
  assign n894 = n892[11:8];
  // display_dma:244
  assign n895 = {n893, n894};
  // display_dma:244
  assign n896 = n892[7:4];
  // display_dma:244
  assign n897 = {n895, n896};
  // display_dma:232
  assign n899 = state == 3'b100;
  // display_dma:247
  assign n900 = {18'b0, pixel_addrnext};  // uext
  // display_dma:247
  assign n902 = $signed(n900) < $signed(32'b00000000000000000011111110111111);
  // display_dma:248
  assign n903 = {18'b0, pixel_addrnext};  // uext
  // display_dma:248
  assign n905 = n903 + 32'b00000000000000000000000000000001;
  // display_dma:248
  assign n906 = n905[13:0];  // trunc
  // display_dma:247
  assign n907 = n902 ? n906 : pixel_addrnext;
  // display_dma:251
  assign n908 = {24'b0, n1047};  // uext
  // display_dma:251
  assign n910 = $signed(n908) < $signed(32'b00000000000000000000000010011111);
  // display_dma:252
  assign n911 = {24'b0, n1047};  // uext
  // display_dma:252
  assign n913 = n911 + 32'b00000000000000000000000000000001;
  // display_dma:252
  assign n914 = n913[7:0];  // trunc
  // display_dma:251
  assign n915 = n910 ? n914 : n1047;
  // display_dma:257
  assign n916 = reg_dispctl[1];
  // display_dma:258
  assign n917 = databuffer[7:4];
  // display_dma:258
  assign n920 = 4'b1111 - n917;
  // display_dma:260
  assign n923 = databuffer[3:0];
  // display_dma:260
  assign n926 = 4'b1111 - n923;
  // display_dma:257
  assign n929 = n916 ? n1062 : n1063;
  // display_dma:262
  assign n930 = n929[3:0];
  // display_dma:262
  assign n931 = n929[11:8];
  // display_dma:262
  assign n932 = {n930, n931};
  // display_dma:262
  assign n933 = n929[7:4];
  // display_dma:262
  assign n934 = {n932, n933};
  // display_dma:263
  assign n935 = {25'b0, bytesleft};  // uext
  // display_dma:263
  assign n937 = $signed(n935) > $signed(32'b00000000000000000000000000000000);
  // display_dma:265
  assign n938 = {25'b0, bytesleft};  // uext
  // display_dma:265
  assign n940 = n938 - 32'b00000000000000000000000000000001;
  // display_dma:265
  assign n941 = n940[6:0];  // trunc
  // display_dma:263
  assign n944 = n937 ? 1'b0 : 1'b1;
  // display_dma:263
  assign n947 = n937 ? 3'b010 : 3'b000;
  // display_dma:263
  assign n948 = n937 ? n941 : bytesleft;
  // display_dma:246
  assign n950 = state == 3'b101;
  // display_dma:181
  assign n951 = {n950, n899, n870, n862, n860, n855};
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n954 = n944;
      6'b010000: n954 = 1'b0;
      6'b001000: n954 = 1'b0;
      6'b000100: n954 = 1'b0;
      6'b000010: n954 = 1'b0;
      6'b000001: n954 = 1'b0;
      default: n954 = 1'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n956 = pixel_addrnext;
      6'b010000: n956 = pixel_addrnext;
      6'b001000: n956 = n1044;
      6'b000100: n956 = n1044;
      6'b000010: n956 = n1044;
      6'b000001: n956 = n1044;
      default: n956 = 14'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n958 = n934;
      6'b010000: n958 = n897;
      6'b001000: n958 = n1045;
      6'b000100: n958 = n1045;
      6'b000010: n958 = n1045;
      6'b000001: n958 = n1045;
      default: n958 = 12'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n963 = 1'b1;
      6'b010000: n963 = 1'b1;
      6'b001000: n963 = 1'b0;
      6'b000100: n963 = 1'b0;
      6'b000010: n963 = 1'b0;
      6'b000001: n963 = 1'b0;
      default: n963 = 1'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n965 = n915;
      6'b010000: n965 = n878;
      6'b001000: n965 = n1047;
      6'b000100: n965 = n1047;
      6'b000010: n965 = n1047;
      6'b000001: n965 = n834;
      default: n965 = 8'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n967 = n1048;
      6'b010000: n967 = n1048;
      6'b001000: n967 = n1048;
      6'b000100: n967 = n1048;
      6'b000010: n967 = n1048;
      6'b000001: n967 = n835;
      default: n967 = 7'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n972 = n947;
      6'b010000: n972 = 3'b101;
      6'b001000: n972 = 3'b100;
      6'b000100: n972 = 3'b011;
      6'b000010: n972 = n858;
      6'b000001: n972 = n836;
      default: n972 = 3'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n974 = n794;
      6'b010000: n974 = n794;
      6'b001000: n974 = n794;
      6'b000100: n974 = n794;
      6'b000010: n974 = n794;
      6'b000001: n974 = n845;
      default: n974 = 8'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n976 = n796;
      6'b010000: n976 = n796;
      6'b001000: n976 = n796;
      6'b000100: n976 = n796;
      6'b000010: n976 = n796;
      6'b000001: n976 = n850;
      default: n976 = 7'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n978 = pixeladdr;
      6'b010000: n978 = pixeladdr;
      6'b001000: n978 = n868;
      6'b000100: n978 = pixeladdr;
      6'b000010: n978 = pixeladdr;
      6'b000001: n978 = n812;
      default: n978 = 16'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n980 = n948;
      6'b010000: n980 = bytesleft;
      6'b001000: n980 = bytesleft;
      6'b000100: n980 = bytesleft;
      6'b000010: n980 = bytesleft;
      6'b000001: n980 = n839;
      default: n980 = 7'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n982 = databuffer;
      6'b010000: n982 = databuffer;
      6'b001000: n982 = ram_dataread;
      6'b000100: n982 = databuffer;
      6'b000010: n982 = databuffer;
      6'b000001: n982 = databuffer;
      default: n982 = 8'bX;
    endcase
  // display_dma:181
  always @*
    case (n951)
      6'b100000: n984 = n907;
      6'b010000: n984 = n874;
      6'b001000: n984 = pixel_addrnext;
      6'b000100: n984 = pixel_addrnext;
      6'b000010: n984 = pixel_addrnext;
      6'b000001: n984 = n840;
      default: n984 = 14'bX;
    endcase
  // display_dma:173
  assign n988 = ce ? n954 : 1'b0;
  // display_dma:173
  assign n989 = ce ? n956 : n1044;
  // display_dma:173
  assign n990 = ce ? n958 : n1045;
  // display_dma:173
  assign n992 = ce ? n963 : 1'b0;
  // display_dma:173
  assign n993 = ce ? n965 : n1047;
  // display_dma:173
  assign n994 = ce ? n967 : n1048;
  // display_dma:173
  assign n995 = ce ? n972 : state;
  // display_dma:173
  assign n996 = frameend & ce;
  // display_dma:173
  assign n997 = ce ? n974 : currentline;
  // display_dma:173
  assign n998 = ce ? n976 : linedmacounter;
  // display_dma:173
  assign n999 = ce ? n978 : pixeladdr;
  // display_dma:173
  assign n1000 = ce ? n980 : bytesleft;
  // display_dma:173
  assign n1001 = ce ? n982 : databuffer;
  // display_dma:173
  assign n1002 = ce ? n984 : pixel_addrnext;
  // display_dma:165
  assign n1005 = reset ? 1'b0 : n988;
  // display_dma:165
  assign n1007 = reset ? n1044 : n989;
  // display_dma:165
  assign n1008 = reset ? n1045 : n990;
  // display_dma:165
  assign n1010 = reset ? 1'b0 : n992;
  // display_dma:165
  assign n1012 = reset ? n1047 : n993;
  // display_dma:165
  assign n1013 = reset ? n1048 : n994;
  // display_dma:165
  assign n1015 = reset ? 3'b000 : n995;
  // display_dma:165
  assign n1016 = reset ? n790 : n793;
  // display_dma:165
  assign n1017 = reset ? n788 : n997;
  // display_dma:165
  assign n1018 = reset ? n789 : n998;
  // display_dma:165
  assign n1019 = reset ? n791 : n999;
  // display_dma:165
  assign n1020 = reset ? bytesleft : n1000;
  // display_dma:165
  assign n1021 = reset ? databuffer : n1001;
  // display_dma:165
  assign n1022 = reset ? pixel_addrnext : n1002;
  // display_dma:58
  assign n1040 = {\gcolorregs_n1_ireg_green.dout , \gcolorregs_n1_ireg_bluered.dout , \gcolorregs_n2_ireg_green.dout , \gcolorregs_n2_ireg_bluered.dout , \gcolorregs_n3_ireg_green.dout , \gcolorregs_n3_ireg_bluered.dout , \gcolorregs_n4_ireg_green.dout , \gcolorregs_n4_ireg_bluered.dout , \gcolorregs_n5_ireg_green.dout , \gcolorregs_n5_ireg_bluered.dout , \gcolorregs_n6_ireg_green.dout , \gcolorregs_n6_ireg_bluered.dout , \gcolorregs_n7_ireg_green.dout , \gcolorregs_n7_ireg_bluered.dout , \gcolorregs_n8_ireg_green.dout , \gcolorregs_n8_ireg_bluered.dout , \gcolorregs_n9_ireg_green.dout , \gcolorregs_n9_ireg_bluered.dout , \gcolorregs_n10_ireg_green.dout , \gcolorregs_n10_ireg_bluered.dout , \gcolorregs_n11_ireg_green.dout , \gcolorregs_n11_ireg_bluered.dout , \gcolorregs_n12_ireg_green.dout , \gcolorregs_n12_ireg_bluered.dout , \gcolorregs_n13_ireg_green.dout , \gcolorregs_n13_ireg_bluered.dout , \gcolorregs_n14_ireg_green.dout , \gcolorregs_n14_ireg_bluered.dout , \gcolorregs_n15_ireg_green.dout , \gcolorregs_n15_ireg_bluered.dout , \gcolorregs_n16_ireg_green.dout , \gcolorregs_n16_ireg_bluered.dout };
  // display_dma:61
  assign n1041 = {\ireg_dispadrh.bus_dout , \ireg_dispadrl.bus_dout , \gcolorregs_n1_ireg_green.bus_dout , \gcolorregs_n2_ireg_green.bus_dout , \gcolorregs_n3_ireg_green.bus_dout , \gcolorregs_n4_ireg_green.bus_dout , \gcolorregs_n5_ireg_green.bus_dout , \gcolorregs_n6_ireg_green.bus_dout , \gcolorregs_n7_ireg_green.bus_dout , \gcolorregs_n8_ireg_green.bus_dout , \gcolorregs_n9_ireg_green.bus_dout , \gcolorregs_n10_ireg_green.bus_dout , \gcolorregs_n11_ireg_green.bus_dout , \gcolorregs_n12_ireg_green.bus_dout , \gcolorregs_n13_ireg_green.bus_dout , \gcolorregs_n14_ireg_green.bus_dout , \gcolorregs_n15_ireg_green.bus_dout , \gcolorregs_n16_ireg_green.bus_dout , \gcolorregs_n1_ireg_bluered.bus_dout , \gcolorregs_n2_ireg_bluered.bus_dout , \gcolorregs_n3_ireg_bluered.bus_dout , \gcolorregs_n4_ireg_bluered.bus_dout , \gcolorregs_n5_ireg_bluered.bus_dout , \gcolorregs_n6_ireg_bluered.bus_dout , \gcolorregs_n7_ireg_bluered.bus_dout , \gcolorregs_n8_ireg_bluered.bus_dout , \gcolorregs_n9_ireg_bluered.bus_dout , \gcolorregs_n10_ireg_bluered.bus_dout , \gcolorregs_n11_ireg_bluered.bus_dout , \gcolorregs_n12_ireg_bluered.bus_dout , \gcolorregs_n13_ireg_bluered.bus_dout , \gcolorregs_n14_ireg_bluered.bus_dout , \gcolorregs_n15_ireg_bluered.bus_dout , \gcolorregs_n16_ireg_bluered.bus_dout };
  // display_dma:92
  assign n1042 = {pixeladdr, first, linedmacounter, currentline};
  // display_dma:160
  always @(posedge clk)
    n1043 <= n1005;
  // display_dma:160
  always @(posedge clk)
    n1044 <= n1007;
  initial
    n1044 = 14'b00000000000000;
  // display_dma:160
  always @(posedge clk)
    n1045 <= n1008;
  initial
    n1045 = 12'b000000000000;
  // display_dma:160
  always @(posedge clk)
    n1046 <= n1010;
  initial
    n1046 = 1'b0;
  // display_dma:160
  always @(posedge clk)
    n1047 <= n1012;
  initial
    n1047 = 8'b00000000;
  // display_dma:160
  always @(posedge clk)
    n1048 <= n1013;
  initial
    n1048 = 7'b0000000;
  // display_dma:123
  always @(posedge clk)
    n1049 <= n755;
  initial
    n1049 = 8'b00000000;
  // display_dma:160
  always @(posedge clk)
    n1050 <= n1015;
  initial
    n1050 = 3'b000;
  // display_dma:160
  always @(posedge clk)
    n1051 <= n1016;
  initial
    n1051 = 1'b0;
  // display_dma:160
  always @(posedge clk)
    n1052 <= n1017;
  initial
    n1052 = 8'b00000000;
  // display_dma:160
  always @(posedge clk)
    n1053 <= n1018;
  initial
    n1053 = 7'b0000000;
  // display_dma:160
  always @(posedge clk)
    n1054 <= n1019;
  initial
    n1054 = 16'b0000000000000000;
  // display_dma:160
  always @(posedge clk)
    n1055 <= n1020;
  initial
    n1055 = 7'b0000000;
  // display_dma:160
  always @(posedge clk)
    n1056 <= n1021;
  initial
    n1056 = 8'b00000000;
  // display_dma:160
  always @(posedge clk)
    n1057 <= n1022;
  initial
    n1057 = 14'b00000000000000;
  // display_dma:123
  always @(posedge clk)
    n1058 <= n757;
  initial
    n1058 = 26'b00000000000000000000000000;
  // display_dma:123
  always @(posedge clk)
    n1059 <= n759;
  initial
    n1059 = 8'b00000000;
  // display_dma:240
  assign n1060 = color[n883 * 12 +: 12]; //(Bmux)
  // display_dma:242
  assign n1061 = color[n889 * 12 +: 12]; //(Bmux)
  // display_dma:258
  assign n1062 = color[n920 * 12 +: 12]; //(Bmux)
  // display_dma:260
  assign n1063 = color[n926 * 12 +: 12]; //(Bmux)
endmodule
