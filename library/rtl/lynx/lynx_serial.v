// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_serial
  (input  clk,
   input  ce,
   input  reset,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  serdat_read,
   input  serialnewtx,
   input  comm_rx,
   output comm_tx,
   output comm_tx_drive,
   output irq_serial,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_serctl;
  wire [7:0] reg_serdat;
  wire [15:0] reg_wired_or;
  wire [7:0] reg_serctl_back;
  wire [7:0] reg_serdat_back;
  wire reg_serctl_written;
  wire reg_serdat_written;
  wire reg_serdat_write_armed;
  wire txinten;
  wire rxinten;
  wire paren;
  wire txopen;
  wire txbrk;
  wire pareven;
  wire txrdy;
  wire rxrdy;
  wire txempty;
  wire parerr;
  wire overrun;
  wire framerr;
  wire rxbrk;
  wire parbit;
  wire serialnewtx_1;
  wire [3:0] serial_divider;
  wire comm_rx_meta;
  wire comm_rx_sync;
  wire comm_rx_last;
  wire tx_hold_full;
  wire [7:0] tx_hold_data;
  wire [7:0] tx_shift_data;
  wire tx_busy;
  wire [3:0] tx_bit_count;
  wire tx_parity_bit;
  wire tx_line;
  wire [7:0] rx_data;
  wire rx_hold_pending;
  wire [7:0] rx_shift_data;
  wire rx_busy;
  wire rx_check_start;
  wire [3:0] rx_bit_count;
  wire [24:0] rx_wait;
  wire rx_parity_bit;
  wire [23:0] baud_counter;
  wire [23:0] baud_period;
  wire [4:0] break_count;
  wire [31:0] ss_serial;
  wire [31:0] ss_serial_back;
  wire [63:0] \iss_serial.bus_dout ;
  wire [7:0] \ireg_serctl.bus_dout ;
  wire [7:0] \ireg_serctl.dout ;
  wire [7:0] \ireg_serdat.bus_dout ;
  wire [7:0] \ireg_serdat.dout ;
  wire [7:0] n4866;
  wire [7:0] n4867;
  wire [7:0] n4868;
  wire n4870;
  wire n4871;
  wire n4872;
  wire n4873;
  wire n4874;
  wire n4875;
  wire n4876;
  wire n4878;
  wire n4879;
  wire n4880;
  wire n4881;
  wire n4882;
  wire n4883;
  wire n4886;
  wire n4887;
  wire n4888;
  wire n4889;
  wire n4892;
  wire n4893;
  wire n4894;
  wire n4895;
  wire n4906;
  wire n4907;
  wire [7:0] n4908;
  wire n4909;
  wire n4910;
  wire n4911;
  wire n4912;
  wire n4913;
  wire n4914;
  wire n4915;
  wire n4916;
  wire [7:0] n4917;
  wire n4918;
  wire n4920;
  wire n4922;
  wire [23:0] n4924;
  wire [23:0] n4925;
  wire n4927;
  wire [23:0] n4929;
  wire [23:0] n4930;
  wire n4932;
  wire [3:0] n4934;
  wire [3:0] n4936;
  wire n4939;
  wire [3:0] n4940;
  wire [23:0] n4942;
  wire n4943;
  wire n4945;
  wire n4946;
  wire [31:0] n4947;
  wire n4949;
  wire [31:0] n4950;
  wire [31:0] n4952;
  wire [4:0] n4953;
  wire [4:0] n4954;
  wire [31:0] n4955;
  wire n4957;
  wire n4959;
  wire n4961;
  wire [4:0] n4963;
  wire n4964;
  wire n4971;
  wire n4973;
  wire n4975;
  wire n4976;
  wire n4977;
  wire n4978;
  wire n4979;
  wire n4980;
  wire n4981;
  wire n4982;
  wire n4983;
  wire n4984;
  wire n4985;
  wire n4986;
  wire n4987;
  wire n4988;
  wire n4989;
  wire n4990;
  wire n4993;
  wire n4999;
  wire n5004;
  wire n5006;
  wire [7:0] n5007;
  wire n5009;
  wire [3:0] n5011;
  wire n5012;
  wire n5015;
  wire [31:0] n5016;
  wire n5018;
  wire [31:0] n5019;
  wire [31:0] n5021;
  wire [3:0] n5022;
  wire [31:0] n5023;
  wire [31:0] n5025;
  wire n5026;
  wire n5028;
  wire n5029;
  wire n5031;
  wire n5032;
  wire n5034;
  wire n5035;
  wire n5037;
  wire n5038;
  wire n5040;
  wire n5041;
  wire n5043;
  wire n5044;
  wire n5046;
  wire n5047;
  wire n5049;
  wire n5051;
  wire [8:0] n5052;
  reg n5054;
  wire n5061;
  wire n5063;
  wire n5065;
  wire n5066;
  wire n5067;
  wire n5068;
  wire n5069;
  wire n5070;
  wire n5071;
  wire n5072;
  wire n5073;
  wire n5074;
  wire n5075;
  wire n5076;
  wire n5077;
  wire n5078;
  wire n5079;
  wire n5080;
  wire n5083;
  wire n5089;
  wire n5094;
  wire n5096;
  wire [7:0] n5097;
  wire n5099;
  wire n5100;
  wire n5103;
  wire n5104;
  wire [7:0] n5105;
  wire n5106;
  wire [3:0] n5108;
  wire n5109;
  wire n5110;
  wire n5111;
  wire [7:0] n5112;
  wire n5113;
  wire [3:0] n5114;
  wire n5115;
  wire n5116;
  wire n5117;
  wire [7:0] n5118;
  wire n5120;
  wire [3:0] n5122;
  wire n5123;
  wire n5125;
  wire n5126;
  wire n5128;
  wire n5130;
  wire n5131;
  wire n5132;
  wire [7:0] n5133;
  wire n5134;
  wire [3:0] n5135;
  wire n5136;
  wire n5137;
  wire [4:0] n5138;
  wire n5139;
  wire n5140;
  wire n5141;
  wire [24:0] n5142;
  wire [24:0] n5144;
  wire n5146;
  wire n5148;
  wire [3:0] n5150;
  wire [24:0] n5151;
  wire n5154;
  wire [24:0] n5156;
  wire [24:0] n5157;
  wire [24:0] n5159;
  wire n5160;
  wire n5162;
  wire [3:0] n5164;
  wire [31:0] n5165;
  wire n5167;
  wire [2:0] n5168;
  wire [31:0] n5171;
  wire [31:0] n5173;
  wire [3:0] n5174;
  wire [31:0] n5175;
  wire n5177;
  wire n5178;
  wire n5180;
  wire n5181;
  wire n5187;
  wire n5188;
  wire n5189;
  wire n5190;
  wire n5191;
  wire n5192;
  wire n5193;
  wire n5194;
  wire n5195;
  wire n5196;
  wire n5197;
  wire n5198;
  wire n5199;
  wire n5200;
  wire n5201;
  wire n5202;
  wire n5203;
  wire n5204;
  wire n5208;
  wire n5214;
  wire n5220;
  wire n5222;
  wire n5223;
  wire n5225;
  wire n5226;
  wire n5228;
  wire n5229;
  wire n5230;
  wire n5231;
  wire n5232;
  wire n5234;
  wire n5235;
  wire [7:0] n5236;
  wire n5238;
  wire n5239;
  wire n5241;
  wire n5242;
  wire [7:0] n5243;
  wire n5244;
  wire n5245;
  wire n5246;
  wire n5247;
  wire n5248;
  wire n5249;
  wire [7:0] n5250;
  wire n5251;
  wire n5254;
  wire n5255;
  wire n5256;
  wire n5257;
  wire n5258;
  wire n5259;
  wire [7:0] n5260;
  wire n5261;
  wire n5263;
  wire [3:0] n5266;
  wire n5267;
  wire n5269;
  wire n5270;
  wire n5271;
  wire n5272;
  wire n5273;
  wire n5274;
  wire [7:0] n5275;
  wire n5276;
  wire [7:0] n5277;
  wire n5278;
  wire [3:0] n5279;
  wire n5280;
  wire n5282;
  wire n5283;
  wire n5284;
  wire n5285;
  wire n5286;
  wire n5287;
  wire [7:0] n5288;
  wire n5289;
  wire [7:0] n5290;
  wire n5291;
  wire n5293;
  wire [3:0] n5294;
  wire n5295;
  wire n5297;
  wire n5298;
  wire n5299;
  wire n5300;
  wire n5301;
  wire n5302;
  wire [7:0] n5303;
  wire n5304;
  wire [7:0] n5305;
  wire n5306;
  wire n5307;
  wire [3:0] n5308;
  wire [24:0] n5309;
  wire n5310;
  wire n5313;
  wire n5314;
  wire n5315;
  wire n5316;
  wire n5317;
  wire n5318;
  wire [7:0] n5319;
  wire n5320;
  wire [7:0] n5321;
  wire n5322;
  wire n5323;
  wire [3:0] n5324;
  wire [24:0] n5325;
  wire n5326;
  wire n5329;
  wire n5330;
  wire n5332;
  wire n5334;
  wire n5336;
  wire n5338;
  wire n5339;
  wire n5340;
  wire n5341;
  wire n5342;
  wire n5343;
  wire n5345;
  wire n5346;
  wire n5347;
  wire [7:0] n5348;
  wire n5350;
  wire n5351;
  wire n5352;
  wire n5353;
  wire n5354;
  wire n5355;
  wire n5357;
  wire n5359;
  wire [7:0] n5360;
  wire n5361;
  wire n5362;
  wire n5363;
  wire n5364;
  wire n5365;
  wire n5366;
  wire n5367;
  wire n5368;
  wire n5369;
  wire n5370;
  wire n5371;
  wire n5373;
  wire n5374;
  wire n5375;
  wire n5376;
  wire n5377;
  wire n5378;
  wire n5379;
  wire [3:0] n5381;
  wire n5382;
  wire [7:0] n5383;
  wire [7:0] n5385;
  wire n5387;
  wire [3:0] n5389;
  wire n5391;
  wire n5393;
  wire [7:0] n5394;
  wire n5396;
  wire [7:0] n5398;
  wire n5400;
  wire n5402;
  wire [3:0] n5404;
  wire [24:0] n5406;
  wire n5408;
  wire [23:0] n5410;
  wire [23:0] n5412;
  wire [4:0] n5414;
  wire [15:0] n5457;
  wire [7:0] n5458;
  wire [31:0] n5459;
  reg n5460;
  reg n5461;
  reg n5462;
  reg n5463;
  reg n5464;
  reg n5465;
  reg n5466;
  reg n5467;
  reg [3:0] n5468;
  reg n5469;
  reg n5470;
  reg n5471;
  reg n5472;
  reg [7:0] n5473;
  reg [7:0] n5474;
  reg n5475;
  reg [3:0] n5476;
  reg n5477;
  reg n5478;
  reg [7:0] n5479;
  reg n5480;
  reg [7:0] n5481;
  reg n5482;
  reg n5483;
  reg [3:0] n5484;
  reg [24:0] n5485;
  reg n5486;
  reg [23:0] n5487;
  reg [23:0] n5488;
  reg [4:0] n5489;
  wire n5490;
  wire n5491;
  wire n5492;
  wire n5493;
  wire n5494;
  wire n5495;
  wire n5496;
  wire n5497;
  wire n5498;
  wire n5499;
  wire n5500;
  wire n5501;
  wire n5502;
  wire n5503;
  wire n5504;
  wire n5505;
  wire n5506;
  wire n5507;
  wire n5508;
  wire n5509;
  wire n5510;
  wire n5511;
  wire n5512;
  wire n5513;
  wire n5514;
  wire n5515;
  wire n5516;
  wire n5517;
  wire n5518;
  wire n5519;
  wire n5520;
  wire n5521;
  wire n5522;
  wire n5523;
  wire [7:0] n5524;
  assign regbus_dout = n4868; //(module output)
  assign comm_tx = tx_line; //(module output)
  assign comm_tx_drive = n4889; //(module output)
  assign irq_serial = n4895; //(module output)
  assign ssbus_dout = \iss_serial.bus_dout ; //(module output)
  // serial:77
  assign reg_serctl = \ireg_serctl.dout ;
  // serial:78
  assign reg_serdat = \ireg_serdat.dout ;
  // serial:81
  assign reg_wired_or = n5457;
  // serial:83
  assign reg_serctl_back = n5458;
  // serial:84
  assign reg_serdat_back = rx_data;
  // serial:88
  assign reg_serdat_write_armed = n5460;
  // serial:91
  assign txinten = n4870;
  // serial:92
  assign rxinten = n4871;
  // serial:94
  assign paren = n4872;
  // serial:96
  assign txopen = n4873;
  // serial:97
  assign txbrk = n4874;
  // serial:98
  assign pareven = n4875;
  // serial:101
  assign txrdy = n4876;
  // serial:102
  assign rxrdy = n5461;
  // serial:103
  assign txempty = n4883;
  // serial:104
  assign parerr = n5462;
  // serial:105
  assign overrun = n5463;
  // serial:106
  assign framerr = n5464;
  // serial:107
  assign rxbrk = n5465;
  // serial:108
  assign parbit = n5466;
  // serial:110
  assign serialnewtx_1 = n5467;
  // serial:111
  assign serial_divider = n5468;
  // serial:113
  assign comm_rx_meta = n5469;
  // serial:114
  assign comm_rx_sync = n5470;
  // serial:115
  assign comm_rx_last = n5471;
  // serial:117
  assign tx_hold_full = n5472;
  // serial:118
  assign tx_hold_data = n5473;
  // serial:119
  assign tx_shift_data = n5474;
  // serial:120
  assign tx_busy = n5475;
  // serial:121
  assign tx_bit_count = n5476;
  // serial:122
  assign tx_parity_bit = n5477;
  // serial:123
  assign tx_line = n5478;
  // serial:125
  assign rx_data = n5479;
  // serial:126
  assign rx_hold_pending = n5480;
  // serial:127
  assign rx_shift_data = n5481;
  // serial:128
  assign rx_busy = n5482;
  // serial:129
  assign rx_check_start = n5483;
  // serial:130
  assign rx_bit_count = n5484;
  // serial:131
  assign rx_wait = n5485;
  // serial:132
  assign rx_parity_bit = n5486;
  // serial:134
  assign baud_counter = n5487;
  // serial:135
  assign baud_period = n5488;
  // serial:136
  assign break_count = n5489;
  // serial:140
  assign ss_serial_back = n5459;
  // serial:144
  lynx_ereg_ss_0_8c3c5c28b8 iss_serial (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_serial_back),
    .bus_dout(\iss_serial.bus_dout ),
    .dout(ss_serial));
  // serial:146
  lynx_ereg_0_5541077026 ireg_serctl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_serctl_back),
    .bus_dout(\ireg_serctl.bus_dout ),
    .dout(\ireg_serctl.dout ),
    .written(reg_serctl_written));
  // serial:147
  lynx_ereg_0_19261d15ee ireg_serdat (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_serdat_back),
    .bus_dout(\ireg_serdat.bus_dout ),
    .dout(\ireg_serdat.dout ),
    .written(reg_serdat_written));
  // serial:152
  assign n4866 = reg_wired_or[15:8];
  // serial:154
  assign n4867 = reg_wired_or[7:0];
  // serial:154
  assign n4868 = n4866 | n4867;
  // serial:159
  assign n4870 = reg_serctl[7];
  // serial:160
  assign n4871 = reg_serctl[6];
  // serial:161
  assign n4872 = reg_serctl[4];
  // serial:162
  assign n4873 = reg_serctl[2];
  // serial:163
  assign n4874 = reg_serctl[1];
  // serial:164
  assign n4875 = reg_serctl[0];
  // serial:166
  assign n4876 = ~tx_hold_full;
  // serial:167
  assign n4878 = ~tx_hold_full;
  // serial:167
  assign n4879 = ~tx_busy;
  // serial:167
  assign n4880 = n4879 & n4878;
  // serial:167
  assign n4881 = ~txbrk;
  // serial:167
  assign n4882 = n4881 & n4880;
  // serial:167
  assign n4883 = n4882 ? 1'b1 : 1'b0;
  // serial:170
  assign n4886 = ~txopen;
  // serial:170
  assign n4887 = ~tx_line;
  // serial:170
  assign n4888 = n4886 | n4887;
  // serial:170
  assign n4889 = n4888 ? 1'b1 : 1'b0;
  // serial:172
  assign n4892 = txinten & txrdy;
  // serial:172
  assign n4893 = rxinten & rxrdy;
  // serial:172
  assign n4894 = n4892 | n4893;
  // serial:172
  assign n4895 = n4894 ? 1'b1 : 1'b0;
  // serial:207
  assign n4906 = ~serialnewtx_1;
  // serial:207
  assign n4907 = serialnewtx & n4906;
  // serial:218
  assign n4908 = ss_serial[7:0];
  // serial:219
  assign n4909 = ss_serial[24];
  // serial:219
  assign n4910 = ~n4909;
  // serial:226
  assign n4911 = ss_serial[27];
  // serial:227
  assign n4912 = ss_serial[28];
  // serial:228
  assign n4913 = ss_serial[29];
  // serial:229
  assign n4914 = ss_serial[30];
  // serial:230
  assign n4915 = ss_serial[25];
  // serial:231
  assign n4916 = ss_serial[31];
  // serial:233
  assign n4917 = ss_serial[15:8];
  // serial:250
  assign n4918 = ~reg_serdat_written;
  // serial:250
  assign n4920 = n4918 ? 1'b1 : reg_serdat_write_armed;
  // serial:254
  assign n4922 = baud_counter != 24'b111111111111111111111111;
  // serial:255
  assign n4924 = baud_counter + 24'b000000000000000000000001;
  // serial:254
  assign n4925 = n4922 ? n4924 : baud_counter;
  // serial:259
  assign n4927 = $unsigned(baud_counter) > $unsigned(24'b000000000000000000000000);
  // serial:260
  assign n4929 = baud_counter << 31'b0000000000000000000000000000011;
  // serial:258
  assign n4930 = n4943 ? n4929 : baud_period;
  // serial:264
  assign n4932 = serial_divider == 4'b0111;
  // serial:268
  assign n4934 = serial_divider + 4'b0001;
  // serial:264
  assign n4936 = n4932 ? 4'b0000 : n4934;
  // serial:264
  assign n4939 = n4932 ? 1'b1 : 1'b0;
  // serial:258
  assign n4940 = n4907 ? n4936 : serial_divider;
  // serial:258
  assign n4942 = n4907 ? 24'b000000000000000000000000 : n4925;
  // serial:258
  assign n4943 = n4927 & n4907;
  // serial:258
  assign n4945 = n4907 ? n4939 : 1'b0;
  // serial:273
  assign n4946 = ~comm_rx_sync;
  // serial:274
  assign n4947 = {27'b0, break_count};  // uext
  // serial:274
  assign n4949 = $signed(n4947) < $signed(32'b00000000000000000000000000011000);
  // serial:275
  assign n4950 = {27'b0, break_count};  // uext
  // serial:275
  assign n4952 = n4950 + 32'b00000000000000000000000000000001;
  // serial:275
  assign n4953 = n4952[4:0];  // trunc
  // serial:274
  assign n4954 = n4949 ? n4953 : break_count;
  // serial:277
  assign n4955 = {27'b0, break_count};  // uext
  // serial:277
  assign n4957 = $signed(n4955) >= $signed(32'b00000000000000000000000000010111);
  // serial:277
  assign n4959 = n4957 ? 1'b1 : rxbrk;
  // serial:273
  assign n4961 = n4946 ? n4959 : 1'b0;
  // serial:273
  assign n4963 = n4946 ? n4954 : 5'b00000;
  // serial:289
  assign n4964 = ~tx_busy;
  // serial:48
  assign n4971 = tx_hold_data[0];
  // serial:48
  assign n4973 = 1'b0 ^ n4971;
  // serial:48
  assign n4975 = tx_hold_data[1];
  // serial:48
  assign n4976 = n4973 ^ n4975;
  // serial:48
  assign n4977 = tx_hold_data[2];
  // serial:48
  assign n4978 = n4976 ^ n4977;
  // serial:48
  assign n4979 = tx_hold_data[3];
  // serial:48
  assign n4980 = n4978 ^ n4979;
  // serial:48
  assign n4981 = tx_hold_data[4];
  // serial:48
  assign n4982 = n4980 ^ n4981;
  // serial:48
  assign n4983 = tx_hold_data[5];
  // serial:48
  assign n4984 = n4982 ^ n4983;
  // serial:48
  assign n4985 = tx_hold_data[6];
  // serial:48
  assign n4986 = n4984 ^ n4985;
  // serial:48
  assign n4987 = tx_hold_data[7];
  // serial:48
  assign n4988 = n4986 ^ n4987;
  // serial:55
  assign n4989 = ~n4988;
  // serial:52
  assign n4990 = pareven ? n4988 : n4989;
  // serial:51
  assign n4993 = paren ? 1'b0 : 1'b1;
  // serial:51
  assign n4999 = paren ? n4990 : 1'bX;
  // serial:59
  assign n5004 = n4993 ? pareven : n4999;
  // serial:290
  assign n5006 = tx_hold_full ? 1'b0 : tx_hold_full;
  // serial:290
  assign n5007 = tx_hold_full ? tx_hold_data : tx_shift_data;
  // serial:290
  assign n5009 = tx_hold_full ? 1'b1 : tx_busy;
  // serial:290
  assign n5011 = tx_hold_full ? 4'b0000 : tx_bit_count;
  // serial:290
  assign n5012 = tx_hold_full ? n5004 : tx_parity_bit;
  // serial:290
  assign n5015 = tx_hold_full ? 1'b0 : 1'b1;
  // serial:301
  assign n5016 = {28'b0, tx_bit_count};  // uext
  // serial:301
  assign n5018 = $signed(n5016) < $signed(32'b00000000000000000000000000001010);
  // serial:302
  assign n5019 = {28'b0, tx_bit_count};  // uext
  // serial:302
  assign n5021 = n5019 + 32'b00000000000000000000000000000001;
  // serial:302
  assign n5022 = n5021[3:0];  // trunc
  // serial:303
  assign n5023 = {28'b0, tx_bit_count};  // uext
  // serial:303
  assign n5025 = n5023 + 32'b00000000000000000000000000000001;
  // serial:304
  assign n5026 = tx_shift_data[0];
  // serial:304
  assign n5028 = n5025 == 32'b00000000000000000000000000000001;
  // serial:305
  assign n5029 = tx_shift_data[1];
  // serial:305
  assign n5031 = n5025 == 32'b00000000000000000000000000000010;
  // serial:306
  assign n5032 = tx_shift_data[2];
  // serial:306
  assign n5034 = n5025 == 32'b00000000000000000000000000000011;
  // serial:307
  assign n5035 = tx_shift_data[3];
  // serial:307
  assign n5037 = n5025 == 32'b00000000000000000000000000000100;
  // serial:308
  assign n5038 = tx_shift_data[4];
  // serial:308
  assign n5040 = n5025 == 32'b00000000000000000000000000000101;
  // serial:309
  assign n5041 = tx_shift_data[5];
  // serial:309
  assign n5043 = n5025 == 32'b00000000000000000000000000000110;
  // serial:310
  assign n5044 = tx_shift_data[6];
  // serial:310
  assign n5046 = n5025 == 32'b00000000000000000000000000000111;
  // serial:311
  assign n5047 = tx_shift_data[7];
  // serial:311
  assign n5049 = n5025 == 32'b00000000000000000000000000001000;
  // serial:312
  assign n5051 = n5025 == 32'b00000000000000000000000000001001;
  // serial:303
  assign n5052 = {n5051, n5049, n5046, n5043, n5040, n5037, n5034, n5031, n5028};
  // serial:303
  always @*
    case (n5052)
      9'b100000000: n5054 = tx_parity_bit;
      9'b010000000: n5054 = n5047;
      9'b001000000: n5054 = n5044;
      9'b000100000: n5054 = n5041;
      9'b000010000: n5054 = n5038;
      9'b000001000: n5054 = n5035;
      9'b000000100: n5054 = n5032;
      9'b000000010: n5054 = n5029;
      9'b000000001: n5054 = n5026;
      default: n5054 = 1'b1;
    endcase
  // serial:48
  assign n5061 = tx_hold_data[0];
  // serial:48
  assign n5063 = 1'b0 ^ n5061;
  // serial:48
  assign n5065 = tx_hold_data[1];
  // serial:48
  assign n5066 = n5063 ^ n5065;
  // serial:48
  assign n5067 = tx_hold_data[2];
  // serial:48
  assign n5068 = n5066 ^ n5067;
  // serial:48
  assign n5069 = tx_hold_data[3];
  // serial:48
  assign n5070 = n5068 ^ n5069;
  // serial:48
  assign n5071 = tx_hold_data[4];
  // serial:48
  assign n5072 = n5070 ^ n5071;
  // serial:48
  assign n5073 = tx_hold_data[5];
  // serial:48
  assign n5074 = n5072 ^ n5073;
  // serial:48
  assign n5075 = tx_hold_data[6];
  // serial:48
  assign n5076 = n5074 ^ n5075;
  // serial:48
  assign n5077 = tx_hold_data[7];
  // serial:48
  assign n5078 = n5076 ^ n5077;
  // serial:55
  assign n5079 = ~n5078;
  // serial:52
  assign n5080 = pareven ? n5078 : n5079;
  // serial:51
  assign n5083 = paren ? 1'b0 : 1'b1;
  // serial:51
  assign n5089 = paren ? n5080 : 1'bX;
  // serial:59
  assign n5094 = n5083 ? pareven : n5089;
  // serial:315
  assign n5096 = tx_hold_full ? 1'b0 : tx_hold_full;
  // serial:315
  assign n5097 = tx_hold_full ? tx_hold_data : tx_shift_data;
  // serial:315
  assign n5099 = tx_hold_full ? tx_busy : 1'b0;
  // serial:315
  assign n5100 = tx_hold_full ? n5094 : tx_parity_bit;
  // serial:315
  assign n5103 = tx_hold_full ? 1'b0 : 1'b1;
  // serial:301
  assign n5104 = n5018 ? tx_hold_full : n5096;
  // serial:301
  assign n5105 = n5018 ? tx_shift_data : n5097;
  // serial:301
  assign n5106 = n5018 ? tx_busy : n5099;
  // serial:301
  assign n5108 = n5018 ? n5022 : 4'b0000;
  // serial:301
  assign n5109 = n5018 ? tx_parity_bit : n5100;
  // serial:301
  assign n5110 = n5018 ? n5054 : n5103;
  // serial:289
  assign n5111 = n4964 ? n5006 : n5104;
  // serial:289
  assign n5112 = n4964 ? n5007 : n5105;
  // serial:289
  assign n5113 = n4964 ? n5009 : n5106;
  // serial:289
  assign n5114 = n4964 ? n5011 : n5108;
  // serial:289
  assign n5115 = n4964 ? n5012 : n5109;
  // serial:289
  assign n5116 = n4964 ? n5015 : n5110;
  // serial:285
  assign n5117 = txbrk ? tx_hold_full : n5111;
  // serial:285
  assign n5118 = txbrk ? tx_shift_data : n5112;
  // serial:285
  assign n5120 = txbrk ? 1'b0 : n5113;
  // serial:285
  assign n5122 = txbrk ? 4'b0000 : n5114;
  // serial:285
  assign n5123 = txbrk ? tx_parity_bit : n5115;
  // serial:285
  assign n5125 = txbrk ? 1'b0 : n5116;
  // serial:329
  assign n5126 = ~tx_busy;
  // serial:329
  assign n5128 = n5126 ? 1'b1 : tx_line;
  // serial:327
  assign n5130 = txbrk ? 1'b0 : n5128;
  // serial:272
  assign n5131 = n4945 ? n4961 : rxbrk;
  // serial:272
  assign n5132 = n4945 ? n5117 : tx_hold_full;
  // serial:272
  assign n5133 = n4945 ? n5118 : tx_shift_data;
  // serial:272
  assign n5134 = n4945 ? n5120 : tx_busy;
  // serial:272
  assign n5135 = n4945 ? n5122 : tx_bit_count;
  // serial:272
  assign n5136 = n4945 ? n5123 : tx_parity_bit;
  // serial:272
  assign n5137 = n4945 ? n5125 : n5130;
  // serial:272
  assign n5138 = n4945 ? n4963 : break_count;
  // serial:333
  assign n5139 = ~rx_busy;
  // serial:334
  assign n5140 = ~comm_rx_sync;
  // serial:334
  assign n5141 = n5140 & comm_rx_last;
  // serial:335
  assign n5142 = {1'b0, baud_period};  // uext
  // serial:339
  assign n5144 = n5142 >> 31'b0000000000000000000000000000001;
  // serial:334
  assign n5146 = n5141 ? 1'b1 : rx_busy;
  // serial:334
  assign n5148 = n5141 ? 1'b1 : rx_check_start;
  // serial:334
  assign n5150 = n5141 ? 4'b0000 : rx_bit_count;
  // serial:334
  assign n5151 = n5141 ? n5144 : rx_wait;
  // serial:342
  assign n5154 = $unsigned(rx_wait) > $unsigned(25'b0000000000000000000000000);
  // serial:343
  assign n5156 = rx_wait - 25'b0000000000000000000000001;
  // serial:345
  assign n5157 = {1'b0, baud_period};  // uext
  // serial:346
  assign n5159 = n5157 - 25'b0000000000000000000000001;
  // serial:349
  assign n5160 = ~comm_rx_sync;
  // serial:349
  assign n5162 = n5160 ? rx_busy : 1'b0;
  // serial:349
  assign n5164 = n5160 ? rx_bit_count : 4'b0000;
  // serial:356
  assign n5165 = {28'b0, rx_bit_count};  // uext
  // serial:356
  assign n5167 = $signed(n5165) < $signed(32'b00000000000000000000000000001000);
  // serial:357
  assign n5168 = rx_bit_count[2:0];  // trunc
  // serial:358
  assign n5171 = {28'b0, rx_bit_count};  // uext
  // serial:358
  assign n5173 = n5171 + 32'b00000000000000000000000000000001;
  // serial:358
  assign n5174 = n5173[3:0];  // trunc
  // serial:359
  assign n5175 = {28'b0, rx_bit_count};  // uext
  // serial:359
  assign n5177 = n5175 == 32'b00000000000000000000000000001000;
  // serial:363
  assign n5178 = ~comm_rx_sync;
  // serial:363
  assign n5180 = rx_shift_data == 8'b00000000;
  // serial:363
  assign n5181 = n5180 & n5178;
  // serial:66
  assign n5187 = rx_shift_data[0];
  // serial:66
  assign n5188 = rx_parity_bit ^ n5187;
  // serial:66
  assign n5189 = rx_shift_data[1];
  // serial:66
  assign n5190 = n5188 ^ n5189;
  // serial:66
  assign n5191 = rx_shift_data[2];
  // serial:66
  assign n5192 = n5190 ^ n5191;
  // serial:66
  assign n5193 = rx_shift_data[3];
  // serial:66
  assign n5194 = n5192 ^ n5193;
  // serial:66
  assign n5195 = rx_shift_data[4];
  // serial:66
  assign n5196 = n5194 ^ n5195;
  // serial:66
  assign n5197 = rx_shift_data[5];
  // serial:66
  assign n5198 = n5196 ^ n5197;
  // serial:66
  assign n5199 = rx_shift_data[6];
  // serial:66
  assign n5200 = n5198 ^ n5199;
  // serial:66
  assign n5201 = rx_shift_data[7];
  // serial:66
  assign n5202 = n5200 ^ n5201;
  // serial:69
  assign n5203 = ~n5202;
  // serial:69
  assign n5204 = n5203 != pareven;
  // serial:69
  assign n5208 = n5204 ? 1'b0 : 1'b1;
  // serial:69
  assign n5214 = n5204 ? 1'b1 : 1'bX;
  // serial:73
  assign n5220 = n5208 ? 1'b0 : n5214;
  // serial:367
  assign n5222 = n5220 ? 1'b1 : parerr;
  // serial:371
  assign n5223 = ~comm_rx_sync;
  // serial:371
  assign n5225 = rx_shift_data != 8'b00000000;
  // serial:371
  assign n5226 = n5225 & n5223;
  // serial:371
  assign n5228 = n5226 ? 1'b1 : framerr;
  // serial:375
  assign n5229 = ~serdat_read;
  // serial:375
  assign n5230 = n5229 & rxrdy;
  // serial:377
  assign n5231 = ~ce;
  // serial:377
  assign n5232 = n5231 & serdat_read;
  // serial:377
  assign n5234 = n5232 ? rxrdy : 1'b1;
  // serial:377
  assign n5235 = n5232 ? parbit : rx_parity_bit;
  // serial:377
  assign n5236 = n5232 ? rx_data : rx_shift_data;
  // serial:377
  assign n5238 = n5232 ? 1'b1 : rx_hold_pending;
  // serial:375
  assign n5239 = n5230 ? rxrdy : n5234;
  // serial:375
  assign n5241 = n5230 ? 1'b1 : overrun;
  // serial:375
  assign n5242 = n5230 ? parbit : n5235;
  // serial:375
  assign n5243 = n5230 ? rx_data : n5236;
  // serial:375
  assign n5244 = n5230 ? rx_hold_pending : n5238;
  // serial:363
  assign n5245 = n5181 ? rxrdy : n5239;
  // serial:363
  assign n5246 = n5181 ? parerr : n5222;
  // serial:363
  assign n5247 = n5181 ? overrun : n5241;
  // serial:363
  assign n5248 = n5181 ? framerr : n5228;
  // serial:363
  assign n5249 = n5181 ? parbit : n5242;
  // serial:363
  assign n5250 = n5181 ? rx_data : n5243;
  // serial:363
  assign n5251 = n5181 ? rx_hold_pending : n5244;
  // serial:363
  assign n5254 = n5181 ? 1'b0 : 1'b1;
  // serial:359
  assign n5255 = n5177 ? rxrdy : n5245;
  // serial:359
  assign n5256 = n5177 ? parerr : n5246;
  // serial:359
  assign n5257 = n5177 ? overrun : n5247;
  // serial:359
  assign n5258 = n5177 ? framerr : n5248;
  // serial:359
  assign n5259 = n5177 ? parbit : n5249;
  // serial:359
  assign n5260 = n5177 ? rx_data : n5250;
  // serial:359
  assign n5261 = n5177 ? rx_hold_pending : n5251;
  // serial:359
  assign n5263 = n5177 ? rx_busy : 1'b0;
  // serial:359
  assign n5266 = n5177 ? 4'b1001 : 4'b0000;
  // serial:359
  assign n5267 = n5177 ? comm_rx_sync : rx_parity_bit;
  // serial:359
  assign n5269 = n5177 ? 1'b0 : n5254;
  // serial:356
  assign n5270 = n5167 ? rxrdy : n5255;
  // serial:356
  assign n5271 = n5167 ? parerr : n5256;
  // serial:356
  assign n5272 = n5167 ? overrun : n5257;
  // serial:356
  assign n5273 = n5167 ? framerr : n5258;
  // serial:356
  assign n5274 = n5167 ? parbit : n5259;
  // serial:356
  assign n5275 = n5167 ? rx_data : n5260;
  // serial:356
  assign n5276 = n5167 ? rx_hold_pending : n5261;
  // serial:356
  assign n5277 = n5167 ? n5524 : rx_shift_data;
  // serial:356
  assign n5278 = n5167 ? rx_busy : n5263;
  // serial:356
  assign n5279 = n5167 ? n5174 : n5266;
  // serial:356
  assign n5280 = n5167 ? rx_parity_bit : n5267;
  // serial:356
  assign n5282 = n5167 ? 1'b0 : n5269;
  // serial:348
  assign n5283 = rx_check_start ? rxrdy : n5270;
  // serial:348
  assign n5284 = rx_check_start ? parerr : n5271;
  // serial:348
  assign n5285 = rx_check_start ? overrun : n5272;
  // serial:348
  assign n5286 = rx_check_start ? framerr : n5273;
  // serial:348
  assign n5287 = rx_check_start ? parbit : n5274;
  // serial:348
  assign n5288 = rx_check_start ? rx_data : n5275;
  // serial:348
  assign n5289 = rx_check_start ? rx_hold_pending : n5276;
  // serial:348
  assign n5290 = rx_check_start ? rx_shift_data : n5277;
  // serial:348
  assign n5291 = rx_check_start ? n5162 : n5278;
  // serial:348
  assign n5293 = rx_check_start ? 1'b0 : rx_check_start;
  // serial:348
  assign n5294 = rx_check_start ? n5164 : n5279;
  // serial:348
  assign n5295 = rx_check_start ? rx_parity_bit : n5280;
  // serial:348
  assign n5297 = rx_check_start ? 1'b0 : n5282;
  // serial:342
  assign n5298 = n5154 ? rxrdy : n5283;
  // serial:342
  assign n5299 = n5154 ? parerr : n5284;
  // serial:342
  assign n5300 = n5154 ? overrun : n5285;
  // serial:342
  assign n5301 = n5154 ? framerr : n5286;
  // serial:342
  assign n5302 = n5154 ? parbit : n5287;
  // serial:342
  assign n5303 = n5154 ? rx_data : n5288;
  // serial:342
  assign n5304 = n5154 ? rx_hold_pending : n5289;
  // serial:342
  assign n5305 = n5154 ? rx_shift_data : n5290;
  // serial:342
  assign n5306 = n5154 ? rx_busy : n5291;
  // serial:342
  assign n5307 = n5154 ? rx_check_start : n5293;
  // serial:342
  assign n5308 = n5154 ? rx_bit_count : n5294;
  // serial:342
  assign n5309 = n5154 ? n5156 : n5159;
  // serial:342
  assign n5310 = n5154 ? rx_parity_bit : n5295;
  // serial:342
  assign n5313 = n5154 ? 1'b0 : n5297;
  // serial:333
  assign n5314 = n5139 ? rxrdy : n5298;
  // serial:333
  assign n5315 = n5139 ? parerr : n5299;
  // serial:333
  assign n5316 = n5139 ? overrun : n5300;
  // serial:333
  assign n5317 = n5139 ? framerr : n5301;
  // serial:333
  assign n5318 = n5139 ? parbit : n5302;
  // serial:333
  assign n5319 = n5139 ? rx_data : n5303;
  // serial:333
  assign n5320 = n5139 ? rx_hold_pending : n5304;
  // serial:333
  assign n5321 = n5139 ? rx_shift_data : n5305;
  // serial:333
  assign n5322 = n5139 ? n5146 : n5306;
  // serial:333
  assign n5323 = n5139 ? n5148 : n5307;
  // serial:333
  assign n5324 = n5139 ? n5150 : n5308;
  // serial:333
  assign n5325 = n5139 ? n5151 : n5309;
  // serial:333
  assign n5326 = n5139 ? rx_parity_bit : n5310;
  // serial:333
  assign n5329 = n5139 ? 1'b0 : n5313;
  // serial:395
  assign n5330 = reg_serctl[3];
  // serial:392
  assign n5332 = n5363 ? 1'b0 : n5315;
  // serial:392
  assign n5334 = n5364 ? 1'b0 : n5316;
  // serial:392
  assign n5336 = n5365 ? 1'b0 : n5317;
  // serial:392
  assign n5338 = n5366 ? 1'b0 : n5131;
  // serial:394
  assign n5339 = n5330 & reg_serctl_written;
  // serial:394
  assign n5340 = n5330 & reg_serctl_written;
  // serial:394
  assign n5341 = n5330 & reg_serctl_written;
  // serial:394
  assign n5342 = n5330 & reg_serctl_written;
  // serial:408
  assign n5343 = ~n5329;
  // serial:408
  assign n5345 = n5343 ? 1'b0 : n5314;
  // serial:404
  assign n5346 = rx_hold_pending ? n5314 : n5345;
  // serial:392
  assign n5347 = n5367 ? rx_parity_bit : n5318;
  // serial:392
  assign n5348 = n5370 ? rx_shift_data : n5319;
  // serial:392
  assign n5350 = n5371 ? 1'b0 : n5320;
  // serial:392
  assign n5351 = n5362 ? n5346 : n5314;
  // serial:403
  assign n5352 = rx_hold_pending & serdat_read;
  // serial:403
  assign n5353 = rx_hold_pending & serdat_read;
  // serial:403
  assign n5354 = rx_hold_pending & serdat_read;
  // serial:413
  assign n5355 = reg_serdat_write_armed & reg_serdat_written;
  // serial:392
  assign n5357 = n5361 ? 1'b0 : n4920;
  // serial:392
  assign n5359 = n5368 ? 1'b1 : n5132;
  // serial:392
  assign n5360 = n5369 ? reg_serdat : tx_hold_data;
  // serial:392
  assign n5361 = n5355 & ce;
  // serial:392
  assign n5362 = serdat_read & ce;
  // serial:392
  assign n5363 = n5339 & ce;
  // serial:392
  assign n5364 = n5340 & ce;
  // serial:392
  assign n5365 = n5341 & ce;
  // serial:392
  assign n5366 = n5342 & ce;
  // serial:392
  assign n5367 = n5352 & ce;
  // serial:392
  assign n5368 = n5355 & ce;
  // serial:392
  assign n5369 = n5355 & ce;
  // serial:392
  assign n5370 = n5353 & ce;
  // serial:392
  assign n5371 = n5354 & ce;
  // serial:216
  assign n5373 = reset ? 1'b1 : n5357;
  // serial:216
  assign n5374 = reset ? n4915 : n5351;
  // serial:216
  assign n5375 = reset ? n4911 : n5332;
  // serial:216
  assign n5376 = reset ? n4912 : n5334;
  // serial:216
  assign n5377 = reset ? n4913 : n5336;
  // serial:216
  assign n5378 = reset ? n4914 : n5338;
  // serial:216
  assign n5379 = reset ? n4916 : n5347;
  // serial:216
  assign n5381 = reset ? 4'b0000 : n4940;
  // serial:216
  assign n5382 = reset ? n4910 : n5359;
  // serial:216
  assign n5383 = reset ? n4908 : n5360;
  // serial:216
  assign n5385 = reset ? 8'b11111111 : n5133;
  // serial:216
  assign n5387 = reset ? 1'b0 : n5134;
  // serial:216
  assign n5389 = reset ? 4'b0000 : n5135;
  // serial:216
  assign n5391 = reset ? 1'b1 : n5136;
  // serial:216
  assign n5393 = reset ? 1'b1 : n5137;
  // serial:216
  assign n5394 = reset ? n4917 : n5348;
  // serial:216
  assign n5396 = reset ? 1'b0 : n5350;
  // serial:216
  assign n5398 = reset ? 8'b00000000 : n5321;
  // serial:216
  assign n5400 = reset ? 1'b0 : n5322;
  // serial:216
  assign n5402 = reset ? 1'b0 : n5323;
  // serial:216
  assign n5404 = reset ? 4'b0000 : n5324;
  // serial:216
  assign n5406 = reset ? 25'b0000000000000000000000000 : n5325;
  // serial:216
  assign n5408 = reset ? 1'b0 : n5326;
  // serial:216
  assign n5410 = reset ? 24'b000000000000000000000000 : n4942;
  // serial:216
  assign n5412 = reset ? 24'b000000000000010000000000 : n4930;
  // serial:216
  assign n5414 = reset ? 5'b00000 : n5138;
  // serial:81
  assign n5457 = {\ireg_serctl.bus_dout , \ireg_serdat.bus_dout };
  // serial:83
  assign n5458 = {txrdy, rxrdy, txempty, parerr, overrun, framerr, rxbrk, parbit};
  // serial:140
  assign n5459 = {parbit, rxbrk, framerr, overrun, parerr, txempty, rxrdy, txrdy, rx_bit_count, tx_bit_count, rx_data, tx_hold_data};
  // serial:205
  always @(posedge clk)
    n5460 <= n5373;
  initial
    n5460 = 1'b1;
  // serial:205
  always @(posedge clk)
    n5461 <= n5374;
  initial
    n5461 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5462 <= n5375;
  // serial:205
  always @(posedge clk)
    n5463 <= n5376;
  // serial:205
  always @(posedge clk)
    n5464 <= n5377;
  // serial:205
  always @(posedge clk)
    n5465 <= n5378;
  // serial:205
  always @(posedge clk)
    n5466 <= n5379;
  initial
    n5466 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5467 <= serialnewtx;
  initial
    n5467 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5468 <= n5381;
  initial
    n5468 = 4'b0000;
  // serial:205
  always @(posedge clk)
    n5469 <= comm_rx;
  initial
    n5469 = 1'b1;
  // serial:205
  always @(posedge clk)
    n5470 <= comm_rx_meta;
  initial
    n5470 = 1'b1;
  // serial:205
  always @(posedge clk)
    n5471 <= comm_rx_sync;
  initial
    n5471 = 1'b1;
  // serial:205
  always @(posedge clk)
    n5472 <= n5382;
  initial
    n5472 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5473 <= n5383;
  initial
    n5473 = 8'b11111111;
  // serial:205
  always @(posedge clk)
    n5474 <= n5385;
  initial
    n5474 = 8'b11111111;
  // serial:205
  always @(posedge clk)
    n5475 <= n5387;
  initial
    n5475 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5476 <= n5389;
  initial
    n5476 = 4'b0000;
  // serial:205
  always @(posedge clk)
    n5477 <= n5391;
  initial
    n5477 = 1'b1;
  // serial:205
  always @(posedge clk)
    n5478 <= n5393;
  initial
    n5478 = 1'b1;
  // serial:205
  always @(posedge clk)
    n5479 <= n5394;
  initial
    n5479 = 8'b11111111;
  // serial:205
  always @(posedge clk)
    n5480 <= n5396;
  initial
    n5480 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5481 <= n5398;
  initial
    n5481 = 8'b00000000;
  // serial:205
  always @(posedge clk)
    n5482 <= n5400;
  initial
    n5482 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5483 <= n5402;
  initial
    n5483 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5484 <= n5404;
  initial
    n5484 = 4'b0000;
  // serial:205
  always @(posedge clk)
    n5485 <= n5406;
  initial
    n5485 = 25'b0000000000000000000000000;
  // serial:205
  always @(posedge clk)
    n5486 <= n5408;
  initial
    n5486 = 1'b0;
  // serial:205
  always @(posedge clk)
    n5487 <= n5410;
  initial
    n5487 = 24'b000000000000000000000000;
  // serial:205
  always @(posedge clk)
    n5488 <= n5412;
  initial
    n5488 = 24'b000000000000010000000000;
  // serial:205
  always @(posedge clk)
    n5489 <= n5414;
  initial
    n5489 = 5'b00000;
  // serial:357
  assign n5490 = n5168[2];
  // serial:357
  assign n5491 = ~n5490;
  // serial:357
  assign n5492 = n5168[1];
  // serial:357
  assign n5493 = ~n5492;
  // serial:357
  assign n5494 = n5491 & n5493;
  // serial:357
  assign n5495 = n5491 & n5492;
  // serial:357
  assign n5496 = n5490 & n5493;
  // serial:357
  assign n5497 = n5490 & n5492;
  // serial:357
  assign n5498 = n5168[0];
  // serial:357
  assign n5499 = ~n5498;
  // serial:357
  assign n5500 = n5494 & n5499;
  // serial:357
  assign n5501 = n5494 & n5498;
  // serial:357
  assign n5502 = n5495 & n5499;
  // serial:357
  assign n5503 = n5495 & n5498;
  // serial:357
  assign n5504 = n5496 & n5499;
  // serial:357
  assign n5505 = n5496 & n5498;
  // serial:357
  assign n5506 = n5497 & n5499;
  // serial:357
  assign n5507 = n5497 & n5498;
  // serial:357
  assign n5508 = rx_shift_data[0];
  // serial:357
  assign n5509 = n5500 ? comm_rx_sync : n5508;
  // serial:357
  assign n5510 = rx_shift_data[1];
  // serial:357
  assign n5511 = n5501 ? comm_rx_sync : n5510;
  // serial:357
  assign n5512 = rx_shift_data[2];
  // serial:357
  assign n5513 = n5502 ? comm_rx_sync : n5512;
  // serial:357
  assign n5514 = rx_shift_data[3];
  // serial:357
  assign n5515 = n5503 ? comm_rx_sync : n5514;
  // serial:357
  assign n5516 = rx_shift_data[4];
  // serial:357
  assign n5517 = n5504 ? comm_rx_sync : n5516;
  // serial:357
  assign n5518 = rx_shift_data[5];
  // serial:357
  assign n5519 = n5505 ? comm_rx_sync : n5518;
  // serial:357
  assign n5520 = rx_shift_data[6];
  // serial:357
  assign n5521 = n5506 ? comm_rx_sync : n5520;
  // serial:357
  assign n5522 = rx_shift_data[7];
  // serial:357
  assign n5523 = n5507 ? comm_rx_sync : n5522;
  // serial:357
  assign n5524 = {n5523, n5521, n5519, n5517, n5515, n5513, n5511, n5509};
endmodule
