// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module io_Brtl
  (input  clk,
   input  ce_cpu,
   input  wr_n,
   input  rd_n,
   input  [7:0] a,
   input  [7:0] d_in,
   output [7:0] d_out,
   output hl_out,
   output vdp1_bank,
   output vdp2_bank,
   output vdp_cpu_bank,
   output [3:0] rom_bank,
   output j1_tr_out,
   output j1_th_out,
   output j2_tr_out,
   output j2_th_out,
   input  j1_up,
   input  j1_down,
   input  j1_left,
   input  j1_right,
   input  j1_tl,
   input  j1_tr,
   input  j1_th,
   input  j1_start,
   input  j1_coin,
   input  j1_a3,
   input  j2_up,
   input  j2_down,
   input  j2_left,
   input  j2_right,
   input  j2_tl,
   input  j2_tr,
   input  j2_th,
   input  j2_start,
   input  j2_coin,
   input  j2_a3,
   input  pause,
   input  soft_reset,
   input  [1:0] e0type,
   input  e1use,
   input  e2use,
   input  [7:0] e0,
   input  [7:0] f2,
   input  [7:0] f3,
   input  has_paddle,
   input  has_pedal,
   input  [7:0] paddle,
   input  [7:0] paddle2,
   input  [7:0] pedal,
   input  palettemode,
   input  sc3000_en,
   input  sc_multicart_en,
   input  sc_megacart_en,
   input  sk1100_en,
   output [6:0] sc_multicart_page,
   output [2:0] sk1100_row_sel,
   input  [11:0] sk1100_row_data,
   input  pal,
   input  gg,
   input  gg_link_en,
   input  [6:0] gg_link_in,
   output [6:0] gg_link_out,
   output gg_link_nmi_n,
   input  systeme,
   input  region,
   input  [7:0] se_mapper_in,
   input  se_mapper_set,
   input  [1:0] vdp_enables,
   input  [1:0] psg_enables,
   output [31:0] io_state_out,
   input  [31:0] io_state_in,
   input  io_state_set,
   input  mapper_evolution_force,
   input  evolution_menu_io,
   input  [7:0] evolution_bank61,
   input  [7:0] evolution_bank62,
   input  [7:0] evolution_reg8c,
   input  [7:0] evolution_regcd,
   input  [7:0] evolution_reg63,
   input  [7:0] evolution_reg88,
   input  [7:0] evolution_reg8d,
   input  [7:0] evolution_reg8e,
   input  [7:0] evolution_reg8f,
   input  ss_freeze,
   input  reset_n);
  wire [7:0] ctrl;
  wire [7:0] gg_ddr;
  wire [7:0] gg_txd;
  wire [7:0] gg_rxd;
  wire [7:0] gg_pdr;
  wire [4:0] gg_sctrl;
  wire [6:0] gg_pc_in_mux;
  wire [6:0] gg_pc_drive_en;
  wire [6:0] gg_pc_drive_val;
  wire [6:0] gg_pc_read;
  wire gg_tx_line;
  wire gg_tx_busy;
  wire [9:0] gg_tx_shift;
  wire [13:0] gg_tx_cnt;
  wire [3:0] gg_tx_bits;
  wire gg_tx_pending;
  wire [7:0] gg_tx_pending_data;
  wire [2:0] gg_rx_sync;
  wire [2:0] gg_pc6_sync;
  wire gg_pc6_prev;
  wire [1:0] gg_rx_state;
  wire [13:0] gg_rx_cnt;
  wire [2:0] gg_rx_bits;
  wire [7:0] gg_rx_shift;
  wire gg_rx_ready;
  wire gg_rx_frame_err;
  wire gg_nmi_serial;
  wire gg_nmi_pc6;
  wire [7:0] gg_status;
  wire gg_tx_wr_d;
  wire [13:0] gg_baud_div;
  wire [13:0] gg_baud_half;
  wire j1_th_dir;
  wire j2_th_dir;
  wire sg_mode;
  wire sk1100_active;
  wire [7:0] sc_multicart_latch;
  wire [7:0] sk1100_port_c;
  wire [7:0] sk1100_port_a;
  wire [3:0] sk1100_port_b;
  wire analog_select;
  wire analog_player;
  wire analog_upper;
  wire [6:0] n4198;
  wire [1:0] n4200;
  wire n4203;
  wire n4206;
  wire n4209;
  wire [2:0] n4211;
  reg [13:0] n4212;
  wire [1:0] n4213;
  wire n4216;
  wire n4219;
  wire n4222;
  wire [2:0] n4224;
  reg [13:0] n4225;
  wire [6:0] n4228;
  wire [6:0] n4229;
  wire n4231;
  wire n4233;
  wire n4234;
  wire [3:0] n4236;
  wire n4237;
  wire n4238;
  wire [1:0] n4239;
  wire [3:0] n4240;
  wire n4241;
  wire n4243;
  wire n4244;
  wire n4245;
  wire n4249;
  wire n4250;
  wire n4251;
  wire n4252;
  wire n4254;
  wire n4255;
  wire n4256;
  wire n4257;
  wire n4258;
  wire n4259;
  wire n4261;
  wire n4262;
  wire n4263;
  wire n4264;
  wire n4265;
  wire n4266;
  wire n4268;
  wire n4269;
  wire n4270;
  wire n4271;
  wire n4272;
  wire n4273;
  wire n4275;
  wire n4276;
  wire n4277;
  wire n4278;
  wire n4279;
  wire n4280;
  wire n4282;
  wire n4283;
  wire n4284;
  wire n4285;
  wire n4286;
  wire n4287;
  wire n4289;
  wire n4290;
  wire n4291;
  wire n4292;
  wire n4293;
  wire n4294;
  wire n4296;
  wire n4297;
  wire n4300;
  wire n4301;
  wire n4302;
  wire n4303;
  wire [5:0] n4305;
  wire [6:0] n4306;
  wire [7:0] n4307;
  wire n4309;
  wire n4310;
  wire n4311;
  wire n4312;
  wire n4313;
  wire n4314;
  wire n4315;
  wire n4318;
  wire n4319;
  wire n4320;
  wire n4321;
  wire n4322;
  wire n4323;
  wire n4324;
  wire n4327;
  wire n4328;
  wire n4329;
  wire n4330;
  wire n4331;
  wire n4332;
  wire n4333;
  wire n4336;
  wire n4337;
  wire n4338;
  wire n4339;
  wire n4340;
  wire n4341;
  wire n4342;
  wire n4345;
  wire n4346;
  wire n4347;
  wire n4348;
  wire n4349;
  wire n4350;
  wire n4351;
  wire n4354;
  wire n4355;
  wire n4356;
  wire n4357;
  wire n4358;
  wire n4359;
  wire n4360;
  wire n4363;
  wire n4364;
  wire n4365;
  wire n4366;
  wire n4367;
  wire n4368;
  wire n4369;
  wire n4372;
  wire n4373;
  wire n4374;
  wire n4375;
  wire n4376;
  wire n4377;
  wire n4378;
  wire n4381;
  wire n4382;
  wire n4383;
  wire n4385;
  wire n4386;
  wire [1:0] n4387;
  wire [4:0] n4388;
  wire [6:0] n4389;
  wire [6:0] n4390;
  wire n4391;
  wire [1:0] n4393;
  wire [4:0] n4394;
  wire [6:0] n4395;
  wire [2:0] n4396;
  wire [7:0] n4397;
  wire [3:0] n4398;
  wire n4402;
  wire n4404;
  wire n4405;
  wire n4406;
  wire [1:0] n4407;
  wire n4408;
  wire [2:0] n4409;
  wire [1:0] n4410;
  wire n4411;
  wire [2:0] n4412;
  wire n4414;
  wire n4416;
  wire n4417;
  wire n4418;
  wire n4419;
  wire [8:0] n4421;
  wire [9:0] n4423;
  wire [7:0] n4424;
  wire n4427;
  wire n4429;
  wire [9:0] n4430;
  wire [13:0] n4431;
  wire [3:0] n4433;
  wire n4434;
  wire [8:0] n4435;
  wire [9:0] n4437;
  wire [3:0] n4439;
  wire n4440;
  wire n4441;
  wire n4442;
  wire [9:0] n4443;
  wire [13:0] n4444;
  wire [3:0] n4445;
  wire n4447;
  wire [13:0] n4449;
  wire n4450;
  wire n4451;
  wire n4452;
  wire [9:0] n4453;
  wire [13:0] n4454;
  wire [3:0] n4455;
  wire n4456;
  wire n4457;
  wire n4458;
  wire n4459;
  wire n4460;
  wire [13:0] n4461;
  wire n4462;
  wire n4463;
  wire n4464;
  wire n4465;
  wire n4466;
  wire n4467;
  wire n4468;
  wire n4469;
  wire [1:0] n4471;
  wire [13:0] n4472;
  wire n4474;
  wire n4476;
  wire n4477;
  wire n4478;
  wire [1:0] n4481;
  wire [13:0] n4482;
  wire [2:0] n4484;
  wire [13:0] n4486;
  wire [1:0] n4487;
  wire [13:0] n4488;
  wire n4489;
  wire n4491;
  wire n4493;
  wire n4494;
  wire [6:0] n4495;
  wire [7:0] n4496;
  wire n4498;
  wire [2:0] n4500;
  wire [1:0] n4502;
  wire [2:0] n4503;
  wire [13:0] n4505;
  wire n4506;
  wire [13:0] n4507;
  wire [2:0] n4508;
  wire [7:0] n4509;
  wire n4511;
  wire n4513;
  wire n4514;
  wire [7:0] n4515;
  wire n4517;
  wire n4520;
  wire n4521;
  wire n4523;
  wire [13:0] n4525;
  wire n4526;
  wire [1:0] n4528;
  wire [13:0] n4529;
  wire n4530;
  wire n4531;
  wire n4532;
  wire [2:0] n4533;
  reg [7:0] n4534;
  reg [1:0] n4535;
  reg [13:0] n4536;
  reg [2:0] n4537;
  reg [7:0] n4538;
  reg n4539;
  reg n4540;
  reg n4541;
  wire [7:0] n4542;
  wire [1:0] n4544;
  wire [13:0] n4545;
  wire [2:0] n4546;
  wire [7:0] n4547;
  wire n4548;
  wire n4549;
  wire n4550;
  wire n4551;
  wire n4552;
  wire n4553;
  wire n4554;
  wire n4555;
  wire n4556;
  wire n4557;
  wire n4558;
  wire n4560;
  wire n4561;
  wire n4562;
  wire [7:0] n4563;
  wire n4564;
  wire n4565;
  wire n4566;
  wire n4567;
  wire n4568;
  wire n4569;
  wire [2:0] n4570;
  wire [2:0] n4571;
  wire n4572;
  wire [1:0] n4573;
  wire [13:0] n4574;
  wire [2:0] n4575;
  wire [7:0] n4576;
  wire n4577;
  wire n4578;
  wire n4579;
  wire n4580;
  wire [7:0] n4581;
  wire [7:0] n4582;
  wire n4584;
  wire n4586;
  wire [9:0] n4587;
  wire [13:0] n4588;
  wire [3:0] n4589;
  wire n4591;
  wire [2:0] n4593;
  wire [2:0] n4595;
  wire n4597;
  wire [1:0] n4599;
  wire [13:0] n4600;
  wire [2:0] n4601;
  wire [7:0] n4602;
  wire n4604;
  wire n4606;
  wire n4608;
  wire n4610;
  wire [4:0] n4613;
  wire n4615;
  wire n4616;
  wire n4617;
  wire n4618;
  wire [2:0] n4619;
  wire n4621;
  wire n4622;
  wire n4624;
  wire n4626;
  wire n4628;
  wire n4629;
  wire n4630;
  wire [4:0] n4631;
  wire n4633;
  wire n4634;
  wire n4635;
  wire [2:0] n4636;
  wire n4638;
  wire n4639;
  wire n4641;
  wire n4643;
  wire n4644;
  wire n4645;
  wire n4646;
  wire n4647;
  wire n4648;
  wire [8:0] n4650;
  wire [9:0] n4652;
  wire n4653;
  wire n4654;
  wire n4656;
  wire [7:0] n4657;
  wire n4659;
  wire n4661;
  wire [9:0] n4662;
  wire [13:0] n4663;
  wire [3:0] n4665;
  wire n4666;
  wire [7:0] n4667;
  wire [7:0] n4668;
  wire n4669;
  wire n4670;
  wire n4671;
  wire n4672;
  wire n4673;
  wire n4674;
  wire [7:0] n4675;
  wire n4677;
  wire [4:0] n4678;
  wire n4679;
  wire n4680;
  wire n4682;
  wire n4683;
  wire n4684;
  wire n4686;
  wire n4688;
  wire n4690;
  wire n4691;
  wire n4692;
  wire [1:0] n4694;
  wire n4696;
  wire n4698;
  wire n4700;
  wire n4702;
  wire [3:0] n4703;
  reg [7:0] n4704;
  reg [7:0] n4705;
  reg [7:0] n4706;
  reg [4:0] n4707;
  reg n4708;
  reg n4709;
  reg [9:0] n4710;
  reg [13:0] n4711;
  reg [3:0] n4712;
  reg n4713;
  reg [7:0] n4714;
  reg [1:0] n4715;
  reg n4716;
  reg n4717;
  reg n4718;
  reg n4719;
  wire [7:0] n4721;
  wire n4724;
  wire n4725;
  wire [9:0] n4726;
  wire [13:0] n4727;
  wire [3:0] n4728;
  wire n4729;
  wire [1:0] n4731;
  wire n4732;
  wire n4733;
  wire n4734;
  wire n4735;
  wire n4736;
  wire n4737;
  wire n4739;
  wire n4740;
  wire n4741;
  wire n4742;
  wire n4743;
  wire n4744;
  wire [3:0] n4745;
  wire n4746;
  wire n4747;
  wire n4748;
  wire [3:0] n4749;
  wire n4750;
  wire n4751;
  wire n4753;
  wire n4754;
  wire n4755;
  wire n4756;
  wire n4757;
  wire n4758;
  wire n4759;
  wire n4760;
  wire n4761;
  wire n4762;
  wire n4763;
  wire [2:0] n4764;
  wire n4766;
  wire n4767;
  wire n4768;
  wire [7:0] n4769;
  wire n4770;
  wire n4771;
  wire n4772;
  wire [2:0] n4773;
  wire n4775;
  wire n4776;
  wire n4777;
  wire [1:0] n4778;
  wire n4780;
  wire n4781;
  wire n4782;
  wire [2:0] n4783;
  wire n4786;
  wire [7:0] n4788;
  wire n4790;
  wire [1:0] n4791;
  reg [7:0] n4792;
  wire [7:0] n4793;
  wire n4794;
  wire n4795;
  wire n4796;
  wire n4797;
  wire n4799;
  wire n4801;
  wire n4802;
  wire n4803;
  wire n4804;
  wire n4805;
  wire n4806;
  wire n4807;
  wire [7:0] n4808;
  wire n4809;
  wire [7:0] n4810;
  wire [7:0] n4811;
  wire n4812;
  wire [7:0] n4813;
  wire n4814;
  wire [7:0] n4815;
  wire [7:0] n4816;
  wire [7:0] n4817;
  wire [7:0] n4818;
  wire n4819;
  wire n4820;
  wire n4821;
  wire n4822;
  wire n4823;
  wire n4824;
  wire n4825;
  wire [7:0] n4826;
  wire [7:0] n4827;
  wire [7:0] n4828;
  wire n4829;
  wire n4830;
  wire n4831;
  wire n4832;
  wire n4833;
  wire n4834;
  wire [3:0] n4835;
  wire [7:0] n4836;
  wire n4837;
  wire n4838;
  wire n4839;
  wire n4840;
  wire n4841;
  wire n4842;
  wire n4843;
  wire n4844;
  wire n4845;
  wire n4846;
  wire n4847;
  wire n4848;
  wire n4849;
  wire n4850;
  wire n4851;
  wire n4852;
  wire [7:0] n4853;
  wire [7:0] n4854;
  wire n4855;
  wire n4856;
  wire n4857;
  wire [4:0] n4858;
  wire n4860;
  wire n4861;
  wire n4862;
  wire n4863;
  wire [2:0] n4864;
  wire n4866;
  wire n4867;
  wire n4870;
  wire n4871;
  wire n4872;
  wire n4873;
  wire n4874;
  wire [3:0] n4875;
  wire n4876;
  wire n4877;
  wire n4878;
  wire [3:0] n4879;
  wire [7:0] n4880;
  wire [7:0] n4881;
  wire [7:0] n4882;
  wire n4883;
  wire n4884;
  wire n4885;
  wire [7:0] n4886;
  wire [7:0] n4887;
  wire [7:0] n4888;
  wire n4889;
  wire n4890;
  wire n4891;
  wire n4994;
  wire n4996;
  wire n4997;
  wire n4999;
  wire n5000;
  wire n5002;
  wire n5003;
  wire n5005;
  wire n5006;
  wire n5008;
  wire n5009;
  wire n5011;
  wire n5012;
  wire n5014;
  wire n5015;
  wire n5017;
  wire n5018;
  wire n5020;
  wire n5021;
  wire n5022;
  wire n5023;
  wire [2:0] n5024;
  wire n5025;
  wire n5027;
  wire [6:0] n5030;
  wire [6:0] n5031;
  wire n5033;
  wire n5034;
  wire [7:0] n5035;
  wire n5037;
  wire n5039;
  wire n5041;
  wire n5043;
  wire [7:0] n5045;
  wire n5047;
  wire n5049;
  wire [6:0] n5050;
  wire [6:0] n5051;
  wire [6:0] n5052;
  wire [6:0] n5053;
  wire [6:0] n5054;
  wire [6:0] n5055;
  wire [6:0] n5057;
  reg [6:0] n5058;
  wire n5059;
  wire n5060;
  wire n5061;
  wire n5062;
  wire n5063;
  wire n5065;
  reg n5066;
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
  wire n5079;
  wire n5080;
  wire n5081;
  wire n5082;
  wire n5083;
  wire n5084;
  wire n5085;
  wire n5086;
  wire n5088;
  wire n5089;
  wire [7:0] n5092;
  wire [7:0] n5094;
  wire n5096;
  wire n5097;
  wire [7:0] n5100;
  wire [7:0] n5102;
  wire n5104;
  wire n5105;
  wire n5107;
  wire n5108;
  wire n5110;
  wire n5111;
  wire n5112;
  wire n5113;
  wire n5114;
  wire n5115;
  wire [7:0] n5116;
  wire n5117;
  wire n5118;
  wire n5119;
  wire [3:0] n5120;
  wire n5121;
  wire n5122;
  wire [3:0] n5123;
  wire [7:0] n5124;
  wire [7:0] n5125;
  wire [7:0] n5126;
  wire n5127;
  wire [3:0] n5128;
  wire [3:0] n5129;
  wire [3:0] n5130;
  wire [3:0] n5131;
  wire [7:0] n5132;
  wire [7:0] n5133;
  wire [7:0] n5134;
  wire [7:0] n5135;
  wire [7:0] n5136;
  wire [7:0] n5138;
  wire n5140;
  wire n5141;
  wire n5143;
  wire n5144;
  wire n5146;
  wire n5147;
  wire n5148;
  wire [2:0] n5149;
  wire n5151;
  wire n5152;
  wire [1:0] n5153;
  wire n5155;
  wire n5158;
  wire n5160;
  wire [2:0] n5161;
  wire [3:0] n5162;
  wire [3:0] n5163;
  reg [3:0] n5165;
  wire [3:0] n5166;
  wire [3:0] n5167;
  reg [3:0] n5169;
  wire n5170;
  wire n5171;
  wire n5173;
  wire n5175;
  wire n5176;
  wire n5177;
  wire n5178;
  wire n5179;
  wire n5180;
  wire n5181;
  wire n5182;
  wire n5183;
  wire n5184;
  wire n5185;
  wire n5186;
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
  wire n5205;
  wire n5206;
  wire n5207;
  wire n5208;
  wire n5209;
  wire n5210;
  wire n5211;
  wire [7:0] n5212;
  wire [7:0] n5213;
  wire [7:0] n5214;
  wire [7:0] n5216;
  wire [7:0] n5217;
  wire [7:0] n5218;
  wire [7:0] n5220;
  wire [7:0] n5222;
  wire [7:0] n5224;
  wire [7:0] n5225;
  wire [7:0] n5226;
  wire [7:0] n5227;
  wire [7:0] n5228;
  wire [7:0] n5229;
  wire [7:0] n5230;
  wire [7:0] n5231;
  wire [7:0] n5232;
  wire [7:0] n5233;
  wire [7:0] n5234;
  wire [7:0] n5235;
  wire [7:0] n5236;
  wire [7:0] n5237;
  wire [7:0] n5238;
  wire [7:0] n5239;
  wire [7:0] n5240;
  wire [7:0] n5241;
  wire [7:0] n5242;
  wire n5244;
  wire n5245;
  wire n5246;
  wire n5247;
  wire n5248;
  wire n5249;
  wire n5250;
  wire n5251;
  wire n5252;
  wire n5253;
  wire n5254;
  wire n5255;
  wire n5256;
  wire n5257;
  wire n5258;
  wire n5259;
  wire n5260;
  wire n5261;
  wire n5262;
  wire n5263;
  wire n5264;
  wire n5265;
  wire n5266;
  wire n5267;
  wire n5268;
  wire n5269;
  wire n5270;
  wire n5271;
  wire n5272;
  wire n5273;
  wire n5274;
  wire n5275;
  wire n5276;
  wire [6:0] n5286;
  wire [6:0] n5287;
  wire [6:0] n5288;
  wire [6:0] n5289;
  wire [31:0] n5290;
  wire [7:0] n5291;
  reg [7:0] n5292;
  reg n5293;
  wire n5294;
  wire n5295;
  reg n5296;
  wire n5297;
  wire n5298;
  reg n5299;
  wire n5300;
  wire n5301;
  reg n5302;
  wire n5303;
  wire [3:0] n5304;
  reg [3:0] n5305;
  reg n5306;
  reg n5307;
  reg n5308;
  reg n5309;
  reg [7:0] n5310;
  wire [7:0] n5311;
  reg [7:0] n5312;
  reg [7:0] n5313;
  reg [7:0] n5314;
  wire [7:0] n5315;
  reg [7:0] n5316;
  wire [4:0] n5317;
  reg [4:0] n5318;
  reg n5319;
  reg n5320;
  reg [9:0] n5321;
  reg [13:0] n5322;
  reg [3:0] n5323;
  reg n5324;
  wire [7:0] n5325;
  reg [7:0] n5326;
  reg [2:0] n5327;
  reg [2:0] n5328;
  reg n5329;
  reg [1:0] n5330;
  reg [13:0] n5331;
  reg [2:0] n5332;
  reg [7:0] n5333;
  reg n5334;
  reg n5335;
  reg n5336;
  reg n5337;
  reg n5338;
  reg n5339;
  reg n5340;
  reg [7:0] n5341;
  reg [7:0] n5342;
  reg n5343;
  reg n5344;
  reg n5345;
  wire n5346;
  wire n5347;
  wire n5348;
  wire n5349;
  wire n5350;
  wire n5351;
  wire n5352;
  wire n5353;
  wire n5354;
  wire n5355;
  wire n5356;
  wire n5357;
  wire n5358;
  wire n5359;
  wire n5360;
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
  wire n5372;
  wire n5373;
  wire n5374;
  wire n5375;
  wire n5376;
  wire n5377;
  wire n5378;
  wire n5379;
  wire [7:0] n5380;
  assign d_out = n5292; //(module output)
  assign hl_out = n5293; //(module output)
  assign vdp1_bank = n5296; //(module output)
  assign vdp2_bank = n5299; //(module output)
  assign vdp_cpu_bank = n5302; //(module output)
  assign rom_bank = n5305; //(module output)
  assign j1_tr_out = n5306; //(module output)
  assign j1_th_out = n5307; //(module output)
  assign j2_tr_out = n5308; //(module output)
  assign j2_th_out = n5309; //(module output)
  assign sc_multicart_page = n4390; //(module output)
  assign sk1100_row_sel = n4396; //(module output)
  assign gg_link_out = n5289; //(module output)
  assign gg_link_nmi_n = n4303; //(module output)
  assign io_state_out = n5290; //(module output)
  // upstream/rtl/io:96
  assign ctrl = n5310;
  initial
    n5310 = 8'b11111111;
  // upstream/rtl/io:97
  assign gg_ddr = n5312;
  initial
    n5312 = 8'b11111111;
  // upstream/rtl/io:98
  assign gg_txd = n5313;
  initial
    n5313 = 8'b00000000;
  // upstream/rtl/io:99
  assign gg_rxd = n5314;
  initial
    n5314 = 8'b11111111;
  // upstream/rtl/io:100
  assign gg_pdr = n5316;
  initial
    n5316 = 8'b00000000;
  // upstream/rtl/io:101
  assign gg_sctrl = n5318;
  initial
    n5318 = 5'b00000;
  // upstream/rtl/io:102
  assign gg_pc_in_mux = n4198; // (signal)
  // upstream/rtl/io:103
  assign gg_pc_drive_en = n5286; // (signal)
  // upstream/rtl/io:104
  assign gg_pc_drive_val = n5287; // (signal)
  // upstream/rtl/io:105
  assign gg_pc_read = n5288; // (signal)
  // upstream/rtl/io:106
  assign gg_tx_line = n5319;
  initial
    n5319 = 1'b1;
  // upstream/rtl/io:107
  assign gg_tx_busy = n5320;
  initial
    n5320 = 1'b0;
  // upstream/rtl/io:108
  assign gg_tx_shift = n5321;
  initial
    n5321 = 10'b1111111111;
  // upstream/rtl/io:109
  assign gg_tx_cnt = n5322;
  initial
    n5322 = 14'b00000000000000;
  // upstream/rtl/io:110
  assign gg_tx_bits = n5323;
  initial
    n5323 = 4'b0000;
  // upstream/rtl/io:111
  assign gg_tx_pending = n5324;
  initial
    n5324 = 1'b0;
  // upstream/rtl/io:112
  assign gg_tx_pending_data = n5326;
  initial
    n5326 = 8'b00000000;
  // upstream/rtl/io:113
  assign gg_rx_sync = n5327;
  initial
    n5327 = 3'b111;
  // upstream/rtl/io:114
  assign gg_pc6_sync = n5328;
  initial
    n5328 = 3'b111;
  // upstream/rtl/io:115
  assign gg_pc6_prev = n5329;
  initial
    n5329 = 1'b1;
  // upstream/rtl/io:116
  assign gg_rx_state = n5330;
  initial
    n5330 = 2'b00;
  // upstream/rtl/io:117
  assign gg_rx_cnt = n5331;
  initial
    n5331 = 14'b00000000000000;
  // upstream/rtl/io:118
  assign gg_rx_bits = n5332;
  initial
    n5332 = 3'b000;
  // upstream/rtl/io:119
  assign gg_rx_shift = n5333;
  initial
    n5333 = 8'b11111111;
  // upstream/rtl/io:120
  assign gg_rx_ready = n5334;
  initial
    n5334 = 1'b0;
  // upstream/rtl/io:121
  assign gg_rx_frame_err = n5335;
  initial
    n5335 = 1'b0;
  // upstream/rtl/io:122
  assign gg_nmi_serial = n5336;
  initial
    n5336 = 1'b0;
  // upstream/rtl/io:123
  assign gg_nmi_pc6 = n5337;
  initial
    n5337 = 1'b0;
  // upstream/rtl/io:124
  assign gg_status = n4307; // (signal)
  // upstream/rtl/io:125
  assign gg_tx_wr_d = n5338;
  initial
    n5338 = 1'b0;
  // upstream/rtl/io:126
  assign gg_baud_div = n4212; // (signal)
  // upstream/rtl/io:127
  assign gg_baud_half = n4225; // (signal)
  // upstream/rtl/io:128
  assign j1_th_dir = n5339;
  // upstream/rtl/io:129
  assign j2_th_dir = n5340;
  // upstream/rtl/io:130
  assign sg_mode = n4378; // (signal)
  // upstream/rtl/io:131
  assign sk1100_active = n4383; // (signal)
  // upstream/rtl/io:132
  assign sc_multicart_latch = n5341;
  initial
    n5341 = 8'b11111111;
  // upstream/rtl/io:133
  assign sk1100_port_c = n5342;
  initial
    n5342 = 8'b11111111;
  // upstream/rtl/io:134
  assign sk1100_port_a = n4397; // (signal)
  // upstream/rtl/io:135
  assign sk1100_port_b = n4398; // (signal)
  // upstream/rtl/io:136
  assign analog_select = n5343; // (signal)
  // upstream/rtl/io:137
  assign analog_player = n5344; // (signal)
  // upstream/rtl/io:138
  assign analog_upper = n5345; // (signal)
  // upstream/rtl/io:142
  assign n4198 = gg_link_en ? gg_link_in : 7'b1111111;
  // upstream/rtl/io:144
  assign n4200 = gg_sctrl[4:3]; // extract
  // upstream/rtl/io:145
  assign n4203 = n4200 == 2'b00;
  // upstream/rtl/io:146
  assign n4206 = n4200 == 2'b01;
  // upstream/rtl/io:147
  assign n4209 = n4200 == 2'b10;
  // upstream/rtl/io:144
  assign n4211 = {n4209, n4206, n4203};
  // upstream/rtl/io:144
  always @*
    case (n4211)
      3'b100: n4212 = 14'b00101110100110;
      3'b010: n4212 = 14'b00010111010011;
      3'b001: n4212 = 14'b00001011101001;
      default: n4212 = 14'b10111010011011;
    endcase
  // upstream/rtl/io:150
  assign n4213 = gg_sctrl[4:3]; // extract
  // upstream/rtl/io:151
  assign n4216 = n4213 == 2'b00;
  // upstream/rtl/io:152
  assign n4219 = n4213 == 2'b01;
  // upstream/rtl/io:153
  assign n4222 = n4213 == 2'b10;
  // upstream/rtl/io:150
  assign n4224 = {n4222, n4219, n4216};
  // upstream/rtl/io:150
  always @*
    case (n4224)
      3'b100: n4225 = 14'b00010111010011;
      3'b010: n4225 = 14'b00001011101001;
      3'b001: n4225 = 14'b00000101110100;
      default: n4225 = 14'b01011101001101;
    endcase
  // upstream/rtl/io:158
  assign n4228 = gg_ddr[6:0]; // extract
  // upstream/rtl/io:158
  assign n4229 = ~n4228;
  // upstream/rtl/io:161
  assign n4231 = gg_sctrl[1]; // extract
  // upstream/rtl/io:103
  assign n4233 = n4229[4]; // extract
  // upstream/rtl/io:161
  assign n4234 = n4231 ? 1'b1 : n4233;
  // upstream/rtl/io:103
  assign n4236 = n4229[3:0]; // extract
  // upstream/rtl/io:104
  assign n4237 = gg_pdr[4]; // extract
  // upstream/rtl/io:161
  assign n4238 = n4231 ? gg_tx_line : n4237;
  // upstream/rtl/io:104
  assign n4239 = gg_pdr[6:5]; // extract
  // upstream/rtl/io:104
  assign n4240 = gg_pdr[3:0]; // extract
  // upstream/rtl/io:166
  assign n4241 = gg_sctrl[2]; // extract
  // upstream/rtl/io:103
  assign n4243 = n4229[5]; // extract
  // upstream/rtl/io:166
  assign n4244 = n4241 ? 1'b0 : n4243;
  // upstream/rtl/io:103
  assign n4245 = n4229[6]; // extract
  // upstream/rtl/io:174
  assign n4249 = gg_pc_drive_en[0]; // extract
  // upstream/rtl/io:174
  assign n4250 = gg_pc_drive_val[0]; // extract
  // upstream/rtl/io:174
  assign n4251 = ~n4250;
  // upstream/rtl/io:174
  assign n4252 = n4251 & n4249;
  // upstream/rtl/io:177
  assign n4254 = gg_pc_in_mux[0]; // extract
  // upstream/rtl/io:174
  assign n4255 = n4252 ? 1'b0 : n4254;
  // upstream/rtl/io:174
  assign n4256 = gg_pc_drive_en[1]; // extract
  // upstream/rtl/io:174
  assign n4257 = gg_pc_drive_val[1]; // extract
  // upstream/rtl/io:174
  assign n4258 = ~n4257;
  // upstream/rtl/io:174
  assign n4259 = n4258 & n4256;
  // upstream/rtl/io:177
  assign n4261 = gg_pc_in_mux[1]; // extract
  // upstream/rtl/io:174
  assign n4262 = n4259 ? 1'b0 : n4261;
  // upstream/rtl/io:174
  assign n4263 = gg_pc_drive_en[2]; // extract
  // upstream/rtl/io:174
  assign n4264 = gg_pc_drive_val[2]; // extract
  // upstream/rtl/io:174
  assign n4265 = ~n4264;
  // upstream/rtl/io:174
  assign n4266 = n4265 & n4263;
  // upstream/rtl/io:177
  assign n4268 = gg_pc_in_mux[2]; // extract
  // upstream/rtl/io:174
  assign n4269 = n4266 ? 1'b0 : n4268;
  // upstream/rtl/io:174
  assign n4270 = gg_pc_drive_en[3]; // extract
  // upstream/rtl/io:174
  assign n4271 = gg_pc_drive_val[3]; // extract
  // upstream/rtl/io:174
  assign n4272 = ~n4271;
  // upstream/rtl/io:174
  assign n4273 = n4272 & n4270;
  // upstream/rtl/io:177
  assign n4275 = gg_pc_in_mux[3]; // extract
  // upstream/rtl/io:174
  assign n4276 = n4273 ? 1'b0 : n4275;
  // upstream/rtl/io:174
  assign n4277 = gg_pc_drive_en[4]; // extract
  // upstream/rtl/io:174
  assign n4278 = gg_pc_drive_val[4]; // extract
  // upstream/rtl/io:174
  assign n4279 = ~n4278;
  // upstream/rtl/io:174
  assign n4280 = n4279 & n4277;
  // upstream/rtl/io:177
  assign n4282 = gg_pc_in_mux[4]; // extract
  // upstream/rtl/io:174
  assign n4283 = n4280 ? 1'b0 : n4282;
  // upstream/rtl/io:174
  assign n4284 = gg_pc_drive_en[5]; // extract
  // upstream/rtl/io:174
  assign n4285 = gg_pc_drive_val[5]; // extract
  // upstream/rtl/io:174
  assign n4286 = ~n4285;
  // upstream/rtl/io:174
  assign n4287 = n4286 & n4284;
  // upstream/rtl/io:177
  assign n4289 = gg_pc_in_mux[5]; // extract
  // upstream/rtl/io:174
  assign n4290 = n4287 ? 1'b0 : n4289;
  // upstream/rtl/io:174
  assign n4291 = gg_pc_drive_en[6]; // extract
  // upstream/rtl/io:174
  assign n4292 = gg_pc_drive_val[6]; // extract
  // upstream/rtl/io:174
  assign n4293 = ~n4292;
  // upstream/rtl/io:174
  assign n4294 = n4293 & n4291;
  // upstream/rtl/io:177
  assign n4296 = gg_pc_in_mux[6]; // extract
  // upstream/rtl/io:174
  assign n4297 = n4294 ? 1'b0 : n4296;
  // upstream/rtl/io:181
  assign n4300 = gg_link_en & gg;
  // upstream/rtl/io:181
  assign n4301 = gg_nmi_serial | gg_nmi_pc6;
  // upstream/rtl/io:181
  assign n4302 = n4301 & n4300;
  // upstream/rtl/io:181
  assign n4303 = n4302 ? 1'b0 : 1'b1;
  // upstream/rtl/io:182
  assign n4305 = {gg_sctrl, gg_rx_frame_err};
  // upstream/rtl/io:182
  assign n4306 = {n4305, gg_rx_ready};
  // upstream/rtl/io:182
  assign n4307 = {n4306, gg_tx_busy};
  // upstream/rtl/io:185
  assign n4309 = gg_link_en & gg;
  // upstream/rtl/io:185
  assign n4310 = gg_pc_drive_en[0]; // extract
  // upstream/rtl/io:185
  assign n4311 = n4310 & n4309;
  // upstream/rtl/io:185
  assign n4312 = gg_pc_drive_val[0]; // extract
  // upstream/rtl/io:185
  assign n4313 = ~n4312;
  // upstream/rtl/io:185
  assign n4314 = n4313 & n4311;
  // upstream/rtl/io:185
  assign n4315 = n4314 ? 1'b0 : 1'b1;
  // upstream/rtl/io:185
  assign n4318 = gg_link_en & gg;
  // upstream/rtl/io:185
  assign n4319 = gg_pc_drive_en[1]; // extract
  // upstream/rtl/io:185
  assign n4320 = n4319 & n4318;
  // upstream/rtl/io:185
  assign n4321 = gg_pc_drive_val[1]; // extract
  // upstream/rtl/io:185
  assign n4322 = ~n4321;
  // upstream/rtl/io:185
  assign n4323 = n4322 & n4320;
  // upstream/rtl/io:185
  assign n4324 = n4323 ? 1'b0 : 1'b1;
  // upstream/rtl/io:185
  assign n4327 = gg_link_en & gg;
  // upstream/rtl/io:185
  assign n4328 = gg_pc_drive_en[2]; // extract
  // upstream/rtl/io:185
  assign n4329 = n4328 & n4327;
  // upstream/rtl/io:185
  assign n4330 = gg_pc_drive_val[2]; // extract
  // upstream/rtl/io:185
  assign n4331 = ~n4330;
  // upstream/rtl/io:185
  assign n4332 = n4331 & n4329;
  // upstream/rtl/io:185
  assign n4333 = n4332 ? 1'b0 : 1'b1;
  // upstream/rtl/io:185
  assign n4336 = gg_link_en & gg;
  // upstream/rtl/io:185
  assign n4337 = gg_pc_drive_en[3]; // extract
  // upstream/rtl/io:185
  assign n4338 = n4337 & n4336;
  // upstream/rtl/io:185
  assign n4339 = gg_pc_drive_val[3]; // extract
  // upstream/rtl/io:185
  assign n4340 = ~n4339;
  // upstream/rtl/io:185
  assign n4341 = n4340 & n4338;
  // upstream/rtl/io:185
  assign n4342 = n4341 ? 1'b0 : 1'b1;
  // upstream/rtl/io:185
  assign n4345 = gg_link_en & gg;
  // upstream/rtl/io:185
  assign n4346 = gg_pc_drive_en[4]; // extract
  // upstream/rtl/io:185
  assign n4347 = n4346 & n4345;
  // upstream/rtl/io:185
  assign n4348 = gg_pc_drive_val[4]; // extract
  // upstream/rtl/io:185
  assign n4349 = ~n4348;
  // upstream/rtl/io:185
  assign n4350 = n4349 & n4347;
  // upstream/rtl/io:185
  assign n4351 = n4350 ? 1'b0 : 1'b1;
  // upstream/rtl/io:185
  assign n4354 = gg_link_en & gg;
  // upstream/rtl/io:185
  assign n4355 = gg_pc_drive_en[5]; // extract
  // upstream/rtl/io:185
  assign n4356 = n4355 & n4354;
  // upstream/rtl/io:185
  assign n4357 = gg_pc_drive_val[5]; // extract
  // upstream/rtl/io:185
  assign n4358 = ~n4357;
  // upstream/rtl/io:185
  assign n4359 = n4358 & n4356;
  // upstream/rtl/io:185
  assign n4360 = n4359 ? 1'b0 : 1'b1;
  // upstream/rtl/io:185
  assign n4363 = gg_link_en & gg;
  // upstream/rtl/io:185
  assign n4364 = gg_pc_drive_en[6]; // extract
  // upstream/rtl/io:185
  assign n4365 = n4364 & n4363;
  // upstream/rtl/io:185
  assign n4366 = gg_pc_drive_val[6]; // extract
  // upstream/rtl/io:185
  assign n4367 = ~n4366;
  // upstream/rtl/io:185
  assign n4368 = n4367 & n4365;
  // upstream/rtl/io:185
  assign n4369 = n4368 ? 1'b0 : 1'b1;
  // upstream/rtl/io:188
  assign n4372 = palettemode | sc3000_en;
  // upstream/rtl/io:188
  assign n4373 = n4372 | sk1100_en;
  // upstream/rtl/io:188
  assign n4374 = ~gg;
  // upstream/rtl/io:188
  assign n4375 = n4374 & n4373;
  // upstream/rtl/io:188
  assign n4376 = ~systeme;
  // upstream/rtl/io:188
  assign n4377 = n4376 & n4375;
  // upstream/rtl/io:188
  assign n4378 = n4377 ? 1'b1 : 1'b0;
  // upstream/rtl/io:189
  assign n4381 = sc3000_en | sk1100_en;
  // upstream/rtl/io:189
  assign n4382 = sg_mode & n4381;
  // upstream/rtl/io:189
  assign n4383 = n4382 ? 1'b1 : 1'b0;
  // upstream/rtl/io:194
  assign n4385 = sc_multicart_latch[7]; // extract
  // upstream/rtl/io:194
  assign n4386 = sc_multicart_latch[6]; // extract
  // upstream/rtl/io:194
  assign n4387 = {n4385, n4386};
  // upstream/rtl/io:194
  assign n4388 = sc_multicart_latch[4:0]; // extract
  // upstream/rtl/io:194
  assign n4389 = {n4387, n4388};
  // upstream/rtl/io:194
  assign n4390 = sc_megacart_en ? n4389 : n4395;
  // upstream/rtl/io:195
  assign n4391 = sc_multicart_latch[6]; // extract
  // upstream/rtl/io:195
  assign n4393 = {1'b0, n4391};
  // upstream/rtl/io:195
  assign n4394 = sc_multicart_latch[4:0]; // extract
  // upstream/rtl/io:195
  assign n4395 = {n4393, n4394};
  // upstream/rtl/io:196
  assign n4396 = sk1100_port_c[2:0]; // extract
  // upstream/rtl/io:197
  assign n4397 = sk1100_row_data[7:0]; // extract
  // upstream/rtl/io:198
  assign n4398 = sk1100_row_data[11:8]; // extract
  // upstream/rtl/io:212
  assign n4402 = ~reset_n;
  // upstream/rtl/io:244
  assign n4404 = ~gg;
  // upstream/rtl/io:244
  assign n4405 = ~gg_link_en;
  // upstream/rtl/io:244
  assign n4406 = n4404 | n4405;
  // upstream/rtl/io:258
  assign n4407 = gg_rx_sync[1:0]; // extract
  // upstream/rtl/io:258
  assign n4408 = gg_pc_in_mux[5]; // extract
  // upstream/rtl/io:258
  assign n4409 = {n4407, n4408};
  // upstream/rtl/io:259
  assign n4410 = gg_pc6_sync[1:0]; // extract
  // upstream/rtl/io:259
  assign n4411 = gg_pc_in_mux[6]; // extract
  // upstream/rtl/io:259
  assign n4412 = {n4410, n4411};
  // upstream/rtl/io:262
  assign n4414 = gg_tx_cnt == 14'b00000000000000;
  // upstream/rtl/io:263
  assign n4416 = gg_tx_bits == 4'b0000;
  // upstream/rtl/io:264
  assign n4417 = gg_sctrl[1]; // extract
  // upstream/rtl/io:264
  assign n4418 = n4417 & gg_tx_pending;
  // upstream/rtl/io:264
  assign n4419 = gg_link_en & n4418;
  // upstream/rtl/io:266
  assign n4421 = {1'b1, gg_tx_pending_data};
  // upstream/rtl/io:266
  assign n4423 = {n4421, 1'b0};
  // upstream/rtl/io:257
  assign n4424 = n4562 ? gg_tx_pending_data : gg_txd;
  // upstream/rtl/io:264
  assign n4427 = n4419 ? 1'b0 : 1'b1;
  // upstream/rtl/io:264
  assign n4429 = n4419 ? gg_tx_busy : 1'b0;
  // upstream/rtl/io:264
  assign n4430 = n4419 ? n4423 : gg_tx_shift;
  // upstream/rtl/io:264
  assign n4431 = n4419 ? gg_baud_div : gg_tx_cnt;
  // upstream/rtl/io:264
  assign n4433 = n4419 ? 4'b1001 : gg_tx_bits;
  // upstream/rtl/io:277
  assign n4434 = gg_tx_shift[1]; // extract
  // upstream/rtl/io:278
  assign n4435 = gg_tx_shift[9:1]; // extract
  // upstream/rtl/io:278
  assign n4437 = {1'b1, n4435};
  // upstream/rtl/io:279
  assign n4439 = gg_tx_bits - 4'b0001;
  // upstream/rtl/io:263
  assign n4440 = n4419 & n4416;
  // upstream/rtl/io:263
  assign n4441 = n4416 ? n4427 : n4434;
  // upstream/rtl/io:257
  assign n4442 = n4565 ? n4429 : gg_tx_busy;
  // upstream/rtl/io:263
  assign n4443 = n4416 ? n4430 : n4437;
  // upstream/rtl/io:263
  assign n4444 = n4416 ? n4431 : gg_baud_div;
  // upstream/rtl/io:263
  assign n4445 = n4416 ? n4433 : n4439;
  // upstream/rtl/io:257
  assign n4447 = n4569 ? 1'b0 : gg_tx_pending;
  // upstream/rtl/io:283
  assign n4449 = gg_tx_cnt - 14'b00000000000001;
  // upstream/rtl/io:262
  assign n4450 = n4440 & n4414;
  // upstream/rtl/io:257
  assign n4451 = n4564 ? n4441 : gg_tx_line;
  // upstream/rtl/io:262
  assign n4452 = n4416 & n4414;
  // upstream/rtl/io:257
  assign n4453 = n4566 ? n4443 : gg_tx_shift;
  // upstream/rtl/io:262
  assign n4454 = n4414 ? n4444 : n4449;
  // upstream/rtl/io:257
  assign n4455 = n4568 ? n4445 : gg_tx_bits;
  // upstream/rtl/io:262
  assign n4456 = n4416 & n4414;
  // upstream/rtl/io:261
  assign n4457 = n4450 & gg_tx_busy;
  // upstream/rtl/io:261
  assign n4458 = n4414 & gg_tx_busy;
  // upstream/rtl/io:261
  assign n4459 = n4452 & gg_tx_busy;
  // upstream/rtl/io:261
  assign n4460 = n4414 & gg_tx_busy;
  // upstream/rtl/io:257
  assign n4461 = n4567 ? n4454 : gg_tx_cnt;
  // upstream/rtl/io:261
  assign n4462 = n4414 & gg_tx_busy;
  // upstream/rtl/io:261
  assign n4463 = n4456 & gg_tx_busy;
  // upstream/rtl/io:287
  assign n4464 = gg_sctrl[2]; // extract
  // upstream/rtl/io:287
  assign n4465 = ~n4464;
  // upstream/rtl/io:292
  assign n4466 = gg_rx_sync[2]; // extract
  // upstream/rtl/io:292
  assign n4467 = gg_rx_sync[1]; // extract
  // upstream/rtl/io:292
  assign n4468 = ~n4467;
  // upstream/rtl/io:292
  assign n4469 = n4468 & n4466;
  // upstream/rtl/io:292
  assign n4471 = n4469 ? 2'b01 : gg_rx_state;
  // upstream/rtl/io:292
  assign n4472 = n4469 ? gg_baud_half : gg_rx_cnt;
  // upstream/rtl/io:291
  assign n4474 = gg_rx_state == 2'b00;
  // upstream/rtl/io:297
  assign n4476 = gg_rx_cnt == 14'b00000000000000;
  // upstream/rtl/io:298
  assign n4477 = gg_rx_sync[2]; // extract
  // upstream/rtl/io:298
  assign n4478 = ~n4477;
  // upstream/rtl/io:298
  assign n4481 = n4478 ? 2'b10 : 2'b00;
  // upstream/rtl/io:298
  assign n4482 = n4478 ? gg_baud_div : gg_rx_cnt;
  // upstream/rtl/io:297
  assign n4484 = n4489 ? 3'b000 : gg_rx_bits;
  // upstream/rtl/io:306
  assign n4486 = gg_rx_cnt - 14'b00000000000001;
  // upstream/rtl/io:297
  assign n4487 = n4476 ? n4481 : gg_rx_state;
  // upstream/rtl/io:297
  assign n4488 = n4476 ? n4482 : n4486;
  // upstream/rtl/io:297
  assign n4489 = n4478 & n4476;
  // upstream/rtl/io:296
  assign n4491 = gg_rx_state == 2'b01;
  // upstream/rtl/io:309
  assign n4493 = gg_rx_cnt == 14'b00000000000000;
  // upstream/rtl/io:310
  assign n4494 = gg_rx_sync[2]; // extract
  // upstream/rtl/io:310
  assign n4495 = gg_rx_shift[7:1]; // extract
  // upstream/rtl/io:310
  assign n4496 = {n4494, n4495};
  // upstream/rtl/io:312
  assign n4498 = gg_rx_bits == 3'b111;
  // upstream/rtl/io:315
  assign n4500 = gg_rx_bits + 3'b001;
  // upstream/rtl/io:309
  assign n4502 = n4506 ? 2'b11 : gg_rx_state;
  // upstream/rtl/io:312
  assign n4503 = n4498 ? gg_rx_bits : n4500;
  // upstream/rtl/io:318
  assign n4505 = gg_rx_cnt - 14'b00000000000001;
  // upstream/rtl/io:309
  assign n4506 = n4498 & n4493;
  // upstream/rtl/io:309
  assign n4507 = n4493 ? gg_baud_div : n4505;
  // upstream/rtl/io:309
  assign n4508 = n4493 ? n4503 : gg_rx_bits;
  // upstream/rtl/io:309
  assign n4509 = n4493 ? n4496 : gg_rx_shift;
  // upstream/rtl/io:308
  assign n4511 = gg_rx_state == 2'b10;
  // upstream/rtl/io:321
  assign n4513 = gg_rx_cnt == 14'b00000000000000;
  // upstream/rtl/io:322
  assign n4514 = gg_rx_sync[2]; // extract
  // upstream/rtl/io:321
  assign n4515 = n4526 ? gg_rx_shift : gg_rxd;
  // upstream/rtl/io:321
  assign n4517 = n4530 ? 1'b1 : gg_rx_ready;
  // upstream/rtl/io:322
  assign n4520 = n4514 ? 1'b0 : 1'b1;
  // upstream/rtl/io:329
  assign n4521 = gg_sctrl[0]; // extract
  // upstream/rtl/io:321
  assign n4523 = n4532 ? 1'b1 : gg_nmi_serial;
  // upstream/rtl/io:334
  assign n4525 = gg_rx_cnt - 14'b00000000000001;
  // upstream/rtl/io:321
  assign n4526 = n4514 & n4513;
  // upstream/rtl/io:321
  assign n4528 = n4513 ? 2'b00 : gg_rx_state;
  // upstream/rtl/io:321
  assign n4529 = n4513 ? gg_rx_cnt : n4525;
  // upstream/rtl/io:321
  assign n4530 = n4514 & n4513;
  // upstream/rtl/io:321
  assign n4531 = n4513 ? n4520 : gg_rx_frame_err;
  // upstream/rtl/io:321
  assign n4532 = n4521 & n4513;
  // upstream/rtl/io:290
  assign n4533 = {n4511, n4491, n4474};
  // upstream/rtl/io:290
  always @*
    case (n4533)
      3'b100: n4534 = gg_rxd;
      3'b010: n4534 = gg_rxd;
      3'b001: n4534 = gg_rxd;
      default: n4534 = n4515;
    endcase
  // upstream/rtl/io:290
  always @*
    case (n4533)
      3'b100: n4535 = n4502;
      3'b010: n4535 = n4487;
      3'b001: n4535 = n4471;
      default: n4535 = n4528;
    endcase
  // upstream/rtl/io:290
  always @*
    case (n4533)
      3'b100: n4536 = n4507;
      3'b010: n4536 = n4488;
      3'b001: n4536 = n4472;
      default: n4536 = n4529;
    endcase
  // upstream/rtl/io:290
  always @*
    case (n4533)
      3'b100: n4537 = n4508;
      3'b010: n4537 = n4484;
      3'b001: n4537 = gg_rx_bits;
      default: n4537 = gg_rx_bits;
    endcase
  // upstream/rtl/io:290
  always @*
    case (n4533)
      3'b100: n4538 = n4509;
      3'b010: n4538 = gg_rx_shift;
      3'b001: n4538 = gg_rx_shift;
      default: n4538 = gg_rx_shift;
    endcase
  // upstream/rtl/io:290
  always @*
    case (n4533)
      3'b100: n4539 = gg_rx_ready;
      3'b010: n4539 = gg_rx_ready;
      3'b001: n4539 = gg_rx_ready;
      default: n4539 = n4517;
    endcase
  // upstream/rtl/io:290
  always @*
    case (n4533)
      3'b100: n4540 = gg_rx_frame_err;
      3'b010: n4540 = gg_rx_frame_err;
      3'b001: n4540 = gg_rx_frame_err;
      default: n4540 = n4531;
    endcase
  // upstream/rtl/io:290
  always @*
    case (n4533)
      3'b100: n4541 = gg_nmi_serial;
      3'b010: n4541 = gg_nmi_serial;
      3'b001: n4541 = gg_nmi_serial;
      default: n4541 = n4523;
    endcase
  // upstream/rtl/io:287
  assign n4542 = n4465 ? gg_rxd : n4534;
  // upstream/rtl/io:287
  assign n4544 = n4465 ? 2'b00 : n4535;
  // upstream/rtl/io:287
  assign n4545 = n4465 ? gg_rx_cnt : n4536;
  // upstream/rtl/io:287
  assign n4546 = n4465 ? gg_rx_bits : n4537;
  // upstream/rtl/io:287
  assign n4547 = n4465 ? gg_rx_shift : n4538;
  // upstream/rtl/io:287
  assign n4548 = n4465 ? gg_rx_ready : n4539;
  // upstream/rtl/io:287
  assign n4549 = n4465 ? gg_rx_frame_err : n4540;
  // upstream/rtl/io:287
  assign n4550 = n4465 ? gg_nmi_serial : n4541;
  // upstream/rtl/io:339
  assign n4551 = gg_ddr[7]; // extract
  // upstream/rtl/io:339
  assign n4552 = ~n4551;
  // upstream/rtl/io:339
  assign n4553 = gg_ddr[6]; // extract
  // upstream/rtl/io:339
  assign n4554 = n4553 & n4552;
  // upstream/rtl/io:339
  assign n4555 = gg_pc6_prev & n4554;
  // upstream/rtl/io:339
  assign n4556 = gg_pc6_sync[2]; // extract
  // upstream/rtl/io:339
  assign n4557 = ~n4556;
  // upstream/rtl/io:339
  assign n4558 = n4557 & n4555;
  // upstream/rtl/io:257
  assign n4560 = n4580 ? 1'b1 : gg_nmi_pc6;
  // upstream/rtl/io:342
  assign n4561 = gg_pc6_sync[2]; // extract
  // upstream/rtl/io:257
  assign n4562 = n4457 & ce_cpu;
  // upstream/rtl/io:257
  assign n4563 = ce_cpu ? n4542 : gg_rxd;
  // upstream/rtl/io:257
  assign n4564 = n4458 & ce_cpu;
  // upstream/rtl/io:257
  assign n4565 = n4459 & ce_cpu;
  // upstream/rtl/io:257
  assign n4566 = n4460 & ce_cpu;
  // upstream/rtl/io:257
  assign n4567 = gg_tx_busy & ce_cpu;
  // upstream/rtl/io:257
  assign n4568 = n4462 & ce_cpu;
  // upstream/rtl/io:257
  assign n4569 = n4463 & ce_cpu;
  // upstream/rtl/io:257
  assign n4570 = ce_cpu ? n4409 : gg_rx_sync;
  // upstream/rtl/io:257
  assign n4571 = ce_cpu ? n4412 : gg_pc6_sync;
  // upstream/rtl/io:257
  assign n4572 = ce_cpu ? n4561 : gg_pc6_prev;
  // upstream/rtl/io:257
  assign n4573 = ce_cpu ? n4544 : gg_rx_state;
  // upstream/rtl/io:257
  assign n4574 = ce_cpu ? n4545 : gg_rx_cnt;
  // upstream/rtl/io:257
  assign n4575 = ce_cpu ? n4546 : gg_rx_bits;
  // upstream/rtl/io:257
  assign n4576 = ce_cpu ? n4547 : gg_rx_shift;
  // upstream/rtl/io:257
  assign n4577 = ce_cpu ? n4548 : gg_rx_ready;
  // upstream/rtl/io:257
  assign n4578 = ce_cpu ? n4549 : gg_rx_frame_err;
  // upstream/rtl/io:257
  assign n4579 = ce_cpu ? n4550 : gg_nmi_serial;
  // upstream/rtl/io:257
  assign n4580 = n4558 & ce_cpu;
  // upstream/rtl/io:244
  assign n4581 = n4406 ? gg_txd : n4424;
  // upstream/rtl/io:244
  assign n4582 = n4406 ? gg_rxd : n4563;
  // upstream/rtl/io:244
  assign n4584 = n4406 ? 1'b1 : n4451;
  // upstream/rtl/io:244
  assign n4586 = n4406 ? 1'b0 : n4442;
  // upstream/rtl/io:244
  assign n4587 = n4406 ? gg_tx_shift : n4453;
  // upstream/rtl/io:244
  assign n4588 = n4406 ? gg_tx_cnt : n4461;
  // upstream/rtl/io:244
  assign n4589 = n4406 ? gg_tx_bits : n4455;
  // upstream/rtl/io:244
  assign n4591 = n4406 ? 1'b0 : n4447;
  // upstream/rtl/io:244
  assign n4593 = n4406 ? 3'b111 : n4570;
  // upstream/rtl/io:244
  assign n4595 = n4406 ? 3'b111 : n4571;
  // upstream/rtl/io:244
  assign n4597 = n4406 ? 1'b1 : n4572;
  // upstream/rtl/io:244
  assign n4599 = n4406 ? 2'b00 : n4573;
  // upstream/rtl/io:244
  assign n4600 = n4406 ? gg_rx_cnt : n4574;
  // upstream/rtl/io:244
  assign n4601 = n4406 ? gg_rx_bits : n4575;
  // upstream/rtl/io:244
  assign n4602 = n4406 ? gg_rx_shift : n4576;
  // upstream/rtl/io:244
  assign n4604 = n4406 ? 1'b0 : n4577;
  // upstream/rtl/io:244
  assign n4606 = n4406 ? 1'b0 : n4578;
  // upstream/rtl/io:244
  assign n4608 = n4406 ? 1'b0 : n4579;
  // upstream/rtl/io:244
  assign n4610 = n4406 ? 1'b0 : n4560;
  // upstream/rtl/io:345
  assign n4613 = a[7:3]; // extract
  // upstream/rtl/io:345
  assign n4615 = n4613 == 5'b00000;
  // upstream/rtl/io:345
  assign n4616 = n4615 & gg;
  // upstream/rtl/io:345
  assign n4617 = ~rd_n;
  // upstream/rtl/io:345
  assign n4618 = n4617 & n4616;
  // upstream/rtl/io:345
  assign n4619 = a[2:0]; // extract
  // upstream/rtl/io:345
  assign n4621 = n4619 == 3'b100;
  // upstream/rtl/io:345
  assign n4622 = n4621 & n4618;
  // upstream/rtl/io:345
  assign n4624 = n4622 ? 1'b0 : n4604;
  // upstream/rtl/io:345
  assign n4626 = n4622 ? 1'b0 : n4606;
  // upstream/rtl/io:345
  assign n4628 = n4622 ? 1'b0 : n4608;
  // upstream/rtl/io:351
  assign n4629 = ~ss_freeze;
  // upstream/rtl/io:351
  assign n4630 = gg & n4629;
  // upstream/rtl/io:351
  assign n4631 = a[7:3]; // extract
  // upstream/rtl/io:351
  assign n4633 = n4631 == 5'b00000;
  // upstream/rtl/io:351
  assign n4634 = n4633 & n4630;
  // upstream/rtl/io:352
  assign n4635 = ~wr_n;
  // upstream/rtl/io:353
  assign n4636 = a[2:0]; // extract
  // upstream/rtl/io:354
  assign n4638 = n4636 == 3'b001;
  // upstream/rtl/io:358
  assign n4639 = d_in[7]; // extract
  // upstream/rtl/io:358
  assign n4641 = n4639 ? 1'b0 : n4610;
  // upstream/rtl/io:356
  assign n4643 = n4636 == 3'b010;
  // upstream/rtl/io:362
  assign n4644 = ~gg_tx_wr_d;
  // upstream/rtl/io:364
  assign n4645 = gg_sctrl[1]; // extract
  // upstream/rtl/io:364
  assign n4646 = n4645 & gg_link_en;
  // upstream/rtl/io:364
  assign n4647 = ~gg_tx_busy;
  // upstream/rtl/io:364
  assign n4648 = n4647 & n4646;
  // upstream/rtl/io:365
  assign n4650 = {1'b1, d_in};
  // upstream/rtl/io:365
  assign n4652 = {n4650, 1'b0};
  // upstream/rtl/io:370
  assign n4653 = gg_sctrl[1]; // extract
  // upstream/rtl/io:370
  assign n4654 = n4653 & gg_link_en;
  // upstream/rtl/io:370
  assign n4656 = n4654 ? 1'b1 : n4591;
  // upstream/rtl/io:370
  assign n4657 = n4654 ? d_in : gg_tx_pending_data;
  // upstream/rtl/io:362
  assign n4659 = n4669 ? 1'b0 : n4584;
  // upstream/rtl/io:362
  assign n4661 = n4670 ? 1'b1 : n4586;
  // upstream/rtl/io:362
  assign n4662 = n4671 ? n4652 : n4587;
  // upstream/rtl/io:362
  assign n4663 = n4672 ? gg_baud_div : n4588;
  // upstream/rtl/io:362
  assign n4665 = n4673 ? 4'b1001 : n4589;
  // upstream/rtl/io:364
  assign n4666 = n4648 ? n4591 : n4656;
  // upstream/rtl/io:364
  assign n4667 = n4648 ? gg_tx_pending_data : n4657;
  // upstream/rtl/io:362
  assign n4668 = n4644 ? d_in : n4581;
  // upstream/rtl/io:362
  assign n4669 = n4648 & n4644;
  // upstream/rtl/io:362
  assign n4670 = n4648 & n4644;
  // upstream/rtl/io:362
  assign n4671 = n4648 & n4644;
  // upstream/rtl/io:362
  assign n4672 = n4648 & n4644;
  // upstream/rtl/io:362
  assign n4673 = n4648 & n4644;
  // upstream/rtl/io:362
  assign n4674 = n4644 ? n4666 : n4591;
  // upstream/rtl/io:362
  assign n4675 = n4644 ? n4667 : gg_tx_pending_data;
  // upstream/rtl/io:361
  assign n4677 = n4636 == 3'b011;
  // upstream/rtl/io:377
  assign n4678 = d_in[7:3]; // extract
  // upstream/rtl/io:378
  assign n4679 = d_in[3]; // extract
  // upstream/rtl/io:378
  assign n4680 = ~n4679;
  // upstream/rtl/io:378
  assign n4682 = n4680 ? 1'b0 : n4628;
  // upstream/rtl/io:381
  assign n4683 = d_in[4]; // extract
  // upstream/rtl/io:381
  assign n4684 = ~n4683;
  // upstream/rtl/io:381
  assign n4686 = n4684 ? 1'b1 : n4584;
  // upstream/rtl/io:381
  assign n4688 = n4684 ? 1'b0 : n4586;
  // upstream/rtl/io:381
  assign n4690 = n4684 ? 1'b0 : n4591;
  // upstream/rtl/io:386
  assign n4691 = d_in[5]; // extract
  // upstream/rtl/io:386
  assign n4692 = ~n4691;
  // upstream/rtl/io:386
  assign n4694 = n4692 ? 2'b00 : n4599;
  // upstream/rtl/io:386
  assign n4696 = n4692 ? 1'b0 : n4624;
  // upstream/rtl/io:386
  assign n4698 = n4692 ? 1'b0 : n4626;
  // upstream/rtl/io:386
  assign n4700 = n4692 ? 1'b0 : n4682;
  // upstream/rtl/io:376
  assign n4702 = n4636 == 3'b101;
  // upstream/rtl/io:353
  assign n4703 = {n4702, n4677, n4643, n4638};
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4704 = gg_ddr;
      4'b0100: n4704 = gg_ddr;
      4'b0010: n4704 = d_in;
      4'b0001: n4704 = gg_ddr;
      default: n4704 = gg_ddr;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4705 = n4581;
      4'b0100: n4705 = n4668;
      4'b0010: n4705 = n4581;
      4'b0001: n4705 = n4581;
      default: n4705 = n4581;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4706 = gg_pdr;
      4'b0100: n4706 = gg_pdr;
      4'b0010: n4706 = gg_pdr;
      4'b0001: n4706 = d_in;
      default: n4706 = gg_pdr;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4707 = n4678;
      4'b0100: n4707 = gg_sctrl;
      4'b0010: n4707 = gg_sctrl;
      4'b0001: n4707 = gg_sctrl;
      default: n4707 = gg_sctrl;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4708 = n4686;
      4'b0100: n4708 = n4659;
      4'b0010: n4708 = n4584;
      4'b0001: n4708 = n4584;
      default: n4708 = n4584;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4709 = n4688;
      4'b0100: n4709 = n4661;
      4'b0010: n4709 = n4586;
      4'b0001: n4709 = n4586;
      default: n4709 = n4586;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4710 = n4587;
      4'b0100: n4710 = n4662;
      4'b0010: n4710 = n4587;
      4'b0001: n4710 = n4587;
      default: n4710 = n4587;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4711 = n4588;
      4'b0100: n4711 = n4663;
      4'b0010: n4711 = n4588;
      4'b0001: n4711 = n4588;
      default: n4711 = n4588;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4712 = n4589;
      4'b0100: n4712 = n4665;
      4'b0010: n4712 = n4589;
      4'b0001: n4712 = n4589;
      default: n4712 = n4589;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4713 = n4690;
      4'b0100: n4713 = n4674;
      4'b0010: n4713 = n4591;
      4'b0001: n4713 = n4591;
      default: n4713 = n4591;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4714 = gg_tx_pending_data;
      4'b0100: n4714 = n4675;
      4'b0010: n4714 = gg_tx_pending_data;
      4'b0001: n4714 = gg_tx_pending_data;
      default: n4714 = gg_tx_pending_data;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4715 = n4694;
      4'b0100: n4715 = n4599;
      4'b0010: n4715 = n4599;
      4'b0001: n4715 = n4599;
      default: n4715 = n4599;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4716 = n4696;
      4'b0100: n4716 = n4624;
      4'b0010: n4716 = n4624;
      4'b0001: n4716 = n4624;
      default: n4716 = n4624;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4717 = n4698;
      4'b0100: n4717 = n4626;
      4'b0010: n4717 = n4626;
      4'b0001: n4717 = n4626;
      default: n4717 = n4626;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4718 = n4700;
      4'b0100: n4718 = n4628;
      4'b0010: n4718 = n4628;
      4'b0001: n4718 = n4628;
      default: n4718 = n4628;
    endcase
  // upstream/rtl/io:353
  always @*
    case (n4703)
      4'b1000: n4719 = n4610;
      4'b0100: n4719 = n4610;
      4'b0010: n4719 = n4641;
      4'b0001: n4719 = n4610;
      default: n4719 = n4610;
    endcase
  // upstream/rtl/io:351
  assign n4721 = n4838 ? n4705 : n4581;
  // upstream/rtl/io:351
  assign n4724 = n4841 ? n4708 : n4584;
  // upstream/rtl/io:351
  assign n4725 = n4842 ? n4709 : n4586;
  // upstream/rtl/io:351
  assign n4726 = n4843 ? n4710 : n4587;
  // upstream/rtl/io:351
  assign n4727 = n4844 ? n4711 : n4588;
  // upstream/rtl/io:351
  assign n4728 = n4845 ? n4712 : n4589;
  // upstream/rtl/io:351
  assign n4729 = n4846 ? n4713 : n4591;
  // upstream/rtl/io:351
  assign n4731 = n4848 ? n4715 : n4599;
  // upstream/rtl/io:351
  assign n4732 = n4849 ? n4716 : n4624;
  // upstream/rtl/io:351
  assign n4733 = n4850 ? n4717 : n4626;
  // upstream/rtl/io:351
  assign n4734 = n4851 ? n4718 : n4628;
  // upstream/rtl/io:351
  assign n4735 = n4852 ? n4719 : n4610;
  // upstream/rtl/io:395
  assign n4736 = ~ss_freeze;
  // upstream/rtl/io:395
  assign n4737 = systeme & n4736;
  // upstream/rtl/io:395
  assign n4739 = a == 8'b11110111;
  // upstream/rtl/io:395
  assign n4740 = n4739 & n4737;
  // upstream/rtl/io:396
  assign n4741 = ~wr_n;
  // upstream/rtl/io:397
  assign n4742 = d_in[7]; // extract
  // upstream/rtl/io:398
  assign n4743 = d_in[6]; // extract
  // upstream/rtl/io:399
  assign n4744 = d_in[5]; // extract
  // upstream/rtl/io:400
  assign n4745 = d_in[3:0]; // extract
  // upstream/rtl/io:395
  assign n4746 = n4822 ? n4742 : n5296;
  // upstream/rtl/io:395
  assign n4747 = n4823 ? n4743 : n5299;
  // upstream/rtl/io:395
  assign n4748 = n4824 ? n4744 : n5302;
  // upstream/rtl/io:395
  assign n4749 = n4825 ? n4745 : n5305;
  // upstream/rtl/io:402
  assign n4750 = ~ss_freeze;
  // upstream/rtl/io:402
  assign n4751 = systeme & n4750;
  // upstream/rtl/io:402
  assign n4753 = a == 8'b11111010;
  // upstream/rtl/io:402
  assign n4754 = n4753 & n4751;
  // upstream/rtl/io:403
  assign n4755 = ~wr_n;
  // upstream/rtl/io:404
  assign n4756 = d_in[3]; // extract
  // upstream/rtl/io:405
  assign n4757 = d_in[2]; // extract
  // upstream/rtl/io:406
  assign n4758 = d_in[0]; // extract
  // upstream/rtl/io:402
  assign n4759 = n4819 ? n4758 : analog_select;
  // upstream/rtl/io:402
  assign n4760 = n4820 ? n4756 : analog_player;
  // upstream/rtl/io:402
  assign n4761 = n4821 ? n4757 : analog_upper;
  // upstream/rtl/io:408
  assign n4762 = ~ss_freeze;
  // upstream/rtl/io:408
  assign n4763 = sc_multicart_en & n4762;
  // upstream/rtl/io:408
  assign n4764 = a[7:5]; // extract
  // upstream/rtl/io:408
  assign n4766 = n4764 == 3'b111;
  // upstream/rtl/io:408
  assign n4767 = n4766 & n4763;
  // upstream/rtl/io:409
  assign n4768 = ~wr_n;
  // upstream/rtl/io:408
  assign n4769 = n4814 ? d_in : sc_multicart_latch;
  // upstream/rtl/io:412
  assign n4770 = ~ss_freeze;
  // upstream/rtl/io:412
  assign n4771 = sg_mode & n4770;
  // upstream/rtl/io:412
  assign n4772 = sk1100_active & n4771;
  // upstream/rtl/io:412
  assign n4773 = a[7:5]; // extract
  // upstream/rtl/io:412
  assign n4775 = n4773 == 3'b110;
  // upstream/rtl/io:412
  assign n4776 = n4775 & n4772;
  // upstream/rtl/io:413
  assign n4777 = ~wr_n;
  // upstream/rtl/io:414
  assign n4778 = a[1:0]; // extract
  // upstream/rtl/io:415
  assign n4780 = n4778 == 2'b10;
  // upstream/rtl/io:418
  assign n4781 = d_in[7]; // extract
  // upstream/rtl/io:418
  assign n4782 = ~n4781;
  // upstream/rtl/io:419
  assign n4783 = d_in[3:1]; // extract
  // upstream/rtl/io:419
  assign n4786 = d_in[0]; // extract
  // upstream/rtl/io:418
  assign n4788 = n4782 ? n5380 : sk1100_port_c;
  // upstream/rtl/io:417
  assign n4790 = n4778 == 2'b11;
  // upstream/rtl/io:414
  assign n4791 = {n4790, n4780};
  // upstream/rtl/io:414
  always @*
    case (n4791)
      2'b10: n4792 = n4788;
      2'b01: n4792 = d_in;
      default: n4792 = sk1100_port_c;
    endcase
  // upstream/rtl/io:412
  assign n4793 = n4812 ? n4792 : sk1100_port_c;
  // upstream/rtl/io:425
  assign n4794 = ~ss_freeze;
  // upstream/rtl/io:425
  assign n4795 = sg_mode & n4794;
  // upstream/rtl/io:425
  assign n4796 = ~sk1100_active;
  // upstream/rtl/io:425
  assign n4797 = n4796 & n4795;
  // upstream/rtl/io:425
  assign n4799 = a == 8'b11011110;
  // upstream/rtl/io:425
  assign n4801 = a == 8'b11011111;
  // upstream/rtl/io:425
  assign n4802 = n4799 | n4801;
  // upstream/rtl/io:425
  assign n4803 = n4802 & n4797;
  // upstream/rtl/io:429
  assign n4804 = ~ss_freeze;
  // upstream/rtl/io:429
  assign n4805 = a[0]; // extract
  // upstream/rtl/io:429
  assign n4806 = n4805 & n4804;
  // upstream/rtl/io:431
  assign n4807 = ~wr_n;
  // upstream/rtl/io:429
  assign n4808 = n4809 ? d_in : ctrl;
  // upstream/rtl/io:429
  assign n4809 = n4807 & n4806;
  // upstream/rtl/io:425
  assign n4810 = n4803 ? ctrl : n4808;
  // upstream/rtl/io:412
  assign n4811 = n4776 ? ctrl : n4810;
  // upstream/rtl/io:412
  assign n4812 = n4777 & n4776;
  // upstream/rtl/io:408
  assign n4813 = n4767 ? ctrl : n4811;
  // upstream/rtl/io:408
  assign n4814 = n4768 & n4767;
  // upstream/rtl/io:408
  assign n4815 = n4767 ? sk1100_port_c : n4793;
  // upstream/rtl/io:402
  assign n4816 = n4754 ? ctrl : n4813;
  // upstream/rtl/io:402
  assign n4817 = n4754 ? sc_multicart_latch : n4769;
  // upstream/rtl/io:402
  assign n4818 = n4754 ? sk1100_port_c : n4815;
  // upstream/rtl/io:402
  assign n4819 = n4755 & n4754;
  // upstream/rtl/io:402
  assign n4820 = n4755 & n4754;
  // upstream/rtl/io:402
  assign n4821 = n4755 & n4754;
  // upstream/rtl/io:395
  assign n4822 = n4741 & n4740;
  // upstream/rtl/io:395
  assign n4823 = n4741 & n4740;
  // upstream/rtl/io:395
  assign n4824 = n4741 & n4740;
  // upstream/rtl/io:395
  assign n4825 = n4741 & n4740;
  // upstream/rtl/io:395
  assign n4826 = n4740 ? ctrl : n4816;
  // upstream/rtl/io:395
  assign n4827 = n4740 ? sc_multicart_latch : n4817;
  // upstream/rtl/io:395
  assign n4828 = n4740 ? sk1100_port_c : n4818;
  // upstream/rtl/io:395
  assign n4829 = n4740 ? analog_select : n4759;
  // upstream/rtl/io:395
  assign n4830 = n4740 ? analog_player : n4760;
  // upstream/rtl/io:395
  assign n4831 = n4740 ? analog_upper : n4761;
  // upstream/rtl/io:351
  assign n4832 = n4634 ? n5296 : n4746;
  // upstream/rtl/io:351
  assign n4833 = n4634 ? n5299 : n4747;
  // upstream/rtl/io:351
  assign n4834 = n4634 ? n5302 : n4748;
  // upstream/rtl/io:351
  assign n4835 = n4634 ? n5305 : n4749;
  // upstream/rtl/io:351
  assign n4836 = n4634 ? ctrl : n4826;
  // upstream/rtl/io:351
  assign n4837 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4838 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4839 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4840 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4841 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4842 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4843 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4844 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4845 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4846 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4847 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4848 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4849 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4850 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4851 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4852 = n4635 & n4634;
  // upstream/rtl/io:351
  assign n4853 = n4634 ? sc_multicart_latch : n4827;
  // upstream/rtl/io:351
  assign n4854 = n4634 ? sk1100_port_c : n4828;
  // upstream/rtl/io:351
  assign n4855 = n4634 ? analog_select : n4829;
  // upstream/rtl/io:351
  assign n4856 = n4634 ? analog_player : n4830;
  // upstream/rtl/io:351
  assign n4857 = n4634 ? analog_upper : n4831;
  // upstream/rtl/io:435
  assign n4858 = a[7:3]; // extract
  // upstream/rtl/io:435
  assign n4860 = n4858 == 5'b00000;
  // upstream/rtl/io:435
  assign n4861 = n4860 & gg;
  // upstream/rtl/io:435
  assign n4862 = ~wr_n;
  // upstream/rtl/io:435
  assign n4863 = n4862 & n4861;
  // upstream/rtl/io:435
  assign n4864 = a[2:0]; // extract
  // upstream/rtl/io:435
  assign n4866 = n4864 == 3'b011;
  // upstream/rtl/io:435
  assign n4867 = n4866 & n4863;
  // upstream/rtl/io:435
  assign n4870 = n4867 ? 1'b1 : 1'b0;
  // upstream/rtl/io:441
  assign n4871 = systeme & se_mapper_set;
  // upstream/rtl/io:442
  assign n4872 = se_mapper_in[7]; // extract
  // upstream/rtl/io:443
  assign n4873 = se_mapper_in[6]; // extract
  // upstream/rtl/io:444
  assign n4874 = se_mapper_in[5]; // extract
  // upstream/rtl/io:445
  assign n4875 = se_mapper_in[3:0]; // extract
  // upstream/rtl/io:441
  assign n4876 = n4871 ? n4872 : n4832;
  // upstream/rtl/io:441
  assign n4877 = n4871 ? n4873 : n4833;
  // upstream/rtl/io:441
  assign n4878 = n4871 ? n4874 : n4834;
  // upstream/rtl/io:441
  assign n4879 = n4871 ? n4875 : n4835;
  // upstream/rtl/io:448
  assign n4880 = io_state_in[7:0]; // extract
  // upstream/rtl/io:449
  assign n4881 = io_state_in[15:8]; // extract
  // upstream/rtl/io:450
  assign n4882 = io_state_in[23:16]; // extract
  // upstream/rtl/io:451
  assign n4883 = io_state_in[24]; // extract
  // upstream/rtl/io:452
  assign n4884 = io_state_in[25]; // extract
  // upstream/rtl/io:453
  assign n4885 = io_state_in[26]; // extract
  // upstream/rtl/io:447
  assign n4886 = io_state_set ? n4880 : n4836;
  // upstream/rtl/io:447
  assign n4887 = io_state_set ? n4881 : n4853;
  // upstream/rtl/io:447
  assign n4888 = io_state_set ? n4882 : n4854;
  // upstream/rtl/io:447
  assign n4889 = io_state_set ? n4883 : n4855;
  // upstream/rtl/io:447
  assign n4890 = io_state_set ? n4884 : n4856;
  // upstream/rtl/io:447
  assign n4891 = io_state_set ? n4885 : n4857;
  // upstream/rtl/io:465
  assign n4994 = ~rd_n;
  // upstream/rtl/io:467
  assign n4996 = a == 8'b01100001;
  // upstream/rtl/io:467
  assign n4997 = n4996 & evolution_menu_io;
  // upstream/rtl/io:469
  assign n4999 = a == 8'b01100010;
  // upstream/rtl/io:469
  assign n5000 = n4999 & evolution_menu_io;
  // upstream/rtl/io:471
  assign n5002 = a == 8'b01100011;
  // upstream/rtl/io:471
  assign n5003 = n5002 & evolution_menu_io;
  // upstream/rtl/io:473
  assign n5005 = a == 8'b10001000;
  // upstream/rtl/io:473
  assign n5006 = n5005 & evolution_menu_io;
  // upstream/rtl/io:475
  assign n5008 = a == 8'b10001100;
  // upstream/rtl/io:475
  assign n5009 = n5008 & evolution_menu_io;
  // upstream/rtl/io:477
  assign n5011 = a == 8'b10001101;
  // upstream/rtl/io:477
  assign n5012 = n5011 & evolution_menu_io;
  // upstream/rtl/io:479
  assign n5014 = a == 8'b10001110;
  // upstream/rtl/io:479
  assign n5015 = n5014 & evolution_menu_io;
  // upstream/rtl/io:481
  assign n5017 = a == 8'b10001111;
  // upstream/rtl/io:481
  assign n5018 = n5017 & evolution_menu_io;
  // upstream/rtl/io:483
  assign n5020 = a == 8'b11001101;
  // upstream/rtl/io:483
  assign n5021 = n5020 & evolution_menu_io;
  // upstream/rtl/io:485
  assign n5022 = a[7]; // extract
  // upstream/rtl/io:485
  assign n5023 = ~n5022;
  // upstream/rtl/io:486
  assign n5024 = a[2:0]; // extract
  // upstream/rtl/io:489
  assign n5025 = ~region;
  // upstream/rtl/io:491
  assign n5027 = ~pal;
  // upstream/rtl/io:489
  assign n5030 = {1'b1, n5027, 5'b11111};
  // upstream/rtl/io:489
  assign n5031 = n5025 ? n5030 : 7'b0000000;
  // upstream/rtl/io:487
  assign n5033 = n5024 == 3'b000;
  // upstream/rtl/io:496
  assign n5034 = gg_pdr[7]; // extract
  // upstream/rtl/io:496
  assign n5035 = {n5034, gg_pc_read};
  // upstream/rtl/io:496
  assign n5037 = n5024 == 3'b001;
  // upstream/rtl/io:497
  assign n5039 = n5024 == 3'b010;
  // upstream/rtl/io:498
  assign n5041 = n5024 == 3'b011;
  // upstream/rtl/io:499
  assign n5043 = n5024 == 3'b100;
  // upstream/rtl/io:501
  assign n5045 = gg_link_en ? gg_status : 8'b00111000;
  // upstream/rtl/io:500
  assign n5047 = n5024 == 3'b101;
  // upstream/rtl/io:506
  assign n5049 = n5024 == 3'b110;
  // upstream/rtl/io:486
  assign n5050 = {n5049, n5047, n5043, n5041, n5039, n5037, n5033};
  // upstream/rtl/io:496
  assign n5051 = n5035[6:0]; // extract
  // upstream/rtl/io:97
  assign n5052 = gg_ddr[6:0]; // extract
  // upstream/rtl/io:98
  assign n5053 = gg_txd[6:0]; // extract
  // upstream/rtl/io:99
  assign n5054 = gg_rxd[6:0]; // extract
  // upstream/rtl/io:501
  assign n5055 = n5045[6:0]; // extract
  // upstream/rtl/io:13
  assign n5057 = n5292[6:0]; // extract
  // upstream/rtl/io:486
  always @*
    case (n5050)
      7'b1000000: n5058 = 7'b1111111;
      7'b0100000: n5058 = n5055;
      7'b0010000: n5058 = n5054;
      7'b0001000: n5058 = n5053;
      7'b0000100: n5058 = n5052;
      7'b0000010: n5058 = n5051;
      7'b0000001: n5058 = n5031;
      default: n5058 = n5057;
    endcase
  // upstream/rtl/io:496
  assign n5059 = n5035[7]; // extract
  // upstream/rtl/io:97
  assign n5060 = gg_ddr[7]; // extract
  // upstream/rtl/io:98
  assign n5061 = gg_txd[7]; // extract
  // upstream/rtl/io:99
  assign n5062 = gg_rxd[7]; // extract
  // upstream/rtl/io:501
  assign n5063 = n5045[7]; // extract
  // upstream/rtl/io:13
  assign n5065 = n5292[7]; // extract
  // upstream/rtl/io:486
  always @*
    case (n5050)
      7'b1000000: n5066 = 1'b1;
      7'b0100000: n5066 = n5063;
      7'b0010000: n5066 = n5062;
      7'b0001000: n5066 = n5061;
      7'b0000100: n5066 = n5060;
      7'b0000010: n5066 = n5059;
      7'b0000001: n5066 = pause;
      default: n5066 = n5065;
    endcase
  // upstream/rtl/io:509
  assign n5068 = a == 8'b11100000;
  // upstream/rtl/io:509
  assign n5069 = n5068 & systeme;
  // upstream/rtl/io:510
  assign n5070 = ~j2_start;
  // upstream/rtl/io:510
  assign n5071 = e0type[1]; // extract
  // upstream/rtl/io:510
  assign n5072 = n5070 | n5071;
  // upstream/rtl/io:510
  assign n5073 = e0type[0]; // extract
  // upstream/rtl/io:510
  assign n5074 = n5072 | n5073;
  // upstream/rtl/io:511
  assign n5075 = ~j1_start;
  // upstream/rtl/io:511
  assign n5076 = e0type[1]; // extract
  // upstream/rtl/io:511
  assign n5077 = n5075 | n5076;
  // upstream/rtl/io:513
  assign n5079 = ~j1_start;
  // upstream/rtl/io:513
  assign n5080 = e0type[0]; // extract
  // upstream/rtl/io:513
  assign n5081 = ~n5080;
  // upstream/rtl/io:513
  assign n5082 = n5079 | n5081;
  // upstream/rtl/io:514
  assign n5083 = e0[3]; // extract
  // upstream/rtl/io:515
  assign n5084 = e0[2]; // extract
  // upstream/rtl/io:516
  assign n5085 = ~j2_coin;
  // upstream/rtl/io:517
  assign n5086 = ~j1_coin;
  // upstream/rtl/io:518
  assign n5088 = a == 8'b11100001;
  // upstream/rtl/io:518
  assign n5089 = n5088 & systeme;
  // upstream/rtl/io:519
  assign n5092 = {1'b1, 1'b1, j1_tr, j1_tl, j1_right, j1_left, j1_down, j1_up};
  // upstream/rtl/io:519
  assign n5094 = e1use ? n5092 : 8'b11111111;
  // upstream/rtl/io:531
  assign n5096 = a == 8'b11100010;
  // upstream/rtl/io:531
  assign n5097 = n5096 & systeme;
  // upstream/rtl/io:532
  assign n5100 = {1'b1, 1'b1, j2_tr, j2_tl, j2_right, j2_left, j2_down, j2_up};
  // upstream/rtl/io:532
  assign n5102 = e2use ? n5100 : 8'b11111111;
  // upstream/rtl/io:544
  assign n5104 = a == 8'b11110010;
  // upstream/rtl/io:544
  assign n5105 = n5104 & systeme;
  // upstream/rtl/io:546
  assign n5107 = a == 8'b11110011;
  // upstream/rtl/io:546
  assign n5108 = n5107 & systeme;
  // upstream/rtl/io:548
  assign n5110 = a == 8'b11111000;
  // upstream/rtl/io:548
  assign n5111 = n5110 & systeme;
  // upstream/rtl/io:549
  assign n5112 = ~has_pedal;
  // upstream/rtl/io:549
  assign n5113 = ~has_paddle;
  // upstream/rtl/io:549
  assign n5114 = n5113 & n5112;
  // upstream/rtl/io:552
  assign n5115 = ~analog_select;
  // upstream/rtl/io:552
  assign n5116 = n5115 ? paddle : pedal;
  // upstream/rtl/io:558
  assign n5117 = ~analog_player;
  // upstream/rtl/io:559
  assign n5118 = j1_tl | j1_tr;
  // upstream/rtl/io:559
  assign n5119 = n5118 | j1_a3;
  // upstream/rtl/io:563
  assign n5120 = paddle[7:4]; // extract
  // upstream/rtl/io:565
  assign n5121 = j1_tl | j1_tr;
  // upstream/rtl/io:565
  assign n5122 = n5121 | j1_a3;
  // upstream/rtl/io:569
  assign n5123 = paddle2[7:4]; // extract
  // upstream/rtl/io:558
  assign n5124 = {n5122, j2_tl, j2_tr, j2_a3, n5123};
  // upstream/rtl/io:558
  assign n5125 = {n5119, j1_tl, j1_tr, j1_a3, n5120};
  // upstream/rtl/io:558
  assign n5126 = n5117 ? n5125 : n5124;
  // upstream/rtl/io:572
  assign n5127 = ~analog_player;
  // upstream/rtl/io:573
  assign n5128 = paddle[7:4]; // extract
  // upstream/rtl/io:574
  assign n5129 = paddle[3:0]; // extract
  // upstream/rtl/io:576
  assign n5130 = paddle2[7:4]; // extract
  // upstream/rtl/io:577
  assign n5131 = paddle2[3:0]; // extract
  // upstream/rtl/io:572
  assign n5132 = {n5131, n5130};
  // upstream/rtl/io:572
  assign n5133 = {n5129, n5128};
  // upstream/rtl/io:572
  assign n5134 = n5127 ? n5133 : n5132;
  // upstream/rtl/io:557
  assign n5135 = analog_upper ? n5126 : n5134;
  // upstream/rtl/io:551
  assign n5136 = has_pedal ? n5116 : n5135;
  // upstream/rtl/io:549
  assign n5138 = n5114 ? 8'b11111111 : n5136;
  // upstream/rtl/io:580
  assign n5140 = a == 8'b11111001;
  // upstream/rtl/io:580
  assign n5141 = n5140 & systeme;
  // upstream/rtl/io:582
  assign n5143 = a == 8'b11111010;
  // upstream/rtl/io:582
  assign n5144 = n5143 & systeme;
  // upstream/rtl/io:584
  assign n5146 = a == 8'b11111011;
  // upstream/rtl/io:584
  assign n5147 = n5146 & systeme;
  // upstream/rtl/io:586
  assign n5148 = sk1100_active & sg_mode;
  // upstream/rtl/io:586
  assign n5149 = a[7:5]; // extract
  // upstream/rtl/io:586
  assign n5151 = n5149 == 3'b110;
  // upstream/rtl/io:586
  assign n5152 = n5151 & n5148;
  // upstream/rtl/io:587
  assign n5153 = a[1:0]; // extract
  // upstream/rtl/io:588
  assign n5155 = n5153 == 2'b00;
  // upstream/rtl/io:590
  assign n5158 = n5153 == 2'b01;
  // upstream/rtl/io:593
  assign n5160 = n5153 == 2'b10;
  // upstream/rtl/io:587
  assign n5161 = {n5160, n5158, n5155};
  // upstream/rtl/io:134
  assign n5162 = sk1100_port_a[3:0]; // extract
  // upstream/rtl/io:133
  assign n5163 = sk1100_port_c[3:0]; // extract
  // upstream/rtl/io:587
  always @*
    case (n5161)
      3'b100: n5165 = n5163;
      3'b010: n5165 = sk1100_port_b;
      3'b001: n5165 = n5162;
      default: n5165 = 4'b1111;
    endcase
  // upstream/rtl/io:134
  assign n5166 = sk1100_port_a[7:4]; // extract
  // upstream/rtl/io:133
  assign n5167 = sk1100_port_c[7:4]; // extract
  // upstream/rtl/io:587
  always @*
    case (n5161)
      3'b100: n5169 = n5167;
      3'b010: n5169 = 4'b0111;
      3'b001: n5169 = n5166;
      default: n5169 = 4'b1111;
    endcase
  // upstream/rtl/io:598
  assign n5170 = ~sk1100_active;
  // upstream/rtl/io:598
  assign n5171 = n5170 & sg_mode;
  // upstream/rtl/io:598
  assign n5173 = a == 8'b11011110;
  // upstream/rtl/io:598
  assign n5175 = a == 8'b11011111;
  // upstream/rtl/io:598
  assign n5176 = n5173 | n5175;
  // upstream/rtl/io:598
  assign n5177 = n5176 & n5171;
  // upstream/rtl/io:600
  assign n5178 = a[0]; // extract
  // upstream/rtl/io:600
  assign n5179 = ~n5178;
  // upstream/rtl/io:604
  assign n5180 = ctrl[0]; // extract
  // upstream/rtl/io:604
  assign n5181 = ~n5180;
  // upstream/rtl/io:604
  assign n5182 = ~region;
  // upstream/rtl/io:604
  assign n5183 = n5182 & n5181;
  // upstream/rtl/io:604
  assign n5184 = ~gg;
  // upstream/rtl/io:604
  assign n5185 = n5184 & n5183;
  // upstream/rtl/io:605
  assign n5186 = ctrl[4]; // extract
  // upstream/rtl/io:604
  assign n5187 = n5185 ? n5186 : j1_tr;
  // upstream/rtl/io:616
  assign n5188 = ctrl[3]; // extract
  // upstream/rtl/io:616
  assign n5189 = ~n5188;
  // upstream/rtl/io:616
  assign n5190 = ~region;
  // upstream/rtl/io:616
  assign n5191 = n5190 & n5189;
  // upstream/rtl/io:616
  assign n5192 = ~gg;
  // upstream/rtl/io:616
  assign n5193 = n5192 & n5191;
  // upstream/rtl/io:617
  assign n5194 = ctrl[7]; // extract
  // upstream/rtl/io:616
  assign n5195 = n5193 ? n5194 : j2_th;
  // upstream/rtl/io:622
  assign n5196 = ctrl[1]; // extract
  // upstream/rtl/io:622
  assign n5197 = ~n5196;
  // upstream/rtl/io:622
  assign n5198 = ~region;
  // upstream/rtl/io:622
  assign n5199 = n5198 & n5197;
  // upstream/rtl/io:622
  assign n5200 = ~gg;
  // upstream/rtl/io:622
  assign n5201 = n5200 & n5199;
  // upstream/rtl/io:623
  assign n5202 = ctrl[5]; // extract
  // upstream/rtl/io:622
  assign n5203 = n5201 ? n5202 : j1_th;
  // upstream/rtl/io:632
  assign n5205 = ~soft_reset;
  // upstream/rtl/io:634
  assign n5206 = ctrl[2]; // extract
  // upstream/rtl/io:634
  assign n5207 = ~n5206;
  // upstream/rtl/io:634
  assign n5208 = ~gg;
  // upstream/rtl/io:634
  assign n5209 = n5208 & n5207;
  // upstream/rtl/io:635
  assign n5210 = ctrl[6]; // extract
  // upstream/rtl/io:634
  assign n5211 = n5209 ? n5210 : j2_tr;
  // upstream/rtl/io:600
  assign n5212 = {n5195, n5203, 1'b1, n5205, n5211, j2_tl, j2_right, j2_left};
  // upstream/rtl/io:600
  assign n5213 = {j2_down, j2_up, n5187, j1_tl, j1_right, j1_left, j1_down, j1_up};
  // upstream/rtl/io:600
  assign n5214 = n5179 ? n5213 : n5212;
  // upstream/rtl/io:598
  assign n5216 = n5177 ? 8'b11111111 : n5214;
  // upstream/rtl/io:586
  assign n5217 = {n5169, n5165};
  // upstream/rtl/io:586
  assign n5218 = n5152 ? n5217 : n5216;
  // upstream/rtl/io:584
  assign n5220 = n5147 ? 8'b11111111 : n5218;
  // upstream/rtl/io:582
  assign n5222 = n5144 ? 8'b00000000 : n5220;
  // upstream/rtl/io:580
  assign n5224 = n5141 ? 8'b11111111 : n5222;
  // upstream/rtl/io:548
  assign n5225 = n5111 ? n5138 : n5224;
  // upstream/rtl/io:546
  assign n5226 = n5108 ? f3 : n5225;
  // upstream/rtl/io:544
  assign n5227 = n5105 ? f2 : n5226;
  // upstream/rtl/io:531
  assign n5228 = n5097 ? n5102 : n5227;
  // upstream/rtl/io:518
  assign n5229 = n5089 ? n5094 : n5228;
  // upstream/rtl/io:509
  assign n5230 = {n5074, n5077, 1'b1, n5082, n5083, n5084, n5085, n5086};
  // upstream/rtl/io:509
  assign n5231 = n5069 ? n5230 : n5229;
  // upstream/rtl/io:485
  assign n5232 = {n5066, n5058};
  // upstream/rtl/io:485
  assign n5233 = n5023 ? n5232 : n5231;
  // upstream/rtl/io:483
  assign n5234 = n5021 ? evolution_regcd : n5233;
  // upstream/rtl/io:481
  assign n5235 = n5018 ? evolution_reg8f : n5234;
  // upstream/rtl/io:479
  assign n5236 = n5015 ? evolution_reg8e : n5235;
  // upstream/rtl/io:477
  assign n5237 = n5012 ? evolution_reg8d : n5236;
  // upstream/rtl/io:475
  assign n5238 = n5009 ? evolution_reg8c : n5237;
  // upstream/rtl/io:473
  assign n5239 = n5006 ? evolution_reg88 : n5238;
  // upstream/rtl/io:471
  assign n5240 = n5003 ? evolution_reg63 : n5239;
  // upstream/rtl/io:469
  assign n5241 = n5000 ? evolution_bank62 : n5240;
  // upstream/rtl/io:467
  assign n5242 = n4997 ? evolution_bank61 : n5241;
  // upstream/rtl/io:645
  assign n5244 = ctrl[0]; // extract
  // upstream/rtl/io:645
  assign n5245 = ctrl[4]; // extract
  // upstream/rtl/io:645
  assign n5246 = n5244 | n5245;
  // upstream/rtl/io:645
  assign n5247 = n5246 | region;
  // upstream/rtl/io:646
  assign n5248 = ctrl[1]; // extract
  // upstream/rtl/io:646
  assign n5249 = ctrl[5]; // extract
  // upstream/rtl/io:646
  assign n5250 = n5248 | n5249;
  // upstream/rtl/io:646
  assign n5251 = n5250 | region;
  // upstream/rtl/io:647
  assign n5252 = ctrl[2]; // extract
  // upstream/rtl/io:647
  assign n5253 = ctrl[6]; // extract
  // upstream/rtl/io:647
  assign n5254 = n5252 | n5253;
  // upstream/rtl/io:647
  assign n5255 = n5254 | region;
  // upstream/rtl/io:648
  assign n5256 = ctrl[3]; // extract
  // upstream/rtl/io:648
  assign n5257 = ctrl[7]; // extract
  // upstream/rtl/io:648
  assign n5258 = n5256 | n5257;
  // upstream/rtl/io:648
  assign n5259 = n5258 | region;
  // upstream/rtl/io:649
  assign n5260 = ~j1_th_dir;
  // upstream/rtl/io:649
  assign n5261 = ctrl[1]; // extract
  // upstream/rtl/io:649
  assign n5262 = n5260 & n5261;
  // upstream/rtl/io:649
  assign n5263 = ctrl[1]; // extract
  // upstream/rtl/io:649
  assign n5264 = ~j1_th;
  // upstream/rtl/io:649
  assign n5265 = n5263 & n5264;
  // upstream/rtl/io:649
  assign n5266 = n5262 | n5265;
  // upstream/rtl/io:650
  assign n5267 = ~j2_th_dir;
  // upstream/rtl/io:650
  assign n5268 = ctrl[3]; // extract
  // upstream/rtl/io:650
  assign n5269 = n5267 & n5268;
  // upstream/rtl/io:649
  assign n5270 = n5266 | n5269;
  // upstream/rtl/io:650
  assign n5271 = ctrl[3]; // extract
  // upstream/rtl/io:650
  assign n5272 = ~j2_th;
  // upstream/rtl/io:650
  assign n5273 = n5271 & n5272;
  // upstream/rtl/io:650
  assign n5274 = n5270 | n5273;
  // upstream/rtl/io:651
  assign n5275 = ctrl[1]; // extract
  // upstream/rtl/io:652
  assign n5276 = ctrl[3]; // extract
  // upstream/rtl/io:103
  assign n5286 = {n4245, n4244, n4234, n4236};
  // upstream/rtl/io:104
  assign n5287 = {n4239, n4238, n4240};
  // upstream/rtl/io:105
  assign n5288 = {n4297, n4290, n4283, n4276, n4269, n4262, n4255};
  // upstream/rtl/io:68
  assign n5289 = {n4369, n4360, n4351, n4342, n4333, n4324, n4315};
  // upstream/rtl/io:76
  assign n5290 = {1'b0, psg_enables, vdp_enables, analog_upper, analog_player, analog_select, sk1100_port_c, sc_multicart_latch, ctrl};
  // upstream/rtl/io:464
  assign n5291 = n4994 ? n5242 : n5292;
  // upstream/rtl/io:464
  always @(posedge clk)
    n5292 <= n5291;
  // upstream/rtl/io:464
  always @(posedge clk)
    n5293 <= n5274;
  // upstream/rtl/io:15
  assign n5294 = ~n4402;
  // upstream/rtl/io:243
  assign n5295 = n5294 ? n4876 : n5296;
  // upstream/rtl/io:243
  always @(posedge clk)
    n5296 <= n5295;
  // upstream/rtl/io:16
  assign n5297 = ~n4402;
  // upstream/rtl/io:243
  assign n5298 = n5297 ? n4877 : n5299;
  // upstream/rtl/io:243
  always @(posedge clk)
    n5299 <= n5298;
  // upstream/rtl/io:17
  assign n5300 = ~n4402;
  // upstream/rtl/io:243
  assign n5301 = n5300 ? n4878 : n5302;
  // upstream/rtl/io:243
  always @(posedge clk)
    n5302 <= n5301;
  // upstream/rtl/io:18
  assign n5303 = ~n4402;
  // upstream/rtl/io:243
  assign n5304 = n5303 ? n4879 : n5305;
  // upstream/rtl/io:243
  always @(posedge clk)
    n5305 <= n5304;
  // upstream/rtl/io:464
  always @(posedge clk)
    n5306 <= n5247;
  // upstream/rtl/io:464
  always @(posedge clk)
    n5307 <= n5251;
  // upstream/rtl/io:464
  always @(posedge clk)
    n5308 <= n5255;
  // upstream/rtl/io:464
  always @(posedge clk)
    n5309 <= n5259;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5310 <= 8'b11111111;
    else
      n5310 <= n4886;
  // upstream/rtl/io:243
  assign n5311 = n4837 ? n4704 : gg_ddr;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5312 <= 8'b11111111;
    else
      n5312 <= n5311;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5313 <= 8'b00000000;
    else
      n5313 <= n4721;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5314 <= 8'b11111111;
    else
      n5314 <= n4582;
  // upstream/rtl/io:243
  assign n5315 = n4839 ? n4706 : gg_pdr;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5316 <= 8'b01111111;
    else
      n5316 <= n5315;
  // upstream/rtl/io:243
  assign n5317 = n4840 ? n4707 : gg_sctrl;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5318 <= 5'b00000;
    else
      n5318 <= n5317;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5319 <= 1'b1;
    else
      n5319 <= n4724;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5320 <= 1'b0;
    else
      n5320 <= n4725;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5321 <= 10'b1111111111;
    else
      n5321 <= n4726;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5322 <= 14'b00000000000000;
    else
      n5322 <= n4727;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5323 <= 4'b0000;
    else
      n5323 <= n4728;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5324 <= 1'b0;
    else
      n5324 <= n4729;
  // upstream/rtl/io:243
  assign n5325 = n4847 ? n4714 : gg_tx_pending_data;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5326 <= 8'b00000000;
    else
      n5326 <= n5325;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5327 <= 3'b111;
    else
      n5327 <= n4593;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5328 <= 3'b111;
    else
      n5328 <= n4595;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5329 <= 1'b1;
    else
      n5329 <= n4597;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5330 <= 2'b00;
    else
      n5330 <= n4731;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5331 <= 14'b00000000000000;
    else
      n5331 <= n4600;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5332 <= 3'b000;
    else
      n5332 <= n4601;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5333 <= 8'b11111111;
    else
      n5333 <= n4602;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5334 <= 1'b0;
    else
      n5334 <= n4732;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5335 <= 1'b0;
    else
      n5335 <= n4733;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5336 <= 1'b0;
    else
      n5336 <= n4734;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5337 <= 1'b0;
    else
      n5337 <= n4735;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5338 <= 1'b0;
    else
      n5338 <= n4870;
  // upstream/rtl/io:464
  always @(posedge clk)
    n5339 <= n5275;
  initial
    n5339 = 1'b0;
  // upstream/rtl/io:464
  always @(posedge clk)
    n5340 <= n5276;
  initial
    n5340 = 1'b0;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5341 <= 8'b11111111;
    else
      n5341 <= n4887;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5342 <= 8'b11111111;
    else
      n5342 <= n4888;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5343 <= 1'b0;
    else
      n5343 <= n4889;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5344 <= 1'b0;
    else
      n5344 <= n4890;
  // upstream/rtl/io:243
  always @(posedge clk or posedge n4402)
    if (n4402)
      n5345 <= 1'b0;
    else
      n5345 <= n4891;
  // upstream/rtl/io:419
  assign n5346 = n4783[2]; // extract
  // upstream/rtl/io:419
  assign n5347 = ~n5346;
  // upstream/rtl/io:419
  assign n5348 = n4783[1]; // extract
  // upstream/rtl/io:419
  assign n5349 = ~n5348;
  // upstream/rtl/io:419
  assign n5350 = n5347 & n5349;
  // upstream/rtl/io:419
  assign n5351 = n5347 & n5348;
  // upstream/rtl/io:419
  assign n5352 = n5346 & n5349;
  // upstream/rtl/io:419
  assign n5353 = n5346 & n5348;
  // upstream/rtl/io:419
  assign n5354 = n4783[0]; // extract
  // upstream/rtl/io:419
  assign n5355 = ~n5354;
  // upstream/rtl/io:419
  assign n5356 = n5350 & n5355;
  // upstream/rtl/io:419
  assign n5357 = n5350 & n5354;
  // upstream/rtl/io:419
  assign n5358 = n5351 & n5355;
  // upstream/rtl/io:419
  assign n5359 = n5351 & n5354;
  // upstream/rtl/io:419
  assign n5360 = n5352 & n5355;
  // upstream/rtl/io:419
  assign n5361 = n5352 & n5354;
  // upstream/rtl/io:419
  assign n5362 = n5353 & n5355;
  // upstream/rtl/io:419
  assign n5363 = n5353 & n5354;
  // upstream/rtl/io:419
  assign n5364 = sk1100_port_c[0]; // extract
  // upstream/rtl/io:419
  assign n5365 = n5356 ? n4786 : n5364;
  // upstream/rtl/io:419
  assign n5366 = sk1100_port_c[1]; // extract
  // upstream/rtl/io:419
  assign n5367 = n5357 ? n4786 : n5366;
  // upstream/rtl/io:419
  assign n5368 = sk1100_port_c[2]; // extract
  // upstream/rtl/io:419
  assign n5369 = n5358 ? n4786 : n5368;
  // upstream/rtl/io:419
  assign n5370 = sk1100_port_c[3]; // extract
  // upstream/rtl/io:419
  assign n5371 = n5359 ? n4786 : n5370;
  // upstream/rtl/io:419
  assign n5372 = sk1100_port_c[4]; // extract
  // upstream/rtl/io:419
  assign n5373 = n5360 ? n4786 : n5372;
  // upstream/rtl/io:419
  assign n5374 = sk1100_port_c[5]; // extract
  // upstream/rtl/io:419
  assign n5375 = n5361 ? n4786 : n5374;
  // upstream/rtl/io:419
  assign n5376 = sk1100_port_c[6]; // extract
  // upstream/rtl/io:419
  assign n5377 = n5362 ? n4786 : n5376;
  // upstream/rtl/io:419
  assign n5378 = sk1100_port_c[7]; // extract
  // upstream/rtl/io:419
  assign n5379 = n5363 ? n4786 : n5378;
  // upstream/rtl/io:419
  assign n5380 = {n5379, n5377, n5375, n5373, n5371, n5369, n5367, n5365};
endmodule
