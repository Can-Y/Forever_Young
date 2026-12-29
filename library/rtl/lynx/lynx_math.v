// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_math
  (input  clk,
   input  ce,
   input  reset,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_sprsys;
  wire [7:0] reg_mathd;
  wire [7:0] reg_mathc;
  wire [7:0] reg_mathb;
  wire [7:0] reg_matha;
  wire [7:0] reg_mathp;
  wire [7:0] reg_mathn;
  wire [7:0] reg_mathh;
  wire [7:0] reg_mathg;
  wire [7:0] reg_mathf;
  wire [7:0] reg_mathe;
  wire [7:0] reg_mathm;
  wire [7:0] reg_mathl;
  wire [7:0] reg_mathk;
  wire [7:0] reg_mathj;
  wire [7:0] reg_sprsys_back;
  wire [7:0] reg_mathd_back;
  wire [7:0] reg_mathc_back;
  wire [7:0] reg_mathb_back;
  wire [7:0] reg_matha_back;
  wire [7:0] reg_mathp_back;
  wire [7:0] reg_mathn_back;
  wire [7:0] reg_mathh_back;
  wire [7:0] reg_mathg_back;
  wire [7:0] reg_mathf_back;
  wire [7:0] reg_mathe_back;
  wire [7:0] reg_mathm_back;
  wire [7:0] reg_mathl_back;
  wire [7:0] reg_mathk_back;
  wire [7:0] reg_mathj_back;
  wire reg_mathd_written;
  wire reg_mathc_written;
  wire reg_mathb_written;
  wire reg_matha_written;
  wire reg_mathp_written;
  wire reg_mathn_written;
  wire reg_mathh_written;
  wire reg_mathg_written;
  wire reg_mathf_written;
  wire reg_mathe_written;
  wire reg_mathm_written;
  wire reg_mathl_written;
  wire reg_mathk_written;
  wire reg_mathj_written;
  wire [119:0] reg_wired_or;
  wire sprsys_signedmath;
  wire sprsys_accumulate;
  wire start_convert;
  wire convert_ab;
  wire start_mul;
  wire start_accu;
  wire start_div;
  wire div_working;
  wire mathworking;
  wire mathwarning;
  wire mathcarry;
  wire sign_ab;
  wire sign_cd;
  wire [31:0] mulresult;
  wire divnew;
  wire done;
  wire [31:0] dividend;
  wire [31:0] divisor;
  wire [31:0] quotient;
  wire [31:0] remainder;
  wire [32:0] dividend_u;
  wire [32:0] divisor_u;
  wire [32:0] quotient_u;
  wire [32:0] akku;
  wire [5:0] qpointer;
  wire done_buffer;
  wire [127:0] ss_wired_or;
  wire [63:0] ss_math1;
  wire [55:0] ss_math2;
  wire [63:0] ss_math1_back;
  wire [55:0] ss_math2_back;
  wire [63:0] \iss_math1.bus_dout ;
  wire [63:0] \iss_math2.bus_dout ;
  wire [7:0] \ireg_sprsys.bus_dout ;
  wire \ireg_sprsys.written ;
  wire [7:0] \ireg_mathd.bus_dout ;
  wire [7:0] \ireg_mathc.bus_dout ;
  wire [7:0] \ireg_mathb.bus_dout ;
  wire [7:0] \ireg_matha.bus_dout ;
  wire [7:0] \ireg_mathp.bus_dout ;
  wire [7:0] \ireg_mathn.bus_dout ;
  wire [7:0] \ireg_mathh.bus_dout ;
  wire [7:0] \ireg_mathg.bus_dout ;
  wire [7:0] \ireg_mathf.bus_dout ;
  wire [7:0] \ireg_mathe.bus_dout ;
  wire [7:0] \ireg_mathm.bus_dout ;
  wire [7:0] \ireg_mathl.bus_dout ;
  wire [7:0] \ireg_mathk.bus_dout ;
  wire [7:0] \ireg_mathj.bus_dout ;
  wire [7:0] n4062;
  wire [7:0] n4063;
  wire [7:0] n4064;
  wire [7:0] n4065;
  wire [7:0] n4066;
  wire [7:0] n4067;
  wire [7:0] n4068;
  wire [7:0] n4069;
  wire [7:0] n4070;
  wire [7:0] n4071;
  wire [7:0] n4072;
  wire [7:0] n4073;
  wire [7:0] n4074;
  wire [7:0] n4075;
  wire [7:0] n4076;
  wire [7:0] n4077;
  wire [7:0] n4078;
  wire [7:0] n4079;
  wire [7:0] n4080;
  wire [7:0] n4081;
  wire [7:0] n4082;
  wire [7:0] n4083;
  wire [7:0] n4084;
  wire [7:0] n4085;
  wire [7:0] n4086;
  wire [7:0] n4087;
  wire [7:0] n4088;
  wire [7:0] n4089;
  wire [7:0] n4090;
  wire [63:0] n4095;
  wire [63:0] n4096;
  wire [63:0] n4097;
  wire [1:0] n4101;
  wire [2:0] n4102;
  wire [7:0] n4104;
  wire n4105;
  wire n4106;
  wire [7:0] n4121;
  wire [7:0] n4122;
  wire [7:0] n4123;
  wire [7:0] n4124;
  wire [7:0] n4125;
  wire [7:0] n4126;
  wire [7:0] n4127;
  wire [7:0] n4128;
  wire [7:0] n4129;
  wire [7:0] n4130;
  wire [7:0] n4131;
  wire [7:0] n4132;
  wire [7:0] n4133;
  wire [7:0] n4134;
  wire n4135;
  wire n4136;
  wire n4137;
  wire n4138;
  wire n4139;
  wire n4140;
  wire n4141;
  wire n4142;
  wire [7:0] n4143;
  wire [7:0] n4144;
  wire [7:0] n4145;
  wire [7:0] n4146;
  wire [7:0] n4147;
  wire [7:0] n4148;
  wire [7:0] n4149;
  wire [7:0] n4150;
  wire [7:0] n4151;
  wire [7:0] n4152;
  wire [7:0] n4153;
  wire [7:0] n4154;
  wire [7:0] n4155;
  wire [7:0] n4156;
  wire [7:0] n4158;
  wire n4161;
  wire n4164;
  wire n4166;
  wire n4168;
  wire [7:0] n4170;
  wire n4172;
  wire n4174;
  wire n4176;
  wire [7:0] n4178;
  wire [7:0] n4180;
  wire [7:0] n4182;
  wire n4184;
  wire [7:0] n4186;
  wire n4188;
  wire [7:0] n4190;
  wire [15:0] n4191;
  wire [15:0] n4192;
  wire [15:0] n4193;
  wire [23:0] n4194;
  wire [31:0] n4195;
  wire [15:0] n4196;
  wire [23:0] n4197;
  wire [31:0] n4198;
  wire [15:0] n4199;
  wire [15:0] n4200;
  wire [15:0] n4202;
  wire n4203;
  wire [15:0] n4204;
  wire [15:0] n4206;
  wire [7:0] n4207;
  wire [7:0] n4208;
  wire [7:0] n4209;
  wire [7:0] n4210;
  wire [7:0] n4211;
  wire [7:0] n4212;
  wire [7:0] n4213;
  wire [7:0] n4214;
  wire [7:0] n4215;
  wire [7:0] n4216;
  wire n4217;
  wire n4218;
  wire n4221;
  wire n4224;
  wire n4225;
  wire n4226;
  wire n4227;
  wire n4228;
  wire n4229;
  wire n4230;
  wire n4231;
  wire n4235;
  wire n4236;
  wire n4237;
  wire n4238;
  wire n4239;
  wire n4240;
  wire n4244;
  wire n4245;
  wire [31:0] n4246;
  wire [31:0] n4247;
  wire [31:0] n4248;
  wire n4249;
  wire n4250;
  wire [31:0] n4251;
  wire [31:0] n4253;
  wire [31:0] n4254;
  wire [7:0] n4255;
  wire [7:0] n4256;
  wire [7:0] n4257;
  wire [7:0] n4258;
  wire n4260;
  wire [31:0] n4261;
  wire [7:0] n4262;
  wire [7:0] n4263;
  wire [7:0] n4264;
  wire [7:0] n4265;
  wire n4267;
  wire n4268;
  wire n4269;
  wire [31:0] n4271;
  wire [7:0] n4272;
  wire [7:0] n4273;
  wire [7:0] n4274;
  wire [7:0] n4275;
  wire [7:0] n4276;
  wire [7:0] n4277;
  wire [7:0] n4278;
  wire [7:0] n4279;
  wire n4281;
  wire n4283;
  wire n4284;
  wire [31:0] n4286;
  wire n4288;
  wire [7:0] n4290;
  wire [7:0] n4292;
  wire [7:0] n4294;
  wire [7:0] n4296;
  wire [7:0] n4298;
  wire [7:0] n4300;
  wire [7:0] n4302;
  wire [7:0] n4304;
  wire n4306;
  wire n4309;
  wire [7:0] n4310;
  wire [7:0] n4311;
  wire [7:0] n4312;
  wire [7:0] n4313;
  wire [7:0] n4314;
  wire [7:0] n4315;
  wire [7:0] n4316;
  wire [7:0] n4317;
  wire n4319;
  wire n4321;
  wire n4322;
  wire n4324;
  wire [31:0] n4325;
  wire [31:0] n4326;
  wire [7:0] n4327;
  wire [7:0] n4328;
  wire [7:0] n4329;
  wire [7:0] n4330;
  wire [7:0] n4331;
  wire [7:0] n4332;
  wire [7:0] n4333;
  wire [7:0] n4334;
  wire [7:0] n4335;
  wire [7:0] n4336;
  wire [7:0] n4337;
  wire [7:0] n4338;
  wire [7:0] n4339;
  wire [7:0] n4340;
  wire [7:0] n4341;
  wire [7:0] n4342;
  wire n4344;
  wire [7:0] n4345;
  wire [7:0] n4346;
  wire [7:0] n4347;
  wire [7:0] n4348;
  wire n4349;
  wire [7:0] n4350;
  wire [7:0] n4351;
  wire [7:0] n4352;
  wire [7:0] n4353;
  wire [7:0] n4354;
  wire [7:0] n4355;
  wire [7:0] n4356;
  wire [7:0] n4357;
  wire [7:0] n4358;
  wire n4359;
  wire n4360;
  wire n4361;
  wire n4362;
  wire n4363;
  wire n4364;
  wire n4365;
  wire n4366;
  wire n4367;
  wire n4368;
  wire n4370;
  wire n4371;
  wire n4372;
  wire [7:0] n4383;
  wire [7:0] n4384;
  wire [7:0] n4385;
  wire [7:0] n4386;
  wire [7:0] n4387;
  wire [7:0] n4388;
  wire [7:0] n4389;
  wire [7:0] n4390;
  wire [7:0] n4391;
  wire [7:0] n4392;
  wire [7:0] n4393;
  wire [7:0] n4394;
  wire [7:0] n4395;
  wire [7:0] n4396;
  wire n4397;
  wire n4398;
  wire n4399;
  wire n4400;
  wire n4401;
  wire n4403;
  wire n4404;
  wire n4405;
  wire n4406;
  wire [31:0] n4407;
  wire n4409;
  wire [31:0] n4411;
  wire [31:0] n4412;
  wire [5:0] n4461_xpointer;
  wire [5:0] n4461_qpointernew;
  wire [32:0] n4461_akkunew;
  wire n4461_rdy_i;
  wire n4471;
  wire [32:0] n4473;
  wire [32:0] n4475;
  wire n4476;
  wire [32:0] n4477;
  wire n4478;
  wire n4479;
  wire [32:0] n4481;
  wire [32:0] n4483;
  wire [32:0] n4484;
  wire n4487;
  wire [31:0] n4488;
  wire n4490;
  wire [31:0] n4491;
  wire [31:0] n4493;
  wire [5:0] n4494;
  wire [5:0] n4498;
  wire n4499;
  wire [31:0] n4500;
  wire [31:0] n4501;
  wire n4503;
  wire [31:0] n4504;
  wire [31:0] n4506;
  wire [5:0] n4507;
  wire n4509;
  wire [5:0] n4510;
  wire n4512;
  wire n4519;
  wire n4520;
  wire [5:0] n4521;
  wire [32:0] n4522;
  wire [32:0] n4523;
  wire n4524;
  wire n4530;
  wire [5:0] n4532;
  wire [5:0] n4534;
  wire [32:0] n4536;
  wire n4538;
  wire [31:0] n4541;
  wire [31:0] n4542;
  wire [119:0] n4562;
  wire [127:0] n4563;
  wire [63:0] n4564;
  wire [55:0] n4565;
  reg [7:0] n4566;
  reg [7:0] n4567;
  reg [7:0] n4568;
  reg [7:0] n4569;
  reg [7:0] n4570;
  reg [7:0] n4571;
  reg [7:0] n4572;
  reg [7:0] n4573;
  reg [7:0] n4574;
  reg [7:0] n4575;
  reg [7:0] n4576;
  reg [7:0] n4577;
  reg [7:0] n4578;
  reg [7:0] n4579;
  reg n4580;
  reg n4581;
  reg n4582;
  reg n4583;
  reg n4584;
  reg n4585;
  reg n4586;
  reg n4587;
  reg n4588;
  reg [31:0] n4589;
  reg n4590;
  wire n4591;
  reg n4592;
  reg [31:0] n4593;
  reg [31:0] n4594;
  wire [31:0] n4595;
  reg [31:0] n4596;
  wire [31:0] n4597;
  reg [31:0] n4598;
  wire [32:0] n4599;
  reg [32:0] n4600;
  wire [32:0] n4601;
  reg [32:0] n4602;
  wire n4603;
  wire n4604;
  reg [32:0] n4606;
  reg [32:0] n4607;
  reg [5:0] n4608;
  reg n4609;
  reg [5:0] n4610;
  reg [5:0] n4611;
  reg [32:0] n4612;
  reg n4613;
  wire [63:0] n4615;
  wire n4616;
  wire n4617;
  wire n4618;
  wire n4619;
  wire n4620;
  wire n4621;
  wire n4622;
  wire n4623;
  wire n4624;
  wire n4625;
  wire n4626;
  wire n4627;
  wire n4628;
  wire n4629;
  wire n4630;
  wire n4631;
  wire n4632;
  wire n4633;
  wire n4634;
  wire n4635;
  wire n4636;
  wire n4637;
  wire n4638;
  wire n4639;
  wire n4640;
  wire n4641;
  wire n4642;
  wire n4643;
  wire n4644;
  wire n4645;
  wire n4646;
  wire n4647;
  wire n4648;
  wire n4649;
  wire n4650;
  wire n4651;
  wire n4652;
  wire n4653;
  wire n4654;
  wire n4655;
  wire n4656;
  wire n4657;
  wire n4658;
  wire n4659;
  wire n4660;
  wire n4661;
  wire n4662;
  wire n4663;
  wire n4664;
  wire n4665;
  wire n4666;
  wire n4667;
  wire n4668;
  wire n4669;
  wire n4670;
  wire n4671;
  wire n4672;
  wire n4673;
  wire n4674;
  wire n4675;
  wire n4676;
  wire n4677;
  wire n4678;
  wire n4679;
  wire n4680;
  wire n4681;
  wire n4682;
  wire n4683;
  wire n4684;
  wire n4685;
  wire n4686;
  wire n4687;
  wire n4688;
  wire n4689;
  wire n4690;
  wire n4691;
  wire n4692;
  wire n4693;
  wire n4694;
  wire n4695;
  wire n4696;
  wire n4697;
  wire n4698;
  wire n4699;
  wire n4700;
  wire n4701;
  wire n4702;
  wire n4703;
  wire n4704;
  wire n4705;
  wire n4706;
  wire n4707;
  wire n4708;
  wire n4709;
  wire n4710;
  wire n4711;
  wire n4712;
  wire n4713;
  wire n4714;
  wire n4715;
  wire n4716;
  wire n4717;
  wire n4718;
  wire n4719;
  wire n4720;
  wire n4721;
  wire n4722;
  wire n4723;
  wire n4724;
  wire n4725;
  wire n4726;
  wire n4727;
  wire n4728;
  wire n4729;
  wire n4730;
  wire n4731;
  wire n4732;
  wire n4733;
  wire n4734;
  wire n4735;
  wire n4736;
  wire n4737;
  wire n4738;
  wire n4739;
  wire n4740;
  wire n4741;
  wire n4742;
  wire n4743;
  wire n4744;
  wire n4745;
  wire n4746;
  wire n4747;
  wire n4748;
  wire n4749;
  wire n4750;
  wire n4751;
  wire n4752;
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
  wire n4764;
  wire n4765;
  wire n4766;
  wire n4767;
  wire n4768;
  wire n4769;
  wire n4770;
  wire n4771;
  wire n4772;
  wire n4773;
  wire n4774;
  wire n4775;
  wire n4776;
  wire n4777;
  wire n4778;
  wire n4779;
  wire n4780;
  wire n4781;
  wire n4782;
  wire n4783;
  wire n4784;
  wire n4785;
  wire n4786;
  wire n4787;
  wire n4788;
  wire n4789;
  wire n4790;
  wire n4791;
  wire n4792;
  wire n4793;
  wire n4794;
  wire [32:0] n4795;
  assign regbus_dout = n4090; //(module output)
  assign ssbus_dout = n4097; //(module output)
  // math:51
  assign reg_sprsys_back = n4104;
  // math:52
  assign reg_mathd_back = n4566;
  // math:53
  assign reg_mathc_back = n4567;
  // math:54
  assign reg_mathb_back = n4568;
  // math:55
  assign reg_matha_back = n4569;
  // math:56
  assign reg_mathp_back = n4570;
  // math:57
  assign reg_mathn_back = n4571;
  // math:58
  assign reg_mathh_back = n4572;
  // math:59
  assign reg_mathg_back = n4573;
  // math:60
  assign reg_mathf_back = n4574;
  // math:61
  assign reg_mathe_back = n4575;
  // math:62
  assign reg_mathm_back = n4576;
  // math:63
  assign reg_mathl_back = n4577;
  // math:64
  assign reg_mathk_back = n4578;
  // math:65
  assign reg_mathj_back = n4579;
  // math:83
  assign reg_wired_or = n4562;
  // math:85
  assign sprsys_signedmath = n4105;
  // math:86
  assign sprsys_accumulate = n4106;
  // math:91
  assign start_convert = n4580;
  // math:92
  assign convert_ab = n4581;
  // math:93
  assign start_mul = n4582;
  // math:94
  assign start_accu = n4583;
  // math:95
  assign start_div = n4584;
  // math:96
  assign div_working = n4585;
  // math:98
  assign mathworking = 1'b0;
  // math:99
  assign mathwarning = n4586;
  // math:100
  assign mathcarry = 1'b0;
  // math:102
  assign sign_ab = n4587;
  // math:103
  assign sign_cd = n4588;
  // math:105
  assign mulresult = n4589;
  // math:110
  assign divnew = n4590;
  // math:111
  assign done = n4592;
  // math:112
  assign dividend = n4593;
  // math:113
  assign divisor = n4594;
  // math:114
  assign quotient = n4596;
  // math:115
  assign remainder = n4598;
  // math:117
  assign dividend_u = n4600;
  // math:118
  assign divisor_u = n4602;
  // math:119
  assign quotient_u = n4606;
  // math:120
  assign akku = n4607;
  // math:121
  assign qpointer = n4608;
  // math:122
  assign done_buffer = n4609;
  // math:126
  assign ss_wired_or = n4563;
  // math:130
  assign ss_math1_back = n4564;
  // math:131
  assign ss_math2_back = n4565;
  // math:136
  lynx_ereg_ss_0_a82cacfc2c iss_math1 (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_math1_back),
    .bus_dout(\iss_math1.bus_dout ),
    .dout(ss_math1));
  // math:137
  lynx_ereg_ss_0_8fc946b514 iss_math2 (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_math2_back),
    .bus_dout(\iss_math2.bus_dout ),
    .dout(ss_math2));
  // math:140
  lynx_ereg_0_6f7c37991e ireg_sprsys (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_sprsys_back),
    .bus_dout(\ireg_sprsys.bus_dout ),
    .dout(reg_sprsys),
    .written());
  // math:141
  lynx_ereg_0_6f97baeb49 ireg_mathd (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathd_back),
    .bus_dout(\ireg_mathd.bus_dout ),
    .dout(reg_mathd),
    .written(reg_mathd_written));
  // math:142
  lynx_ereg_0_0a83e3374e ireg_mathc (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathc_back),
    .bus_dout(\ireg_mathc.bus_dout ),
    .dout(reg_mathc),
    .written(reg_mathc_written));
  // math:143
  lynx_ereg_0_512e7ca7e6 ireg_mathb (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathb_back),
    .bus_dout(\ireg_mathb.bus_dout ),
    .dout(reg_mathb),
    .written(reg_mathb_written));
  // math:144
  lynx_ereg_0_4793361327 ireg_matha (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_matha_back),
    .bus_dout(\ireg_matha.bus_dout ),
    .dout(reg_matha),
    .written(reg_matha_written));
  // math:145
  lynx_ereg_0_f38ebb1b4c ireg_mathp (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathp_back),
    .bus_dout(\ireg_mathp.bus_dout ),
    .dout(reg_mathp),
    .written(reg_mathp_written));
  // math:146
  lynx_ereg_0_da2101713a ireg_mathn (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathn_back),
    .bus_dout(\ireg_mathn.bus_dout ),
    .dout(reg_mathn),
    .written(reg_mathn_written));
  // math:147
  lynx_ereg_0_4adb3fb901 ireg_mathh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathh_back),
    .bus_dout(\ireg_mathh.bus_dout ),
    .dout(reg_mathh),
    .written(reg_mathh_written));
  // math:148
  lynx_ereg_0_8215e3b55a ireg_mathg (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathg_back),
    .bus_dout(\ireg_mathg.bus_dout ),
    .dout(reg_mathg),
    .written(reg_mathg_written));
  // math:149
  lynx_ereg_0_925b4eb5eb ireg_mathf (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathf_back),
    .bus_dout(\ireg_mathf.bus_dout ),
    .dout(reg_mathf),
    .written(reg_mathf_written));
  // math:150
  lynx_ereg_0_6087056d6c ireg_mathe (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathe_back),
    .bus_dout(\ireg_mathe.bus_dout ),
    .dout(reg_mathe),
    .written(reg_mathe_written));
  // math:151
  lynx_ereg_0_50745d5aa4 ireg_mathm (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathm_back),
    .bus_dout(\ireg_mathm.bus_dout ),
    .dout(reg_mathm),
    .written(reg_mathm_written));
  // math:152
  lynx_ereg_0_4af4de8f0e ireg_mathl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathl_back),
    .bus_dout(\ireg_mathl.bus_dout ),
    .dout(reg_mathl),
    .written(reg_mathl_written));
  // math:153
  lynx_ereg_0_fea915db54 ireg_mathk (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathk_back),
    .bus_dout(\ireg_mathk.bus_dout ),
    .dout(reg_mathk),
    .written(reg_mathk_written));
  // math:154
  lynx_ereg_0_d4519e81cf ireg_mathj (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_mathj_back),
    .bus_dout(\ireg_mathj.bus_dout ),
    .dout(reg_mathj),
    .written(reg_mathj_written));
  // math:159
  assign n4062 = reg_wired_or[119:112];
  // math:161
  assign n4063 = reg_wired_or[111:104];
  // math:161
  assign n4064 = n4062 | n4063;
  // math:161
  assign n4065 = reg_wired_or[103:96];
  // math:161
  assign n4066 = n4064 | n4065;
  // math:161
  assign n4067 = reg_wired_or[95:88];
  // math:161
  assign n4068 = n4066 | n4067;
  // math:161
  assign n4069 = reg_wired_or[87:80];
  // math:161
  assign n4070 = n4068 | n4069;
  // math:161
  assign n4071 = reg_wired_or[79:72];
  // math:161
  assign n4072 = n4070 | n4071;
  // math:161
  assign n4073 = reg_wired_or[71:64];
  // math:161
  assign n4074 = n4072 | n4073;
  // math:161
  assign n4075 = reg_wired_or[63:56];
  // math:161
  assign n4076 = n4074 | n4075;
  // math:161
  assign n4077 = reg_wired_or[55:48];
  // math:161
  assign n4078 = n4076 | n4077;
  // math:161
  assign n4079 = reg_wired_or[47:40];
  // math:161
  assign n4080 = n4078 | n4079;
  // math:161
  assign n4081 = reg_wired_or[39:32];
  // math:161
  assign n4082 = n4080 | n4081;
  // math:161
  assign n4083 = reg_wired_or[31:24];
  // math:161
  assign n4084 = n4082 | n4083;
  // math:161
  assign n4085 = reg_wired_or[23:16];
  // math:161
  assign n4086 = n4084 | n4085;
  // math:161
  assign n4087 = reg_wired_or[15:8];
  // math:161
  assign n4088 = n4086 | n4087;
  // math:161
  assign n4089 = reg_wired_or[7:0];
  // math:161
  assign n4090 = n4088 | n4089;
  // math:169
  assign n4095 = ss_wired_or[127:64];
  // math:171
  assign n4096 = ss_wired_or[63:0];
  // math:171
  assign n4097 = n4095 | n4096;
  // math:179
  assign n4101 = {mathworking, mathwarning};
  // math:179
  assign n4102 = {n4101, mathcarry};
  // math:179
  assign n4104 = {n4102, 5'b00000};
  // math:181
  assign n4105 = reg_sprsys[7];
  // math:182
  assign n4106 = reg_sprsys[6];
  // math:227
  assign n4121 = ss_math1[15:8];
  // math:228
  assign n4122 = ss_math1[23:16];
  // math:229
  assign n4123 = ss_math1[31:24];
  // math:230
  assign n4124 = ss_math1[39:32];
  // math:231
  assign n4125 = ss_math1[47:40];
  // math:232
  assign n4126 = ss_math1[55:48];
  // math:233
  assign n4127 = ss_math1[63:56];
  // math:234
  assign n4128 = ss_math2[7:0];
  // math:235
  assign n4129 = ss_math2[15:8];
  // math:236
  assign n4130 = ss_math2[23:16];
  // math:237
  assign n4131 = ss_math2[31:24];
  // math:238
  assign n4132 = ss_math2[39:32];
  // math:239
  assign n4133 = ss_math2[47:40];
  // math:240
  assign n4134 = ss_math2[55:48];
  // math:242
  assign n4135 = ss_math1[0];
  // math:243
  assign n4136 = ss_math1[1];
  // math:244
  assign n4137 = ss_math1[2];
  // math:246
  assign n4138 = ss_math1[3];
  // math:247
  assign n4139 = ss_math1[4];
  // math:248
  assign n4140 = ss_math1[5];
  // math:248
  assign n4141 = ss_math1[6];
  // math:248
  assign n4142 = n4140 | n4141;
  // math:254
  assign n4143 = reg_mathd_written ? reg_mathd : reg_mathd_back;
  // math:255
  assign n4144 = reg_mathc_written ? reg_mathc : reg_mathc_back;
  // math:256
  assign n4145 = reg_mathb_written ? reg_mathb : reg_mathb_back;
  // math:257
  assign n4146 = reg_matha_written ? reg_matha : reg_matha_back;
  // math:251
  assign n4147 = n4349 ? reg_mathp : reg_mathp_back;
  // math:259
  assign n4148 = reg_mathn_written ? reg_mathn : reg_mathn_back;
  // math:260
  assign n4149 = reg_mathh_written ? reg_mathh : reg_mathh_back;
  // math:261
  assign n4150 = reg_mathg_written ? reg_mathg : reg_mathg_back;
  // math:262
  assign n4151 = reg_mathf_written ? reg_mathf : reg_mathf_back;
  // math:263
  assign n4152 = reg_mathe_written ? reg_mathe : reg_mathe_back;
  // math:264
  assign n4153 = reg_mathm_written ? reg_mathm : reg_mathm_back;
  // math:265
  assign n4154 = reg_mathl_written ? reg_mathl : reg_mathl_back;
  // math:266
  assign n4155 = reg_mathk_written ? reg_mathk : reg_mathk_back;
  // math:267
  assign n4156 = reg_mathj_written ? reg_mathj : reg_mathj_back;
  // math:271
  assign n4158 = reg_mathd_written ? 8'b00000000 : n4144;
  // math:271
  assign n4161 = reg_mathd_written ? 1'b1 : 1'b0;
  // math:271
  assign n4164 = reg_mathd_written ? 1'b0 : convert_ab;
  // math:272
  assign n4166 = reg_mathc_written ? 1'b1 : n4161;
  // math:272
  assign n4168 = reg_mathc_written ? 1'b0 : n4164;
  // math:273
  assign n4170 = reg_mathb_written ? 8'b00000000 : n4146;
  // math:274
  assign n4172 = reg_matha_written ? 1'b1 : n4166;
  // math:274
  assign n4174 = reg_matha_written ? 1'b1 : n4168;
  // math:274
  assign n4176 = reg_matha_written ? 1'b1 : start_mul;
  // math:275
  assign n4178 = reg_mathp_written ? 8'b00000000 : n4148;
  // math:276
  assign n4180 = reg_mathh_written ? 8'b00000000 : n4150;
  // math:277
  assign n4182 = reg_mathf_written ? 8'b00000000 : n4152;
  // math:278
  assign n4184 = reg_mathe_written ? 1'b1 : start_div;
  // math:279
  assign n4186 = reg_mathm_written ? 8'b00000000 : n4154;
  // math:279
  assign n4188 = reg_mathm_written ? 1'b0 : mathwarning;
  // math:280
  assign n4190 = reg_mathk_written ? 8'b00000000 : n4156;
  // math:282
  assign n4191 = {reg_matha_back, reg_mathb_back};
  // math:283
  assign n4192 = {reg_mathc_back, reg_mathd_back};
  // math:284
  assign n4193 = {reg_mathe_back, reg_mathf_back};
  // math:284
  assign n4194 = {n4193, reg_mathg_back};
  // math:284
  assign n4195 = {n4194, reg_mathh_back};
  // math:285
  assign n4196 = {reg_mathj_back, reg_mathk_back};
  // math:285
  assign n4197 = {n4196, reg_mathl_back};
  // math:285
  assign n4198 = {n4197, reg_mathm_back};
  // math:286
  assign n4199 = {reg_mathn_back, reg_mathp_back};
  // math:293
  assign n4200 = convert_ab ? n4191 : n4192;
  // math:299
  assign n4202 = n4200 - 16'b0000000000000001;
  // math:300
  assign n4203 = n4202[15];
  // math:301
  assign n4204 = ~n4200;
  // math:302
  assign n4206 = n4204 + 16'b0000000000000001;
  // math:305
  assign n4207 = n4206[15:8];
  // math:306
  assign n4208 = n4206[7:0];
  // math:308
  assign n4209 = n4206[15:8];
  // math:309
  assign n4210 = n4206[7:0];
  // math:304
  assign n4211 = convert_ab ? n4143 : n4210;
  // math:304
  assign n4212 = convert_ab ? n4158 : n4209;
  // math:289
  assign n4213 = n4237 ? n4208 : n4145;
  // math:289
  assign n4214 = n4238 ? n4207 : n4170;
  // math:289
  assign n4215 = n4235 ? n4211 : n4143;
  // math:289
  assign n4216 = n4236 ? n4212 : n4158;
  // math:300
  assign n4217 = convert_ab & n4203;
  // math:300
  assign n4218 = convert_ab & n4203;
  // math:300
  assign n4221 = n4203 ? 1'b0 : 1'b1;
  // math:251
  assign n4224 = n4366 ? n4221 : sign_ab;
  // math:314
  assign n4225 = convert_ab ? sign_cd : n4221;
  // math:290
  assign n4226 = n4203 & sprsys_signedmath;
  // math:290
  assign n4227 = n4203 & sprsys_signedmath;
  // math:290
  assign n4228 = n4217 & sprsys_signedmath;
  // math:290
  assign n4229 = n4218 & sprsys_signedmath;
  // math:290
  assign n4230 = convert_ab & sprsys_signedmath;
  // math:251
  assign n4231 = n4367 ? n4225 : sign_cd;
  // math:289
  assign n4235 = n4226 & start_convert;
  // math:289
  assign n4236 = n4227 & start_convert;
  // math:289
  assign n4237 = n4228 & start_convert;
  // math:289
  assign n4238 = n4229 & start_convert;
  // math:289
  assign n4239 = n4230 & start_convert;
  // math:289
  assign n4240 = sprsys_signedmath & start_convert;
  // math:324
  assign n4244 = ~start_convert;
  // math:324
  assign n4245 = n4244 & start_mul;
  // math:327
  assign n4246 = {16'b0, n4191};  // uext
  // math:327
  assign n4247 = {16'b0, n4192};  // uext
  // math:327
  assign n4248 = n4246 * n4247; // umul
  // math:329
  assign n4249 = sign_ab != sign_cd;
  // math:329
  assign n4250 = n4249 & sprsys_signedmath;
  // math:330
  assign n4251 = ~n4248;
  // math:331
  assign n4253 = n4251 + 32'b00000000000000000000000000000001;
  // math:329
  assign n4254 = n4250 ? n4253 : n4248;
  // math:334
  assign n4255 = n4254[31:24];
  // math:335
  assign n4256 = n4254[23:16];
  // math:336
  assign n4257 = n4254[15:8];
  // math:337
  assign n4258 = n4254[7:0];
  // math:324
  assign n4260 = n4268 ? 1'b1 : start_accu;
  // math:251
  assign n4261 = n4368 ? n4254 : mulresult;
  // math:324
  assign n4262 = n4245 ? n4258 : n4149;
  // math:324
  assign n4263 = n4245 ? n4257 : n4180;
  // math:324
  assign n4264 = n4245 ? n4256 : n4151;
  // math:324
  assign n4265 = n4245 ? n4255 : n4182;
  // math:324
  assign n4267 = n4245 ? 1'b0 : n4176;
  // math:324
  assign n4268 = sprsys_accumulate & n4245;
  // math:324
  assign n4269 = sprsys_accumulate & n4245;
  // math:350
  assign n4271 = n4198 + mulresult;
  // math:353
  assign n4272 = n4271[31:24];
  // math:354
  assign n4273 = n4271[23:16];
  // math:355
  assign n4274 = n4271[15:8];
  // math:356
  assign n4275 = n4271[7:0];
  // math:347
  assign n4276 = start_accu ? n4275 : n4153;
  // math:347
  assign n4277 = start_accu ? n4274 : n4186;
  // math:347
  assign n4278 = start_accu ? n4273 : n4155;
  // math:347
  assign n4279 = start_accu ? n4272 : n4190;
  // math:347
  assign n4281 = start_accu ? 1'b0 : n4260;
  // math:361
  assign n4283 = ~start_convert;
  // math:361
  assign n4284 = n4283 & start_div;
  // math:366
  assign n4286 = {16'b0000000000000000, n4199};
  // math:368
  assign n4288 = n4199 != 16'b0000000000000000;
  // math:368
  assign n4290 = n4288 ? n4215 : 8'b11111111;
  // math:368
  assign n4292 = n4288 ? n4216 : 8'b11111111;
  // math:368
  assign n4294 = n4288 ? n4213 : 8'b11111111;
  // math:368
  assign n4296 = n4288 ? n4214 : 8'b11111111;
  // math:368
  assign n4298 = n4288 ? n4276 : 8'b00000000;
  // math:368
  assign n4300 = n4288 ? n4277 : 8'b00000000;
  // math:368
  assign n4302 = n4288 ? n4278 : 8'b00000000;
  // math:368
  assign n4304 = n4288 ? n4279 : 8'b00000000;
  // math:368
  assign n4306 = n4288 ? n4188 : 1'b1;
  // math:368
  assign n4309 = n4288 ? 1'b1 : 1'b0;
  // math:361
  assign n4310 = n4284 ? n4290 : n4215;
  // math:361
  assign n4311 = n4284 ? n4292 : n4216;
  // math:361
  assign n4312 = n4284 ? n4294 : n4213;
  // math:361
  assign n4313 = n4284 ? n4296 : n4214;
  // math:361
  assign n4314 = n4284 ? n4298 : n4276;
  // math:361
  assign n4315 = n4284 ? n4300 : n4277;
  // math:361
  assign n4316 = n4284 ? n4302 : n4278;
  // math:361
  assign n4317 = n4284 ? n4304 : n4279;
  // math:361
  assign n4319 = n4284 ? 1'b0 : n4184;
  // math:361
  assign n4321 = n4284 ? 1'b1 : div_working;
  // math:361
  assign n4322 = n4284 ? n4306 : n4188;
  // math:361
  assign n4324 = n4284 ? n4309 : 1'b0;
  // math:251
  assign n4325 = n4371 ? n4195 : dividend;
  // math:251
  assign n4326 = n4372 ? n4286 : divisor;
  // math:387
  assign n4327 = quotient[31:24];
  // math:388
  assign n4328 = quotient[23:16];
  // math:389
  assign n4329 = quotient[15:8];
  // math:390
  assign n4330 = quotient[7:0];
  // math:392
  assign n4331 = remainder[31:24];
  // math:393
  assign n4332 = remainder[23:16];
  // math:394
  assign n4333 = remainder[15:8];
  // math:395
  assign n4334 = remainder[7:0];
  // math:385
  assign n4335 = done ? n4330 : n4310;
  // math:385
  assign n4336 = done ? n4329 : n4311;
  // math:385
  assign n4337 = done ? n4328 : n4312;
  // math:385
  assign n4338 = done ? n4327 : n4313;
  // math:385
  assign n4339 = done ? n4334 : n4314;
  // math:385
  assign n4340 = done ? n4333 : n4315;
  // math:385
  assign n4341 = done ? n4332 : n4316;
  // math:385
  assign n4342 = done ? n4331 : n4317;
  // math:385
  assign n4344 = done ? 1'b0 : n4321;
  // math:251
  assign n4345 = ce ? n4335 : reg_mathd_back;
  // math:251
  assign n4346 = ce ? n4336 : reg_mathc_back;
  // math:251
  assign n4347 = ce ? n4337 : reg_mathb_back;
  // math:251
  assign n4348 = ce ? n4338 : reg_matha_back;
  // math:251
  assign n4349 = reg_mathp_written & ce;
  // math:251
  assign n4350 = ce ? n4178 : reg_mathn_back;
  // math:251
  assign n4351 = ce ? n4262 : reg_mathh_back;
  // math:251
  assign n4352 = ce ? n4263 : reg_mathg_back;
  // math:251
  assign n4353 = ce ? n4264 : reg_mathf_back;
  // math:251
  assign n4354 = ce ? n4265 : reg_mathe_back;
  // math:251
  assign n4355 = ce ? n4339 : reg_mathm_back;
  // math:251
  assign n4356 = ce ? n4340 : reg_mathl_back;
  // math:251
  assign n4357 = ce ? n4341 : reg_mathk_back;
  // math:251
  assign n4358 = ce ? n4342 : reg_mathj_back;
  // math:251
  assign n4359 = ce ? n4172 : start_convert;
  // math:251
  assign n4360 = ce ? n4174 : convert_ab;
  // math:251
  assign n4361 = ce ? n4267 : start_mul;
  // math:251
  assign n4362 = ce ? n4281 : start_accu;
  // math:251
  assign n4363 = ce ? n4319 : start_div;
  // math:251
  assign n4364 = ce ? n4344 : div_working;
  // math:251
  assign n4365 = ce ? n4322 : mathwarning;
  // math:251
  assign n4366 = n4239 & ce;
  // math:251
  assign n4367 = n4240 & ce;
  // math:251
  assign n4368 = n4269 & ce;
  // math:251
  assign n4370 = ce ? n4324 : 1'b0;
  // math:251
  assign n4371 = n4284 & ce;
  // math:251
  assign n4372 = n4284 & ce;
  // math:225
  assign n4383 = reset ? n4121 : n4345;
  // math:225
  assign n4384 = reset ? n4122 : n4346;
  // math:225
  assign n4385 = reset ? n4123 : n4347;
  // math:225
  assign n4386 = reset ? n4124 : n4348;
  // math:225
  assign n4387 = reset ? n4125 : n4147;
  // math:225
  assign n4388 = reset ? n4126 : n4350;
  // math:225
  assign n4389 = reset ? n4127 : n4351;
  // math:225
  assign n4390 = reset ? n4128 : n4352;
  // math:225
  assign n4391 = reset ? n4129 : n4353;
  // math:225
  assign n4392 = reset ? n4130 : n4354;
  // math:225
  assign n4393 = reset ? n4131 : n4355;
  // math:225
  assign n4394 = reset ? n4132 : n4356;
  // math:225
  assign n4395 = reset ? n4133 : n4357;
  // math:225
  assign n4396 = reset ? n4134 : n4358;
  // math:225
  assign n4397 = reset ? start_convert : n4359;
  // math:225
  assign n4398 = reset ? convert_ab : n4360;
  // math:225
  assign n4399 = reset ? n4138 : n4361;
  // math:225
  assign n4400 = reset ? n4139 : n4362;
  // math:225
  assign n4401 = reset ? n4142 : n4363;
  // math:225
  assign n4403 = reset ? 1'b0 : n4364;
  // math:225
  assign n4404 = reset ? n4137 : n4365;
  // math:225
  assign n4405 = reset ? n4135 : n4224;
  // math:225
  assign n4406 = reset ? n4136 : n4231;
  // math:225
  assign n4407 = reset ? mulresult : n4261;
  // math:225
  assign n4409 = reset ? 1'b0 : n4370;
  // math:225
  assign n4411 = reset ? dividend : n4325;
  // math:225
  assign n4412 = reset ? divisor : n4326;
  // math:403
  assign n4461_xpointer = n4610;
  // math:404
  assign n4461_qpointernew = n4611;
  // math:405
  assign n4461_akkunew = n4612;
  // math:406
  assign n4461_rdy_i = n4613;
  // math:412
  assign n4471 = ce ? 1'b0 : done_buffer;
  // math:419
  assign n4473 = {1'b0, dividend};
  // math:420
  assign n4475 = {1'b0, divisor};
  // math:428
  assign n4476 = ~n4461_rdy_i;
  // math:435
  assign n4477 = akku - divisor_u;
  // math:436
  assign n4478 = n4477[32];
  // math:436
  assign n4479 = ~n4478;
  // math:438
  assign n4481 = n4477 << 31'b0000000000000000000000000000001;
  // math:441
  assign n4483 = akku << 31'b0000000000000000000000000000001;
  // math:436
  assign n4484 = n4479 ? n4481 : n4483;
  // math:436
  assign n4487 = n4479 ? 1'b1 : 1'b0;
  // math:444
  assign n4488 = {26'b0, n4461_xpointer};  // uext
  // math:444
  assign n4490 = $signed(n4488) > $signed(32'b00000000000000000000000000000000);
  // math:445
  assign n4491 = {26'b0, n4461_xpointer};  // uext
  // math:445
  assign n4493 = n4491 - 32'b00000000000000000000000000000001;
  // math:445
  assign n4494 = n4493[5:0];  // trunc
  // math:428
  assign n4498 = n4520 ? n4494 : n4461_xpointer;
  // math:444
  assign n4499 = n4490 ? n4616 : 1'b0;
  // math:405
  assign n4500 = n4484[32:1];
  // math:451
  assign n4501 = {26'b0, qpointer};  // uext
  // math:451
  assign n4503 = $signed(n4501) > $signed(32'b00000000000000000000000000000000);
  // math:452
  assign n4504 = {26'b0, qpointer};  // uext
  // math:452
  assign n4506 = n4504 - 32'b00000000000000000000000000000001;
  // math:452
  assign n4507 = n4506[5:0];  // trunc
  // math:451
  assign n4509 = n4503 ? n4471 : 1'b1;
  // math:451
  assign n4510 = n4503 ? n4507 : qpointer;
  // math:451
  assign n4512 = n4503 ? n4461_rdy_i : 1'b1;
  // math:428
  assign n4519 = n4476 ? n4509 : n4471;
  // math:428
  assign n4520 = n4490 & n4476;
  // math:428
  assign n4521 = n4476 ? n4510 : n4461_qpointernew;
  // math:428
  assign n4522 = {n4500, n4499};
  // math:428
  assign n4523 = n4476 ? n4522 : n4461_akkunew;
  // math:428
  assign n4524 = n4476 ? n4512 : n4461_rdy_i;
  // math:417
  assign n4530 = divnew ? n4471 : n4519;
  // math:417
  assign n4532 = divnew ? 6'b100000 : n4498;
  // math:417
  assign n4534 = divnew ? 6'b100000 : n4521;
  // math:417
  assign n4536 = divnew ? 33'b000000000000000000000000000000000 : n4523;
  // math:417
  assign n4538 = divnew ? 1'b0 : n4524;
  // math:467
  assign n4541 = quotient_u[31:0];
  // math:468
  assign n4542 = n4536[32:1];
  // math:83
  assign n4562 = {\ireg_sprsys.bus_dout , \ireg_mathd.bus_dout , \ireg_mathc.bus_dout , \ireg_mathb.bus_dout , \ireg_matha.bus_dout , \ireg_mathp.bus_dout , \ireg_mathn.bus_dout , \ireg_mathh.bus_dout , \ireg_mathg.bus_dout , \ireg_mathf.bus_dout , \ireg_mathe.bus_dout , \ireg_mathm.bus_dout , \ireg_mathl.bus_dout , \ireg_mathk.bus_dout , \ireg_mathj.bus_dout };
  // math:126
  assign n4563 = {\iss_math1.bus_dout , \iss_math2.bus_dout };
  // math:130
  assign n4564 = {reg_mathh_back, reg_mathn_back, reg_mathp_back, reg_matha_back, reg_mathb_back, reg_mathc_back, reg_mathd_back, 1'b0, div_working, start_div, start_accu, start_mul, mathwarning, sign_cd, sign_ab};
  // math:131
  assign n4565 = {reg_mathj_back, reg_mathk_back, reg_mathl_back, reg_mathm_back, reg_mathe_back, reg_mathf_back, reg_mathg_back};
  // math:221
  always @(posedge clk)
    n4566 <= n4383;
  // math:221
  always @(posedge clk)
    n4567 <= n4384;
  // math:221
  always @(posedge clk)
    n4568 <= n4385;
  // math:221
  always @(posedge clk)
    n4569 <= n4386;
  // math:221
  always @(posedge clk)
    n4570 <= n4387;
  // math:221
  always @(posedge clk)
    n4571 <= n4388;
  // math:221
  always @(posedge clk)
    n4572 <= n4389;
  // math:221
  always @(posedge clk)
    n4573 <= n4390;
  // math:221
  always @(posedge clk)
    n4574 <= n4391;
  // math:221
  always @(posedge clk)
    n4575 <= n4392;
  // math:221
  always @(posedge clk)
    n4576 <= n4393;
  // math:221
  always @(posedge clk)
    n4577 <= n4394;
  // math:221
  always @(posedge clk)
    n4578 <= n4395;
  // math:221
  always @(posedge clk)
    n4579 <= n4396;
  // math:221
  always @(posedge clk)
    n4580 <= n4397;
  initial
    n4580 = 1'b0;
  // math:221
  always @(posedge clk)
    n4581 <= n4398;
  initial
    n4581 = 1'b0;
  // math:221
  always @(posedge clk)
    n4582 <= n4399;
  initial
    n4582 = 1'b0;
  // math:221
  always @(posedge clk)
    n4583 <= n4400;
  initial
    n4583 = 1'b0;
  // math:221
  always @(posedge clk)
    n4584 <= n4401;
  initial
    n4584 = 1'b0;
  // math:221
  always @(posedge clk)
    n4585 <= n4403;
  initial
    n4585 = 1'b0;
  // math:221
  always @(posedge clk)
    n4586 <= n4404;
  initial
    n4586 = 1'b0;
  // math:221
  always @(posedge clk)
    n4587 <= n4405;
  initial
    n4587 = 1'b0;
  // math:221
  always @(posedge clk)
    n4588 <= n4406;
  initial
    n4588 = 1'b0;
  // math:221
  always @(posedge clk)
    n4589 <= n4407;
  // math:221
  always @(posedge clk)
    n4590 <= n4409;
  initial
    n4590 = 1'b0;
  // math:410
  assign n4591 = ce ? done_buffer : done;
  // math:410
  always @(posedge clk)
    n4592 <= reset ? 1'b0 : n4591;
  initial
    n4592 = 1'b0;
  // math:221
  always @(posedge clk)
    n4593 <= n4411;
  // math:221
  always @(posedge clk)
    n4594 <= n4412;
  // math:410
  assign n4595 = ce ? n4541 : quotient;
  // math:410
  always @(posedge clk)
    n4596 <= n4595;
  // math:410
  assign n4597 = ce ? n4542 : remainder;
  // math:410
  always @(posedge clk)
    n4598 <= n4597;
  // math:410
  assign n4599 = divnew ? n4473 : dividend_u;
  // math:410
  always @(posedge clk)
    n4600 <= n4599;
  // math:410
  assign n4601 = divnew ? n4475 : divisor_u;
  // math:410
  always @(posedge clk)
    n4602 <= n4601;
  // math:417
  assign n4603 = ~divnew;
  // math:417
  assign n4604 = n4603 & n4476;
  // math:410
  always @(posedge clk)
    n4606 <= n4795;
  // math:410
  always @(posedge clk)
    n4607 <= n4536;
  // math:410
  always @(posedge clk)
    n4608 <= n4534;
  // math:410
  always @(posedge clk)
    n4609 <= reset ? 1'b0 : n4530;
  initial
    n4609 = 1'b0;
  // math:410
  always @(posedge clk)
    n4610 <= n4532;
  initial
    n4610 = 6'b100000;
  // math:410
  always @(posedge clk)
    n4611 <= n4534;
  initial
    n4611 = 6'b100000;
  // math:410
  always @(posedge clk)
    n4612 <= n4536;
  // math:410
  always @(posedge clk)
    // The divider is idle until DIVNEW. An undefined ready flag leaks
    // into DONE and can overwrite A/B/C/D before the first multiply.
    n4613 <= reset ? 1'b1 : n4538;
  // math:446
  assign n4615 = {31'bX, dividend_u};
  // math:446
  assign n4616 = n4615[n4494 * 1 +: 1]; //(Bmux)
  // math:460
  assign n4617 = qpointer[5];
  // math:460
  assign n4618 = ~n4617;
  // math:460
  assign n4619 = qpointer[4];
  // math:460
  assign n4620 = ~n4619;
  // math:460
  assign n4621 = n4618 & n4620;
  // math:460
  assign n4622 = n4618 & n4619;
  // math:460
  assign n4623 = n4617 & n4620;
  // math:460
  assign n4624 = qpointer[3];
  // math:460
  assign n4625 = ~n4624;
  // math:460
  assign n4626 = n4621 & n4625;
  // math:460
  assign n4627 = n4621 & n4624;
  // math:460
  assign n4628 = n4622 & n4625;
  // math:460
  assign n4629 = n4622 & n4624;
  // math:460
  assign n4630 = n4623 & n4625;
  // math:460
  assign n4631 = qpointer[2];
  // math:460
  assign n4632 = ~n4631;
  // math:460
  assign n4633 = n4626 & n4632;
  // math:460
  assign n4634 = n4626 & n4631;
  // math:460
  assign n4635 = n4627 & n4632;
  // math:460
  assign n4636 = n4627 & n4631;
  // math:460
  assign n4637 = n4628 & n4632;
  // math:460
  assign n4638 = n4628 & n4631;
  // math:460
  assign n4639 = n4629 & n4632;
  // math:460
  assign n4640 = n4629 & n4631;
  // math:460
  assign n4641 = n4630 & n4632;
  // math:460
  assign n4642 = qpointer[1];
  // math:460
  assign n4643 = ~n4642;
  // math:460
  assign n4644 = n4633 & n4643;
  // math:460
  assign n4645 = n4633 & n4642;
  // math:460
  assign n4646 = n4634 & n4643;
  // math:460
  assign n4647 = n4634 & n4642;
  // math:460
  assign n4648 = n4635 & n4643;
  // math:460
  assign n4649 = n4635 & n4642;
  // math:460
  assign n4650 = n4636 & n4643;
  // math:460
  assign n4651 = n4636 & n4642;
  // math:460
  assign n4652 = n4637 & n4643;
  // math:460
  assign n4653 = n4637 & n4642;
  // math:460
  assign n4654 = n4638 & n4643;
  // math:460
  assign n4655 = n4638 & n4642;
  // math:460
  assign n4656 = n4639 & n4643;
  // math:460
  assign n4657 = n4639 & n4642;
  // math:460
  assign n4658 = n4640 & n4643;
  // math:460
  assign n4659 = n4640 & n4642;
  // math:460
  assign n4660 = n4641 & n4643;
  // math:460
  assign n4661 = qpointer[0];
  // math:460
  assign n4662 = ~n4661;
  // math:460
  assign n4663 = n4644 & n4662;
  // math:460
  assign n4664 = n4644 & n4661;
  // math:460
  assign n4665 = n4645 & n4662;
  // math:460
  assign n4666 = n4645 & n4661;
  // math:460
  assign n4667 = n4646 & n4662;
  // math:460
  assign n4668 = n4646 & n4661;
  // math:460
  assign n4669 = n4647 & n4662;
  // math:460
  assign n4670 = n4647 & n4661;
  // math:460
  assign n4671 = n4648 & n4662;
  // math:460
  assign n4672 = n4648 & n4661;
  // math:460
  assign n4673 = n4649 & n4662;
  // math:460
  assign n4674 = n4649 & n4661;
  // math:460
  assign n4675 = n4650 & n4662;
  // math:460
  assign n4676 = n4650 & n4661;
  // math:460
  assign n4677 = n4651 & n4662;
  // math:460
  assign n4678 = n4651 & n4661;
  // math:460
  assign n4679 = n4652 & n4662;
  // math:460
  assign n4680 = n4652 & n4661;
  // math:460
  assign n4681 = n4653 & n4662;
  // math:460
  assign n4682 = n4653 & n4661;
  // math:460
  assign n4683 = n4654 & n4662;
  // math:460
  assign n4684 = n4654 & n4661;
  // math:460
  assign n4685 = n4655 & n4662;
  // math:460
  assign n4686 = n4655 & n4661;
  // math:460
  assign n4687 = n4656 & n4662;
  // math:460
  assign n4688 = n4656 & n4661;
  // math:460
  assign n4689 = n4657 & n4662;
  // math:460
  assign n4690 = n4657 & n4661;
  // math:460
  assign n4691 = n4658 & n4662;
  // math:460
  assign n4692 = n4658 & n4661;
  // math:460
  assign n4693 = n4659 & n4662;
  // math:460
  assign n4694 = n4659 & n4661;
  // math:460
  assign n4695 = n4660 & n4662;
  // math:460
  assign n4696 = quotient_u[0];
  // math:460
  assign n4697 = n4663 & n4604;
  // math:460
  assign n4698 = n4697 ? n4487 : n4696;
  // math:460
  assign n4699 = quotient_u[1];
  // math:460
  assign n4700 = n4664 & n4604;
  // math:460
  assign n4701 = n4700 ? n4487 : n4699;
  // math:460
  assign n4702 = quotient_u[2];
  // math:460
  assign n4703 = n4665 & n4604;
  // math:460
  assign n4704 = n4703 ? n4487 : n4702;
  // math:460
  assign n4705 = quotient_u[3];
  // math:460
  assign n4706 = n4666 & n4604;
  // math:460
  assign n4707 = n4706 ? n4487 : n4705;
  // math:460
  assign n4708 = quotient_u[4];
  // math:460
  assign n4709 = n4667 & n4604;
  // math:460
  assign n4710 = n4709 ? n4487 : n4708;
  // math:460
  assign n4711 = quotient_u[5];
  // math:460
  assign n4712 = n4668 & n4604;
  // math:460
  assign n4713 = n4712 ? n4487 : n4711;
  // math:460
  assign n4714 = quotient_u[6];
  // math:460
  assign n4715 = n4669 & n4604;
  // math:460
  assign n4716 = n4715 ? n4487 : n4714;
  // math:460
  assign n4717 = quotient_u[7];
  // math:460
  assign n4718 = n4670 & n4604;
  // math:460
  assign n4719 = n4718 ? n4487 : n4717;
  // math:460
  assign n4720 = quotient_u[8];
  // math:460
  assign n4721 = n4671 & n4604;
  // math:460
  assign n4722 = n4721 ? n4487 : n4720;
  // math:460
  assign n4723 = quotient_u[9];
  // math:460
  assign n4724 = n4672 & n4604;
  // math:460
  assign n4725 = n4724 ? n4487 : n4723;
  // math:460
  assign n4726 = quotient_u[10];
  // math:460
  assign n4727 = n4673 & n4604;
  // math:460
  assign n4728 = n4727 ? n4487 : n4726;
  // math:460
  assign n4729 = quotient_u[11];
  // math:460
  assign n4730 = n4674 & n4604;
  // math:460
  assign n4731 = n4730 ? n4487 : n4729;
  // math:460
  assign n4732 = quotient_u[12];
  // math:460
  assign n4733 = n4675 & n4604;
  // math:460
  assign n4734 = n4733 ? n4487 : n4732;
  // math:460
  assign n4735 = quotient_u[13];
  // math:460
  assign n4736 = n4676 & n4604;
  // math:460
  assign n4737 = n4736 ? n4487 : n4735;
  // math:460
  assign n4738 = quotient_u[14];
  // math:460
  assign n4739 = n4677 & n4604;
  // math:460
  assign n4740 = n4739 ? n4487 : n4738;
  // math:460
  assign n4741 = quotient_u[15];
  // math:460
  assign n4742 = n4678 & n4604;
  // math:460
  assign n4743 = n4742 ? n4487 : n4741;
  // math:460
  assign n4744 = quotient_u[16];
  // math:460
  assign n4745 = n4679 & n4604;
  // math:460
  assign n4746 = n4745 ? n4487 : n4744;
  // math:460
  assign n4747 = quotient_u[17];
  // math:460
  assign n4748 = n4680 & n4604;
  // math:460
  assign n4749 = n4748 ? n4487 : n4747;
  // math:460
  assign n4750 = quotient_u[18];
  // math:460
  assign n4751 = n4681 & n4604;
  // math:460
  assign n4752 = n4751 ? n4487 : n4750;
  // math:460
  assign n4753 = quotient_u[19];
  // math:460
  assign n4754 = n4682 & n4604;
  // math:460
  assign n4755 = n4754 ? n4487 : n4753;
  // math:460
  assign n4756 = quotient_u[20];
  // math:460
  assign n4757 = n4683 & n4604;
  // math:460
  assign n4758 = n4757 ? n4487 : n4756;
  // math:460
  assign n4759 = quotient_u[21];
  // math:460
  assign n4760 = n4684 & n4604;
  // math:460
  assign n4761 = n4760 ? n4487 : n4759;
  // math:460
  assign n4762 = quotient_u[22];
  // math:460
  assign n4763 = n4685 & n4604;
  // math:460
  assign n4764 = n4763 ? n4487 : n4762;
  // math:460
  assign n4765 = quotient_u[23];
  // math:460
  assign n4766 = n4686 & n4604;
  // math:460
  assign n4767 = n4766 ? n4487 : n4765;
  // math:460
  assign n4768 = quotient_u[24];
  // math:460
  assign n4769 = n4687 & n4604;
  // math:460
  assign n4770 = n4769 ? n4487 : n4768;
  // math:460
  assign n4771 = quotient_u[25];
  // math:460
  assign n4772 = n4688 & n4604;
  // math:460
  assign n4773 = n4772 ? n4487 : n4771;
  // math:460
  assign n4774 = quotient_u[26];
  // math:460
  assign n4775 = n4689 & n4604;
  // math:460
  assign n4776 = n4775 ? n4487 : n4774;
  // math:460
  assign n4777 = quotient_u[27];
  // math:460
  assign n4778 = n4690 & n4604;
  // math:460
  assign n4779 = n4778 ? n4487 : n4777;
  // math:460
  assign n4780 = quotient_u[28];
  // math:460
  assign n4781 = n4691 & n4604;
  // math:460
  assign n4782 = n4781 ? n4487 : n4780;
  // math:460
  assign n4783 = quotient_u[29];
  // math:460
  assign n4784 = n4692 & n4604;
  // math:460
  assign n4785 = n4784 ? n4487 : n4783;
  // math:460
  assign n4786 = quotient_u[30];
  // math:460
  assign n4787 = n4693 & n4604;
  // math:460
  assign n4788 = n4787 ? n4487 : n4786;
  // math:460
  assign n4789 = quotient_u[31];
  // math:460
  assign n4790 = n4694 & n4604;
  // math:460
  assign n4791 = n4790 ? n4487 : n4789;
  // math:460
  assign n4792 = quotient_u[32];
  // math:460
  assign n4793 = n4695 & n4604;
  // math:460
  assign n4794 = n4793 ? n4487 : n4792;
  // math:460
  assign n4795 = {n4794, n4791, n4788, n4785, n4782, n4779, n4776, n4773, n4770, n4767, n4764, n4761, n4758, n4755, n4752, n4749, n4746, n4743, n4740, n4737, n4734, n4731, n4728, n4725, n4722, n4719, n4716, n4713, n4710, n4707, n4704, n4701, n4698};
endmodule
