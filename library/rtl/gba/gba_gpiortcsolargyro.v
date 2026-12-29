`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_gpiortcsolargyro_Barch
  (input  clk100,
   input  reset,
   input  gba_on,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  gpio_readena,
   output gpio_done,
   output [3:0] gpio_din,
   input  [3:0] gpio_dout,
   input  gpio_writeena,
   input  [1:0] gpio_addr,
   input  vblank_trigger,
   input  rtc_timestampnew,
   input  [31:0] rtc_timestampin,
   input  [31:0] rtc_timestampsaved,
   input  [41:0] rtc_savedtimein,
   input  rtc_saveloaded,
   output [31:0] rtc_timestampout,
   output [41:0] rtc_savedtimeout,
   output rtc_inuse,
   output rumble,
   input  [7:0] analogx,
   input  [2:0] solar_in);
  wire [101:0] esc_n3375_o ;
  wire [31:0] n3376;
  wire [31:0] n3377;
  wire [27:0] n3378;
  wire n3379;
  wire n3380;
  wire n3381;
  wire [1:0] n3382;
  wire [3:0] n3383;
  wire n3384;
  wire [1:0] state;
  wire [3:0] retval;
  wire [3:0] selected;
  wire enable;
  wire [7:0] command;
  wire [2:0] datalen;
  wire [5:0] bits;
  wire [7:0] clockslow;
  wire [55:0] data;
  wire [5:0] bitcheck;
  wire [7:0] solarsensor;
  wire [15:0] gyrosensor;
  wire rtc_timestampnew_1;
  wire savertc;
  wire savertc_next;
  wire rtc_change;
  wire rtc_saveloaded_1;
  wire savectl;
  wire savectl_next;
  wire [7:0] ctlval;
  wire [31:0] rtc_timestamp;
  wire [31:0] diffseconds;
  wire [26:0] secondcount;
  wire [7:0] tm_year;
  wire [4:0] tm_mon;
  wire [5:0] tm_mday;
  wire [2:0] tm_wday;
  wire [5:0] tm_hour;
  wire [6:0] tm_min;
  wire [6:0] tm_sec;
  wire [7:0] buf_tm_year;
  wire [4:0] buf_tm_mon;
  wire [5:0] buf_tm_mday;
  wire [2:0] buf_tm_wday;
  wire [5:0] buf_tm_hour;
  wire [6:0] buf_tm_min;
  wire [6:0] buf_tm_sec;
  wire [29:0] savestate_gpio;
  wire [29:0] savestate_gpio_back;
  wire [5:0] savestate_gpiobits;
  wire [5:0] savestate_gpiobits_back;
  wire esc_isavestate_gpio_written ;
  wire [3:0] esc_isavestate_gpio_bena ;
  wire [101:0] n3413;
  wire esc_isavestate_gpiobits_written ;
  wire [3:0] esc_isavestate_gpiobits_bena ;
  wire [101:0] n3416;
  wire [7:0] n3425;
  wire n3428;
  wire n3430;
  wire n3432;
  wire n3434;
  wire n3436;
  wire n3438;
  wire n3440;
  wire n3442;
  wire [7:0] n3443;
  reg [7:0] n3452;
  wire n3454;
  wire n3456;
  wire n3458;
  wire n3460;
  wire n3461;
  wire [31:0] n3462;
  wire [31:0] n3464;
  wire [31:0] n3466;
  wire [30:0] n3467;
  wire [15:0] n3468;
  wire [15:0] n3470;
  wire [15:0] n3472;
  wire [15:0] n3474;
  wire n3476;
  wire [30:0] n3477;
  wire [31:0] n3478;
  wire [31:0] n3480;
  wire [31:0] n3482;
  wire [5:0] n3483;
  wire [5:0] n3485;
  wire [7:0] n3486;
  wire [7:0] n3487;
  wire [2:0] n3488;
  wire n3489;
  wire [3:0] n3490;
  wire [3:0] n3491;
  wire [1:0] n3492;
  wire n3495;
  wire [3:0] n3497;
  wire n3499;
  wire n3501;
  wire n3502;
  wire [3:0] n3504;
  wire n3506;
  wire [3:0] n3507;
  wire n3511;
  wire n3512;
  wire n3513;
  wire [1:0] n3514;
  wire n3516;
  wire n3517;
  wire n3519;
  wire n3520;
  wire [3:0] n3521;
  wire [3:0] n3523;
  wire n3525;
  wire [2:0] n3526;
  reg [3:0] n3528;
  wire n3532;
  wire [3:0] n3533;
  wire n3534;
  wire n3536;
  wire n3537;
  wire n3538;
  wire n3540;
  wire n3542;
  wire n3543;
  wire n3544;
  wire n3545;
  wire n3547;
  wire n3548;
  wire n3549;
  wire [7:0] n3551;
  wire [7:0] n3552;
  wire [7:0] n3554;
  wire [7:0] n3555;
  wire n3557;
  wire n3558;
  wire [7:0] n3560;
  wire [7:0] n3561;
  wire n3562;
  wire [7:0] n3564;
  wire [3:0] n3565;
  wire [3:0] n3566;
  wire [7:0] n3567;
  wire n3569;
  wire n3571;
  wire n3572;
  wire n3574;
  wire n3575;
  wire n3576;
  wire n3577;
  wire n3578;
  wire n3579;
  wire [30:0] n3580;
  wire [31:0] n3581;
  wire [31:0] n3583;
  wire [2:0] n3584;
  wire [30:0] n3586;
  wire [31:0] n3587;
  wire [31:0] n3589;
  wire [2:0] n3590;
  wire n3593;
  wire n3594;
  wire [5:0] n3597;
  wire n3599;
  wire n3601;
  wire n3603;
  wire n3605;
  wire n3607;
  wire [7:0] n3609;
  wire [7:0] n3611;
  wire [7:0] n3613;
  wire [7:0] n3615;
  wire [7:0] n3617;
  wire [7:0] n3619;
  wire n3621;
  wire [7:0] n3623;
  wire [7:0] n3625;
  wire [7:0] n3627;
  wire n3629;
  wire [5:0] n3630;
  reg [1:0] n3638;
  reg [2:0] n3644;
  wire [7:0] n3645;
  reg [7:0] n3646;
  wire [7:0] n3647;
  reg [7:0] n3648;
  wire [7:0] n3649;
  reg [7:0] n3650;
  wire [7:0] n3651;
  reg [7:0] n3652;
  wire [7:0] n3653;
  reg [7:0] n3654;
  wire [7:0] n3655;
  reg [7:0] n3656;
  wire [7:0] n3657;
  reg [7:0] n3658;
  reg n3660;
  reg n3662;
  wire [1:0] n3663;
  wire [2:0] n3664;
  wire [5:0] n3666;
  wire [55:0] n3667;
  wire [55:0] n3668;
  wire n3669;
  wire n3670;
  wire n3672;
  wire n3673;
  wire n3674;
  wire [30:0] n3675;
  wire [31:0] n3676;
  wire [31:0] n3678;
  wire [2:0] n3679;
  wire [2:0] n3681;
  wire [2:0] n3683;
  wire [5:0] n3689;
  wire n3691;
  wire [1:0] n3693;
  wire [5:0] n3695;
  wire n3696;
  wire n3697;
  wire n3698;
  wire [5:0] n3699;
  wire [1:0] n3700;
  wire n3701;
  wire n3702;
  wire [5:0] n3703;
  wire n3705;
  wire n3706;
  wire [30:0] n3707;
  wire [31:0] n3708;
  wire [31:0] n3710;
  wire [2:0] n3711;
  wire [2:0] n3713;
  wire n3715;
  wire [30:0] n3716;
  wire [31:0] n3717;
  wire [31:0] n3719;
  wire [2:0] n3720;
  wire [2:0] n3722;
  wire [7:0] n3725;
  wire [5:0] n3728;
  wire n3730;
  wire [1:0] n3732;
  wire [5:0] n3734;
  wire n3736;
  wire n3738;
  wire n3740;
  wire n3742;
  wire n3743;
  wire [5:0] n3744;
  wire [55:0] n3745;
  wire n3746;
  wire n3748;
  wire n3749;
  wire n3751;
  wire n3753;
  wire [2:0] n3754;
  reg [1:0] n3755;
  wire n3756;
  reg n3757;
  wire [1:0] n3758;
  wire n3759;
  reg [7:0] n3760;
  reg [2:0] n3761;
  reg [5:0] n3762;
  reg [55:0] n3763;
  reg n3764;
  reg n3766;
  reg n3767;
  reg n3769;
  wire [1:0] n3771;
  wire [3:0] n3772;
  wire [3:0] n3773;
  wire [7:0] n3774;
  wire [2:0] n3775;
  wire [5:0] n3776;
  wire [55:0] n3777;
  wire n3778;
  wire n3780;
  wire n3781;
  wire n3783;
  wire n3786;
  wire [1:0] n3788;
  wire [3:0] n3789;
  wire [7:0] n3791;
  wire [2:0] n3792;
  wire [5:0] n3794;
  wire [55:0] n3795;
  wire n3796;
  wire n3798;
  wire n3799;
  wire n3801;
  wire n3804;
  wire [2:0] n3805;
  reg n3806;
  reg n3807;
  reg [1:0] n3808;
  reg [3:0] n3809;
  reg [3:0] n3810;
  reg n3811;
  reg [7:0] n3812;
  reg [2:0] n3813;
  reg [5:0] n3814;
  reg [7:0] n3815;
  reg [55:0] n3816;
  reg n3817;
  reg n3819;
  reg n3820;
  reg n3822;
  wire n3824;
  wire n3825;
  wire [1:0] n3826;
  wire [3:0] n3827;
  wire [3:0] n3828;
  wire n3829;
  wire [7:0] n3830;
  wire [2:0] n3831;
  wire [5:0] n3832;
  wire [7:0] n3833;
  wire [55:0] n3834;
  wire n3835;
  wire n3837;
  wire n3838;
  wire n3840;
  wire n3843;
  wire n3844;
  wire n3845;
  wire n3846;
  wire n3847;
  wire n3848;
  wire n3849;
  wire n3850;
  wire n3851;
  wire n3852;
  wire n3853;
  wire n3854;
  wire n3855;
  wire n3856;
  wire n3858;
  wire n3859;
  wire n3861;
  wire n3864;
  wire [3:0] n3866;
  wire n3867;
  wire n3869;
  wire [1:0] n3870;
  wire [3:0] n3871;
  wire [3:0] n3872;
  wire n3873;
  wire [7:0] n3874;
  wire [2:0] n3875;
  wire [5:0] n3876;
  wire [7:0] n3877;
  wire [55:0] n3878;
  wire n3880;
  wire n3882;
  wire n3884;
  wire n3886;
  wire n3915;
  wire [31:0] n3923;
  wire [31:0] n3925;
  wire [26:0] n3926;
  wire n3927;
  wire n3928;
  wire n3929;
  wire [31:0] n3930;
  wire [31:0] n3931;
  wire [7:0] n3932;
  wire [4:0] n3933;
  wire [5:0] n3934;
  wire [2:0] n3935;
  wire [5:0] n3936;
  wire [6:0] n3937;
  wire [6:0] n3938;
  wire [7:0] n3939;
  wire [4:0] n3940;
  wire [5:0] n3941;
  wire [2:0] n3942;
  wire [5:0] n3943;
  wire [6:0] n3944;
  wire [6:0] n3945;
  wire [3:0] n3946;
  wire n3948;
  wire n3952;
  wire [3:0] n3953;
  wire [3:0] n3954;
  wire [3:0] n3955;
  wire n3957;
  wire [3:0] n3959;
  wire [3:0] n3961;
  wire n3963;
  wire [7:0] n3964;
  wire [3:0] n3965;
  wire [7:0] n3966;
  wire [7:0] n3967;
  wire n3969;
  wire [3:0] n3970;
  wire [3:0] n3972;
  wire n3974;
  wire [3:0] n3975;
  wire [3:0] n3976;
  wire [3:0] n3977;
  wire [4:0] n3979;
  wire [3:0] n3980;
  wire n3982;
  wire n3986;
  wire [4:0] n3987;
  wire [4:0] n3988;
  wire n3990;
  wire [3:0] n3991;
  wire [3:0] n3993;
  wire n3995;
  wire [3:0] n3996;
  wire [3:0] n3997;
  wire [5:0] n3999;
  wire n4001;
  wire n4003;
  wire [3:0] n4004;
  wire [3:0] n4006;
  wire n4008;
  wire [3:0] n4009;
  wire [3:0] n4010;
  wire [5:0] n4012;
  wire n4014;
  wire n4016;
  wire [3:0] n4017;
  wire [3:0] n4019;
  wire n4021;
  wire [3:0] n4022;
  wire [3:0] n4023;
  wire [5:0] n4025;
  wire n4027;
  wire n4029;
  wire [3:0] n4030;
  wire [3:0] n4032;
  wire n4034;
  wire [3:0] n4035;
  wire [3:0] n4036;
  wire [5:0] n4038;
  wire n4040;
  wire n4042;
  wire [3:0] n4043;
  wire [3:0] n4045;
  wire n4047;
  wire [3:0] n4048;
  wire [3:0] n4049;
  wire [5:0] n4051;
  wire n4053;
  wire n4055;
  wire [3:0] n4056;
  wire [3:0] n4058;
  wire n4060;
  wire [3:0] n4061;
  wire [3:0] n4062;
  wire [5:0] n4064;
  wire n4066;
  wire n4068;
  wire [3:0] n4069;
  wire [3:0] n4071;
  wire n4073;
  wire [3:0] n4074;
  wire [3:0] n4075;
  wire [5:0] n4077;
  wire n4079;
  wire n4081;
  wire [3:0] n4082;
  wire [3:0] n4084;
  wire n4086;
  wire [3:0] n4087;
  wire [3:0] n4088;
  wire [5:0] n4090;
  wire n4092;
  wire n4094;
  wire [3:0] n4095;
  wire [3:0] n4097;
  wire n4099;
  wire [3:0] n4100;
  wire [3:0] n4101;
  wire [5:0] n4103;
  wire n4105;
  wire n4107;
  wire [3:0] n4108;
  wire [3:0] n4110;
  wire n4112;
  wire [3:0] n4113;
  wire [3:0] n4114;
  wire [5:0] n4116;
  wire n4118;
  wire n4120;
  wire [3:0] n4121;
  wire [3:0] n4123;
  wire n4125;
  wire [3:0] n4126;
  wire [3:0] n4127;
  wire [5:0] n4129;
  wire n4131;
  wire n4133;
  wire [3:0] n4134;
  wire [3:0] n4136;
  wire n4138;
  wire [3:0] n4139;
  wire [3:0] n4140;
  wire [5:0] n4142;
  wire n4144;
  wire [11:0] n4145;
  reg n4146;
  wire [3:0] n4147;
  reg [3:0] n4148;
  wire n4149;
  reg [5:0] n4150;
  wire [3:0] n4151;
  wire n4153;
  wire [1:0] n4155;
  wire [1:0] n4157;
  wire n4159;
  wire [5:0] n4160;
  wire [5:0] n4161;
  wire n4163;
  wire n4165;
  wire [2:0] n4167;
  wire n4169;
  wire [2:0] n4171;
  wire [3:0] n4172;
  wire [3:0] n4174;
  wire n4176;
  wire [3:0] n4177;
  wire [3:0] n4178;
  wire [1:0] n4179;
  wire [2:0] n4180;
  wire [5:0] n4182;
  wire [3:0] n4183;
  wire n4185;
  wire [1:0] n4187;
  wire [1:0] n4189;
  wire n4191;
  wire [5:0] n4192;
  wire [5:0] n4193;
  wire [2:0] n4194;
  wire n4196;
  wire [3:0] n4198;
  wire [3:0] n4200;
  wire n4202;
  wire [3:0] n4203;
  wire [3:0] n4204;
  wire [1:0] n4205;
  wire [2:0] n4206;
  wire [2:0] n4207;
  wire [3:0] n4208;
  wire n4210;
  wire [2:0] n4212;
  wire [2:0] n4214;
  wire n4216;
  wire [6:0] n4217;
  wire [3:0] n4218;
  wire [6:0] n4219;
  wire [6:0] n4220;
  wire [2:0] n4221;
  wire n4223;
  wire [3:0] n4225;
  wire [3:0] n4227;
  wire n4229;
  wire [3:0] n4230;
  wire [3:0] n4231;
  wire [2:0] n4232;
  wire [2:0] n4233;
  wire [2:0] n4234;
  wire [3:0] n4235;
  wire n4237;
  wire [2:0] n4239;
  wire [2:0] n4241;
  wire n4243;
  wire [6:0] n4244;
  wire [3:0] n4245;
  wire [6:0] n4246;
  wire [6:0] n4247;
  wire [31:0] n4248;
  wire n4250;
  wire [31:0] n4252;
  wire [3:0] n4253;
  wire [3:0] n4255;
  wire n4257;
  wire n4258;
  wire n4259;
  wire [31:0] n4261;
  wire [3:0] n4262;
  wire [3:0] n4264;
  wire n4266;
  wire [31:0] n4267;
  wire [3:0] n4268;
  wire [3:0] n4269;
  wire n4271;
  wire [31:0] n4272;
  wire [31:0] n4273;
  wire [26:0] n4275;
  wire [3:0] n4276;
  wire [2:0] n4277;
  wire n4279;
  wire [31:0] n4280;
  wire [31:0] n4281;
  wire [26:0] n4282;
  wire [7:0] n4283;
  wire [7:0] n4284;
  wire [4:0] n4285;
  wire [4:0] n4286;
  wire [5:0] n4287;
  wire [5:0] n4288;
  wire [2:0] n4289;
  wire [5:0] n4290;
  wire [5:0] n4291;
  wire [6:0] n4292;
  wire [6:0] n4293;
  wire [6:0] n4294;
  wire [6:0] n4295;
  wire n4297;
  wire [31:0] n4299;
  wire [31:0] n4300;
  wire [26:0] n4301;
  wire [7:0] n4302;
  wire [4:0] n4303;
  wire [5:0] n4304;
  wire [2:0] n4305;
  wire [5:0] n4306;
  wire [6:0] n4307;
  wire [6:0] n4308;
  wire n4309;
  wire [31:0] n4310;
  wire [29:0] n4332;
  wire [101:0] n4333;
  wire [41:0] n4334;
  reg n4335;
  reg [3:0] n4336;
  reg n4337;
  reg n4338;
  reg [1:0] n4339;
  reg [3:0] n4340;
  reg [3:0] n4341;
  reg n4342;
  reg [7:0] n4343;
  reg [2:0] n4344;
  reg [5:0] n4345;
  reg [7:0] n4346;
  reg [55:0] n4347;
  reg [5:0] n4348;
  reg [7:0] n4349;
  reg [15:0] n4350;
  reg n4351;
  reg n4352;
  reg n4353;
  reg n4354;
  reg n4355;
  reg n4356;
  reg n4357;
  wire [7:0] n4358;
  reg [7:0] n4359;
  reg [31:0] n4360;
  reg [31:0] n4361;
  reg [26:0] n4362;
  reg [7:0] n4363;
  reg [4:0] n4364;
  reg [5:0] n4365;
  reg [2:0] n4366;
  reg [5:0] n4367;
  reg [6:0] n4368;
  reg [6:0] n4369;
  wire [7:0] n4370;
  reg [7:0] n4371;
  wire [4:0] n4372;
  reg [4:0] n4373;
  wire [5:0] n4374;
  reg [5:0] n4375;
  wire [2:0] n4376;
  reg [2:0] n4377;
  wire [5:0] n4378;
  reg [5:0] n4379;
  wire [6:0] n4380;
  reg [6:0] n4381;
  wire [6:0] n4382;
  reg [6:0] n4383;
  wire n4384;
  wire n4385;
  wire n4386;
  wire n4387;
  wire n4388;
  wire n4389;
  wire n4390;
  wire n4391;
  wire n4392;
  wire n4393;
  wire n4394;
  wire n4395;
  wire n4396;
  wire n4397;
  wire n4398;
  wire n4399;
  wire n4400;
  wire n4401;
  wire n4402;
  wire n4403;
  wire n4404;
  wire n4405;
  wire n4406;
  wire n4407;
  wire n4408;
  wire n4409;
  wire n4410;
  wire n4411;
  wire n4412;
  wire n4413;
  wire n4414;
  wire n4415;
  wire n4416;
  wire n4417;
  wire n4418;
  wire n4419;
  wire [7:0] n4420;
  wire [5:0] n4421;
  wire [63:0] n4423;
  wire n4424;
  wire [54:0] n4425;
  wire [63:0] n4427;
  wire [7:0] n4428;
  wire [6:0] n4429;
  wire n4430;
  wire n4431;
  wire n4432;
  wire n4433;
  wire n4434;
  wire n4435;
  wire n4436;
  wire n4437;
  wire n4438;
  wire n4439;
  wire n4440;
  wire n4441;
  wire n4442;
  wire n4443;
  wire n4444;
  wire n4445;
  wire n4446;
  wire [7:0] n4447;
  wire [7:0] n4448;
  wire [7:0] n4449;
  wire [7:0] n4450;
  wire [7:0] n4451;
  wire [7:0] n4452;
  wire [7:0] n4453;
  wire [7:0] n4454;
  wire [7:0] n4455;
  wire [7:0] n4456;
  wire [7:0] n4457;
  wire [7:0] n4458;
  wire [7:0] n4459;
  wire [7:0] n4460;
  wire [55:0] n4461;
  assign gpio_done = n4335; //(module output)
  assign gpio_din = n4336; //(module output)
  assign rtc_timestampout = rtc_timestamp; //(module output)
  assign rtc_savedtimeout = n4334; //(module output)
  assign rtc_inuse = n4337; //(module output)
  assign rumble = n4338; //(module output)
  assign tx_savestate_bus = n4333; // (inout - port)
  assign esc_n3375_o  = rx_savestate_bus; // (inout - read)
  assign state = n4339;
  assign retval = n4340; // (signal)
  assign selected = n4341; // (signal)
  assign enable = n4342; // (signal)
  assign command = n4343; // (signal)
  assign datalen = n4344; // (signal)
  assign bits = n4345; // (signal)
  assign clockslow = n4346; // (signal)
  assign data = n4347;
  assign bitcheck = n4348; // (signal)
  assign solarsensor = n4349; // (signal)
  assign gyrosensor = n4350; // (signal)
  assign rtc_timestampnew_1 = n4351;
  assign savertc = n4352;
  assign savertc_next = n4353;
  assign rtc_change = n4354;
  assign rtc_saveloaded_1 = n4355;
  assign savectl = n4356;
  assign savectl_next = n4357;
  assign ctlval = n4359;
  assign rtc_timestamp = n4360; // (signal)
  assign diffseconds = n4361;
  assign secondcount = n4362;
  assign tm_year = n4363;
  assign tm_mon = n4364;
  assign tm_mday = n4365;
  assign tm_wday = n4366;
  assign tm_hour = n4367;
  assign tm_min = n4368;
  assign tm_sec = n4369;
  assign buf_tm_year = n4371; // (signal)
  assign buf_tm_mon = n4373; // (signal)
  assign buf_tm_mday = n4375; // (signal)
  assign buf_tm_wday = n4377; // (signal)
  assign buf_tm_hour = n4379; // (signal)
  assign buf_tm_min = n4381; // (signal)
  assign buf_tm_sec = n4383; // (signal)
  assign savestate_gpio_back = n4332; // (signal)
  assign savestate_gpiobits_back = bits; // (signal)
  eprocreg_gba_Barch_0_b42f26feeef425efb4d34ef0053d8fcb2f88bf8f isavestate_gpio (
    .clk(clk100),
    .din(savestate_gpio_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n3413),
    .dout(savestate_gpio),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_c6ed6545cb3ab02c281f3d759f367738b78d0124 isavestate_gpiobits (
    .clk(clk100),
    .din(savestate_gpiobits_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n3416),
    .dout(savestate_gpiobits),
    .written(),
    .bena());
  assign n3425 = data[55:48]; // extract
  assign n3428 = solar_in == 3'b000;
  assign n3430 = solar_in == 3'b001;
  assign n3432 = solar_in == 3'b010;
  assign n3434 = solar_in == 3'b011;
  assign n3436 = solar_in == 3'b100;
  assign n3438 = solar_in == 3'b101;
  assign n3440 = solar_in == 3'b110;
  assign n3442 = solar_in == 3'b111;
  assign n3443 = {n3442, n3440, n3438, n3436, n3434, n3432, n3430, n3428};
  always @*
    case (n3443)
      8'b10000000: n3452 = 8'b01000100;
      8'b01000000: n3452 = 8'b01110101;
      8'b00100000: n3452 = 8'b10100111;
      8'b00010000: n3452 = 8'b10110100;
      8'b00001000: n3452 = 8'b11010101;
      8'b00000100: n3452 = 8'b11101001;
      8'b00000010: n3452 = 8'b11110000;
      8'b00000001: n3452 = 8'b11111010;
      default: n3452 = solarsensor;
    endcase
  assign n3454 = $signed(analogx) < $signed(8'b10010010);
  assign n3456 = $signed(analogx) > $signed(8'b01101110);
  assign n3458 = $signed(analogx) > $signed(8'b00000101);
  assign n3460 = $signed(analogx) < $signed(8'b11111011);
  assign n3461 = n3458 | n3460;
  assign n3462 = {{24{analogx[7]}}, analogx}; // sext
  assign n3464 = $signed(n3462) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n3466 = 32'b00000000000000000000110110000000 + n3464;
  assign n3467 = n3466[30:0];  // trunc
  assign n3468 = n3467[15:0];  // trunc
  assign n3470 = n3461 ? n3468 : 16'b0000110110000000;
  assign n3472 = n3456 ? 16'b0000111011111111 : n3470;
  assign n3474 = n3454 ? 16'b0000101111000001 : n3472;
  assign n3476 = $unsigned(datalen) > $unsigned(3'b000);
  assign n3477 = {28'b0, datalen};  // uext
  assign n3478 = {1'b0, n3477};  // uext
  assign n3480 = $signed(32'b00000000000000000000000000001000) * $signed(n3478); // smul
  assign n3482 = n3480 - 32'b00000000000000000000000000000001;
  assign n3483 = n3482[5:0];  // trunc
  assign n3485 = n3476 ? n3483 : 6'b000000;
  assign n3486 = savestate_gpio[7:0]; // extract
  assign n3487 = savestate_gpio[15:8]; // extract
  assign n3488 = savestate_gpio[18:16]; // extract
  assign n3489 = savestate_gpio[19]; // extract
  assign n3490 = savestate_gpio[23:20]; // extract
  assign n3491 = savestate_gpio[27:24]; // extract
  assign n3492 = savestate_gpio[29:28]; // extract
  assign n3495 = rtc_saveloaded ? 1'b1 : n4337;
  assign n3497 = {3'b000, enable};
  assign n3499 = gpio_addr == 2'b10;
  assign n3501 = gpio_addr == 2'b01;
  assign n3502 = selected[2]; // extract
  assign n3504 = n3502 ? retval : 4'b0000;
  assign n3506 = selected == 4'b1011;
  assign n3507 = clockslow[3:0]; // extract
  assign n3511 = n3504[2]; // extract
  assign n3512 = n3506 ? n4384 : n3511;
  assign n3513 = n3504[3]; // extract
  assign n3514 = n3504[1:0]; // extract
  assign n3516 = selected == 4'b0111;
  assign n3517 = $unsigned(clockslow) >= $unsigned(solarsensor);
  assign n3519 = n3520 ? 1'b1 : n3513;
  assign n3520 = n3517 & n3516;
  assign n3521 = {n3519, n3512, n3514};
  assign n3523 = enable ? n3521 : 4'b0000;
  assign n3525 = gpio_addr == 2'b00;
  assign n3526 = {n3525, n3501, n3499};
  always @*
    case (n3526)
      3'b100: n3528 = n3523;
      3'b010: n3528 = selected;
      3'b001: n3528 = n3497;
      default: n3528 = 4'b0000;
    endcase
  assign n3532 = gpio_readena ? 1'b1 : 1'b0;
  assign n3533 = n3844 ? n3528 : n4336;
  assign n3534 = gpio_dout[0]; // extract
  assign n3536 = gpio_addr == 2'b10;
  assign n3537 = gpio_dout[3]; // extract
  assign n3538 = ~n3537;
  assign n3540 = n3538 ? 1'b0 : n4338;
  assign n3542 = gpio_addr == 2'b01;
  assign n3543 = selected[3]; // extract
  assign n3544 = gpio_dout[3]; // extract
  assign n3545 = n3543 ? n3544 : n4338;
  assign n3547 = selected == 4'b0111;
  assign n3548 = gpio_dout[1]; // extract
  assign n3549 = gpio_dout[0]; // extract
  assign n3551 = clockslow + 8'b00000001;
  assign n3552 = n3549 ? n3551 : clockslow;
  assign n3554 = n3548 ? 8'b00000000 : n3552;
  assign n3555 = n3547 ? n3554 : clockslow;
  assign n3557 = selected == 4'b1011;
  assign n3558 = gpio_dout[1]; // extract
  assign n3560 = clockslow - 8'b00000001;
  assign n3561 = n3558 ? n3560 : n3555;
  assign n3562 = gpio_dout[0]; // extract
  assign n3564 = n3562 ? 8'b00001111 : n3561;
  assign n3565 = gpio_dout & selected;
  assign n3566 = n3557 ? n3565 : retval;
  assign n3567 = n3557 ? n3564 : n3555;
  assign n3569 = state == 2'b00;
  assign n3571 = retval == 4'b0001;
  assign n3572 = n3571 & n3569;
  assign n3574 = gpio_dout == 4'b0101;
  assign n3575 = n3574 & n3572;
  assign n3576 = retval[0]; // extract
  assign n3577 = ~n3576;
  assign n3578 = gpio_dout[0]; // extract
  assign n3579 = n3578 & n3577;
  assign n3580 = {25'b0, bits};  // uext
  assign n3581 = {1'b0, n3580};  // uext
  assign n3583 = 32'b00000000000000000000000000000111 - n3581;
  assign n3584 = n3583[2:0];  // trunc
  assign n3586 = {25'b0, bits};  // uext
  assign n3587 = {1'b0, n3586};  // uext
  assign n3589 = 32'b00000000000000000000000000000111 - n3587;
  assign n3590 = n3589[2:0];  // trunc
  assign n3593 = gpio_dout[1]; // extract
  assign n3594 = n4385 | n3593;
  assign n3597 = bits + 6'b000001;
  assign n3599 = bits == 6'b000111;
  assign n3601 = n4420 == 8'b01100000;
  assign n3603 = n4420 == 8'b01100010;
  assign n3605 = n4420 == 8'b01100011;
  assign n3607 = n4420 == 8'b01100100;
  assign n3609 = {3'b000, buf_tm_mon};
  assign n3611 = {2'b00, buf_tm_mday};
  assign n3613 = {5'b00000, buf_tm_wday};
  assign n3615 = {2'b00, buf_tm_hour};
  assign n3617 = {1'b0, buf_tm_min};
  assign n3619 = {1'b0, buf_tm_sec};
  assign n3621 = n4420 == 8'b01100101;
  assign n3623 = {2'b00, buf_tm_hour};
  assign n3625 = {1'b0, buf_tm_min};
  assign n3627 = {1'b0, buf_tm_sec};
  assign n3629 = n4420 == 8'b01100111;
  assign n3630 = {n3629, n3621, n3607, n3605, n3603, n3601};
  always @*
    case (n3630)
      6'b100000: n3638 = 2'b10;
      6'b010000: n3638 = 2'b10;
      6'b001000: n3638 = 2'b11;
      6'b000100: n3638 = 2'b10;
      6'b000010: n3638 = 2'b11;
      6'b000001: n3638 = 2'b00;
      default: n3638 = 2'b00;
    endcase
  always @*
    case (n3630)
      6'b100000: n3644 = 3'b011;
      6'b010000: n3644 = 3'b111;
      6'b001000: n3644 = 3'b111;
      6'b000100: n3644 = 3'b001;
      6'b000010: n3644 = 3'b001;
      6'b000001: n3644 = datalen;
      default: n3644 = datalen;
    endcase
  assign n3645 = data[7:0]; // extract
  always @*
    case (n3630)
      6'b100000: n3646 = n3645;
      6'b010000: n3646 = n3619;
      6'b001000: n3646 = n3645;
      6'b000100: n3646 = n3645;
      6'b000010: n3646 = n3645;
      6'b000001: n3646 = n3645;
      default: n3646 = n3645;
    endcase
  assign n3647 = data[15:8]; // extract
  always @*
    case (n3630)
      6'b100000: n3648 = n3647;
      6'b010000: n3648 = n3617;
      6'b001000: n3648 = n3647;
      6'b000100: n3648 = n3647;
      6'b000010: n3648 = n3647;
      6'b000001: n3648 = n3647;
      default: n3648 = n3647;
    endcase
  assign n3649 = data[23:16]; // extract
  always @*
    case (n3630)
      6'b100000: n3650 = n3649;
      6'b010000: n3650 = n3615;
      6'b001000: n3650 = n3649;
      6'b000100: n3650 = n3649;
      6'b000010: n3650 = n3649;
      6'b000001: n3650 = n3649;
      default: n3650 = n3649;
    endcase
  assign n3651 = data[31:24]; // extract
  always @*
    case (n3630)
      6'b100000: n3652 = n3651;
      6'b010000: n3652 = n3613;
      6'b001000: n3652 = n3651;
      6'b000100: n3652 = n3651;
      6'b000010: n3652 = n3651;
      6'b000001: n3652 = n3651;
      default: n3652 = n3651;
    endcase
  assign n3653 = data[39:32]; // extract
  always @*
    case (n3630)
      6'b100000: n3654 = n3627;
      6'b010000: n3654 = n3611;
      6'b001000: n3654 = n3653;
      6'b000100: n3654 = n3653;
      6'b000010: n3654 = n3653;
      6'b000001: n3654 = n3653;
      default: n3654 = n3653;
    endcase
  assign n3655 = data[47:40]; // extract
  always @*
    case (n3630)
      6'b100000: n3656 = n3625;
      6'b010000: n3656 = n3609;
      6'b001000: n3656 = n3655;
      6'b000100: n3656 = n3655;
      6'b000010: n3656 = n3655;
      6'b000001: n3656 = n3655;
      default: n3656 = n3655;
    endcase
  assign n3657 = data[55:48]; // extract
  always @*
    case (n3630)
      6'b100000: n3658 = n3623;
      6'b010000: n3658 = buf_tm_year;
      6'b001000: n3658 = n3657;
      6'b000100: n3658 = ctlval;
      6'b000010: n3658 = n3657;
      6'b000001: n3658 = n3657;
      default: n3658 = n3657;
    endcase
  always @*
    case (n3630)
      6'b100000: n3660 = savertc;
      6'b010000: n3660 = savertc;
      6'b001000: n3660 = 1'b1;
      6'b000100: n3660 = savertc;
      6'b000010: n3660 = savertc;
      6'b000001: n3660 = savertc;
      default: n3660 = savertc;
    endcase
  always @*
    case (n3630)
      6'b100000: n3662 = savectl;
      6'b010000: n3662 = savectl;
      6'b001000: n3662 = savectl;
      6'b000100: n3662 = savectl;
      6'b000010: n3662 = 1'b1;
      6'b000001: n3662 = savectl;
      default: n3662 = savectl;
    endcase
  assign n3663 = n3599 ? n3638 : state;
  assign n3664 = n3599 ? n3644 : datalen;
  assign n3666 = n3599 ? 6'b000000 : n3597;
  assign n3667 = {n3658, n3656, n3654, n3652, n3650, n3648, n3646};
  assign n3668 = n3599 ? n3667 : data;
  assign n3669 = n3599 ? n3660 : savertc;
  assign n3670 = n3599 ? n3662 : savectl;
  assign n3672 = state == 2'b01;
  assign n3673 = selected[1]; // extract
  assign n3674 = selected[2]; // extract
  assign n3675 = {25'b0, bits};  // uext
  assign n3676 = {1'b0, n3675};  // uext
  assign n3678 = $signed(n3676) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n3679 = n3678[2:0];  // trunc
  assign n3681 = 3'b110 - n3679;
  assign n3683 = bits[2:0]; // extract
  assign n3689 = bits + 6'b000001;
  assign n3691 = bits == bitcheck;
  assign n3693 = n3696 ? 2'b00 : state;
  assign n3695 = n3691 ? 6'b000000 : n3689;
  assign n3696 = n3691 & n3674;
  assign n3697 = gpio_dout[1]; // extract
  assign n3698 = n3674 ? n4424 : n3697;
  assign n3699 = n3674 ? n3695 : bits;
  assign n3700 = n3673 ? state : n3693;
  assign n3701 = gpio_dout[1]; // extract
  assign n3702 = n3673 ? n3701 : n3698;
  assign n3703 = n3673 ? bits : n3699;
  assign n3705 = state == 2'b10;
  assign n3706 = selected[1]; // extract
  assign n3707 = {25'b0, bits};  // uext
  assign n3708 = {1'b0, n3707};  // uext
  assign n3710 = $signed(n3708) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n3711 = n3710[2:0];  // trunc
  assign n3713 = 3'b110 - n3711;
  assign n3715 = gpio_dout[1]; // extract
  assign n3716 = {25'b0, bits};  // uext
  assign n3717 = {1'b0, n3716};  // uext
  assign n3719 = $signed(n3717) / $signed(32'b00000000000000000000000000001000); // sdiv
  assign n3720 = n3719[2:0];  // trunc
  assign n3722 = 3'b110 - n3720;
  assign n3725 = {n3715, n4429};
  assign n3728 = bits + 6'b000001;
  assign n3730 = bits == bitcheck;
  assign n3732 = n3743 ? 2'b00 : state;
  assign n3734 = n3730 ? 6'b000000 : n3728;
  assign n3736 = n3746 ? 1'b0 : savertc;
  assign n3738 = n3730 ? savertc : 1'b0;
  assign n3740 = n3749 ? 1'b0 : savectl;
  assign n3742 = n3730 ? savectl : 1'b0;
  assign n3743 = n3730 & n3706;
  assign n3744 = n3706 ? n3734 : bits;
  assign n3745 = n3706 ? n4461 : data;
  assign n3746 = n3730 & n3706;
  assign n3748 = n3706 ? n3738 : 1'b0;
  assign n3749 = n3730 & n3706;
  assign n3751 = n3706 ? n3742 : 1'b0;
  assign n3753 = state == 2'b11;
  assign n3754 = {n3753, n3705, n3672};
  always @*
    case (n3754)
      3'b100: n3755 = n3732;
      3'b010: n3755 = n3700;
      3'b001: n3755 = n3663;
      default: n3755 = state;
    endcase
  assign n3756 = gpio_dout[1]; // extract
  always @*
    case (n3754)
      3'b100: n3757 = n3756;
      3'b010: n3757 = n3702;
      3'b001: n3757 = n3756;
      default: n3757 = n3756;
    endcase
  assign n3758 = gpio_dout[3:2]; // extract
  assign n3759 = gpio_dout[0]; // extract
  always @*
    case (n3754)
      3'b100: n3760 = command;
      3'b010: n3760 = command;
      3'b001: n3760 = n4420;
      default: n3760 = command;
    endcase
  always @*
    case (n3754)
      3'b100: n3761 = datalen;
      3'b010: n3761 = datalen;
      3'b001: n3761 = n3664;
      default: n3761 = datalen;
    endcase
  always @*
    case (n3754)
      3'b100: n3762 = n3744;
      3'b010: n3762 = n3703;
      3'b001: n3762 = n3666;
      default: n3762 = bits;
    endcase
  always @*
    case (n3754)
      3'b100: n3763 = n3745;
      3'b010: n3763 = data;
      3'b001: n3763 = n3668;
      default: n3763 = data;
    endcase
  always @*
    case (n3754)
      3'b100: n3764 = n3736;
      3'b010: n3764 = savertc;
      3'b001: n3764 = n3669;
      default: n3764 = savertc;
    endcase
  always @*
    case (n3754)
      3'b100: n3766 = n3748;
      3'b010: n3766 = 1'b0;
      3'b001: n3766 = 1'b0;
      default: n3766 = 1'b0;
    endcase
  always @*
    case (n3754)
      3'b100: n3767 = n3740;
      3'b010: n3767 = savectl;
      3'b001: n3767 = n3670;
      default: n3767 = savectl;
    endcase
  always @*
    case (n3754)
      3'b100: n3769 = n3751;
      3'b010: n3769 = 1'b0;
      3'b001: n3769 = 1'b0;
      default: n3769 = 1'b0;
    endcase
  assign n3771 = n3579 ? n3755 : state;
  assign n3772 = {n3758, n3757, n3759};
  assign n3773 = n3579 ? n3772 : gpio_dout;
  assign n3774 = n3579 ? n3760 : command;
  assign n3775 = n3579 ? n3761 : datalen;
  assign n3776 = n3579 ? n3762 : bits;
  assign n3777 = n3579 ? n3763 : data;
  assign n3778 = n3579 ? n3764 : savertc;
  assign n3780 = n3579 ? n3766 : 1'b0;
  assign n3781 = n3579 ? n3767 : savectl;
  assign n3783 = n3579 ? n3769 : 1'b0;
  assign n3786 = n3575 ? 1'b1 : n3495;
  assign n3788 = n3575 ? 2'b01 : n3771;
  assign n3789 = n3575 ? n3566 : n3773;
  assign n3791 = n3575 ? 8'b00000000 : n3774;
  assign n3792 = n3575 ? datalen : n3775;
  assign n3794 = n3575 ? 6'b000000 : n3776;
  assign n3795 = n3575 ? data : n3777;
  assign n3796 = n3575 ? savertc : n3778;
  assign n3798 = n3575 ? 1'b0 : n3780;
  assign n3799 = n3575 ? savectl : n3781;
  assign n3801 = n3575 ? 1'b0 : n3783;
  assign n3804 = gpio_addr == 2'b00;
  assign n3805 = {n3804, n3542, n3536};
  always @*
    case (n3805)
      3'b100: n3806 = n3786;
      3'b010: n3806 = n3495;
      3'b001: n3806 = n3495;
      default: n3806 = n3495;
    endcase
  always @*
    case (n3805)
      3'b100: n3807 = n3545;
      3'b010: n3807 = n3540;
      3'b001: n3807 = n4338;
      default: n3807 = n4338;
    endcase
  always @*
    case (n3805)
      3'b100: n3808 = n3788;
      3'b010: n3808 = state;
      3'b001: n3808 = state;
      default: n3808 = state;
    endcase
  always @*
    case (n3805)
      3'b100: n3809 = n3789;
      3'b010: n3809 = retval;
      3'b001: n3809 = retval;
      default: n3809 = retval;
    endcase
  always @*
    case (n3805)
      3'b100: n3810 = selected;
      3'b010: n3810 = gpio_dout;
      3'b001: n3810 = selected;
      default: n3810 = selected;
    endcase
  always @*
    case (n3805)
      3'b100: n3811 = enable;
      3'b010: n3811 = enable;
      3'b001: n3811 = n3534;
      default: n3811 = enable;
    endcase
  always @*
    case (n3805)
      3'b100: n3812 = n3791;
      3'b010: n3812 = command;
      3'b001: n3812 = command;
      default: n3812 = command;
    endcase
  always @*
    case (n3805)
      3'b100: n3813 = n3792;
      3'b010: n3813 = datalen;
      3'b001: n3813 = datalen;
      default: n3813 = datalen;
    endcase
  always @*
    case (n3805)
      3'b100: n3814 = n3794;
      3'b010: n3814 = bits;
      3'b001: n3814 = bits;
      default: n3814 = bits;
    endcase
  always @*
    case (n3805)
      3'b100: n3815 = n3567;
      3'b010: n3815 = clockslow;
      3'b001: n3815 = clockslow;
      default: n3815 = clockslow;
    endcase
  always @*
    case (n3805)
      3'b100: n3816 = n3795;
      3'b010: n3816 = data;
      3'b001: n3816 = data;
      default: n3816 = data;
    endcase
  always @*
    case (n3805)
      3'b100: n3817 = n3796;
      3'b010: n3817 = savertc;
      3'b001: n3817 = savertc;
      default: n3817 = savertc;
    endcase
  always @*
    case (n3805)
      3'b100: n3819 = n3798;
      3'b010: n3819 = 1'b0;
      3'b001: n3819 = 1'b0;
      default: n3819 = 1'b0;
    endcase
  always @*
    case (n3805)
      3'b100: n3820 = n3799;
      3'b010: n3820 = savectl;
      3'b001: n3820 = savectl;
      default: n3820 = savectl;
    endcase
  always @*
    case (n3805)
      3'b100: n3822 = n3801;
      3'b010: n3822 = 1'b0;
      3'b001: n3822 = 1'b0;
      default: n3822 = 1'b0;
    endcase
  assign n3824 = gpio_writeena ? n3806 : n3495;
  assign n3825 = n3846 ? n3807 : n4338;
  assign n3826 = n3847 ? n3808 : state;
  assign n3827 = n3848 ? n3809 : retval;
  assign n3828 = n3849 ? n3810 : selected;
  assign n3829 = n3850 ? n3811 : enable;
  assign n3830 = n3851 ? n3812 : command;
  assign n3831 = n3852 ? n3813 : datalen;
  assign n3832 = n3853 ? n3814 : bits;
  assign n3833 = n3854 ? n3815 : clockslow;
  assign n3834 = n3855 ? n3816 : data;
  assign n3835 = n3856 ? n3817 : savertc;
  assign n3837 = gpio_writeena ? n3819 : 1'b0;
  assign n3838 = n3859 ? n3820 : savectl;
  assign n3840 = gpio_writeena ? n3822 : 1'b0;
  assign n3843 = gba_on ? n3532 : 1'b0;
  assign n3844 = gpio_readena & gba_on;
  assign n3845 = gba_on ? n3824 : n4337;
  assign n3846 = gpio_writeena & gba_on;
  assign n3847 = gpio_writeena & gba_on;
  assign n3848 = gpio_writeena & gba_on;
  assign n3849 = gpio_writeena & gba_on;
  assign n3850 = gpio_writeena & gba_on;
  assign n3851 = gpio_writeena & gba_on;
  assign n3852 = gpio_writeena & gba_on;
  assign n3853 = gpio_writeena & gba_on;
  assign n3854 = gpio_writeena & gba_on;
  assign n3855 = gpio_writeena & gba_on;
  assign n3856 = gpio_writeena & gba_on;
  assign n3858 = gba_on ? n3837 : 1'b0;
  assign n3859 = gpio_writeena & gba_on;
  assign n3861 = gba_on ? n3840 : 1'b0;
  assign n3864 = reset ? 1'b0 : n3843;
  assign n3866 = reset ? n4336 : n3533;
  assign n3867 = reset ? rtc_saveloaded : n3845;
  assign n3869 = reset ? 1'b0 : n3825;
  assign n3870 = reset ? n3492 : n3826;
  assign n3871 = reset ? n3490 : n3827;
  assign n3872 = reset ? n3491 : n3828;
  assign n3873 = reset ? n3489 : n3829;
  assign n3874 = reset ? n3487 : n3830;
  assign n3875 = reset ? n3488 : n3831;
  assign n3876 = reset ? savestate_gpiobits : n3832;
  assign n3877 = reset ? n3486 : n3833;
  assign n3878 = reset ? data : n3834;
  assign n3880 = reset ? 1'b0 : n3835;
  assign n3882 = reset ? 1'b0 : n3858;
  assign n3884 = reset ? savectl : n3838;
  assign n3886 = reset ? 1'b0 : n3861;
  assign n3915 = ~rtc_change;
  assign n3923 = {5'b0, secondcount};  // uext
  assign n3925 = n3923 + 32'b00000000000000000000000000000001;
  assign n3926 = n3925[26:0];  // trunc
  assign n3927 = ~rtc_saveloaded_1;
  assign n3928 = rtc_saveloaded & n3927;
  assign n3929 = $unsigned(rtc_timestamp) > $unsigned(rtc_timestampsaved);
  assign n3930 = rtc_timestamp - rtc_timestampsaved;
  assign n3931 = n3929 ? n3930 : diffseconds;
  assign n3932 = rtc_savedtimein[41:34]; // extract
  assign n3933 = rtc_savedtimein[33:29]; // extract
  assign n3934 = rtc_savedtimein[28:23]; // extract
  assign n3935 = rtc_savedtimein[22:20]; // extract
  assign n3936 = rtc_savedtimein[19:14]; // extract
  assign n3937 = rtc_savedtimein[13:7]; // extract
  assign n3938 = rtc_savedtimein[6:0]; // extract
  assign n3939 = data[55:48]; // extract
  assign n3940 = data[44:40]; // extract
  assign n3941 = data[37:32]; // extract
  assign n3942 = data[26:24]; // extract
  assign n3943 = data[21:16]; // extract
  assign n3944 = data[14:8]; // extract
  assign n3945 = data[6:0]; // extract
  assign n3946 = tm_year[7:4]; // extract
  assign n3948 = $unsigned(n3946) > $unsigned(4'b1001);
  assign n3952 = n3948 ? 1'b1 : 1'b0;
  assign n3953 = tm_year[7:4]; // extract
  assign n3954 = n3948 ? 4'b0000 : n3953;
  assign n3955 = tm_year[3:0]; // extract
  assign n3957 = $unsigned(n3955) > $unsigned(4'b1001);
  assign n3959 = tm_year[7:4]; // extract
  assign n3961 = n3959 + 4'b0001;
  assign n3963 = n3957 ? 1'b1 : n3952;
  assign n3964 = {n3961, 4'b0000};
  assign n3965 = tm_year[3:0]; // extract
  assign n3966 = {n3954, n3965};
  assign n3967 = n3957 ? n3964 : n3966;
  assign n3969 = $unsigned(tm_mon) > $unsigned(5'b10010);
  assign n3970 = tm_year[3:0]; // extract
  assign n3972 = n3970 + 4'b0001;
  assign n3974 = n3969 ? 1'b1 : n3963;
  assign n3975 = n3967[3:0]; // extract
  assign n3976 = n3969 ? n3972 : n3975;
  assign n3977 = n3967[7:4]; // extract
  assign n3979 = n3969 ? 5'b00001 : tm_mon;
  assign n3980 = tm_mon[3:0]; // extract
  assign n3982 = $unsigned(n3980) > $unsigned(4'b1001);
  assign n3986 = n3982 ? 1'b1 : n3974;
  assign n3987 = {1'b1, 4'b0000};
  assign n3988 = n3982 ? n3987 : n3979;
  assign n3990 = $unsigned(tm_mday) > $unsigned(6'b110001);
  assign n3991 = tm_mon[3:0]; // extract
  assign n3993 = n3991 + 4'b0001;
  assign n3995 = n3990 ? 1'b1 : n3986;
  assign n3996 = n3988[3:0]; // extract
  assign n3997 = n3990 ? n3993 : n3996;
  assign n3999 = n3990 ? 6'b000001 : tm_mday;
  assign n4001 = tm_mon == 5'b00001;
  assign n4003 = $unsigned(tm_mday) > $unsigned(6'b101000);
  assign n4004 = tm_mon[3:0]; // extract
  assign n4006 = n4004 + 4'b0001;
  assign n4008 = n4003 ? 1'b1 : n3986;
  assign n4009 = n3988[3:0]; // extract
  assign n4010 = n4003 ? n4006 : n4009;
  assign n4012 = n4003 ? 6'b000001 : tm_mday;
  assign n4014 = tm_mon == 5'b00010;
  assign n4016 = $unsigned(tm_mday) > $unsigned(6'b110001);
  assign n4017 = tm_mon[3:0]; // extract
  assign n4019 = n4017 + 4'b0001;
  assign n4021 = n4016 ? 1'b1 : n3986;
  assign n4022 = n3988[3:0]; // extract
  assign n4023 = n4016 ? n4019 : n4022;
  assign n4025 = n4016 ? 6'b000001 : tm_mday;
  assign n4027 = tm_mon == 5'b00011;
  assign n4029 = $unsigned(tm_mday) > $unsigned(6'b110000);
  assign n4030 = tm_mon[3:0]; // extract
  assign n4032 = n4030 + 4'b0001;
  assign n4034 = n4029 ? 1'b1 : n3986;
  assign n4035 = n3988[3:0]; // extract
  assign n4036 = n4029 ? n4032 : n4035;
  assign n4038 = n4029 ? 6'b000001 : tm_mday;
  assign n4040 = tm_mon == 5'b00100;
  assign n4042 = $unsigned(tm_mday) > $unsigned(6'b110001);
  assign n4043 = tm_mon[3:0]; // extract
  assign n4045 = n4043 + 4'b0001;
  assign n4047 = n4042 ? 1'b1 : n3986;
  assign n4048 = n3988[3:0]; // extract
  assign n4049 = n4042 ? n4045 : n4048;
  assign n4051 = n4042 ? 6'b000001 : tm_mday;
  assign n4053 = tm_mon == 5'b00101;
  assign n4055 = $unsigned(tm_mday) > $unsigned(6'b110000);
  assign n4056 = tm_mon[3:0]; // extract
  assign n4058 = n4056 + 4'b0001;
  assign n4060 = n4055 ? 1'b1 : n3986;
  assign n4061 = n3988[3:0]; // extract
  assign n4062 = n4055 ? n4058 : n4061;
  assign n4064 = n4055 ? 6'b000001 : tm_mday;
  assign n4066 = tm_mon == 5'b00110;
  assign n4068 = $unsigned(tm_mday) > $unsigned(6'b110001);
  assign n4069 = tm_mon[3:0]; // extract
  assign n4071 = n4069 + 4'b0001;
  assign n4073 = n4068 ? 1'b1 : n3986;
  assign n4074 = n3988[3:0]; // extract
  assign n4075 = n4068 ? n4071 : n4074;
  assign n4077 = n4068 ? 6'b000001 : tm_mday;
  assign n4079 = tm_mon == 5'b00111;
  assign n4081 = $unsigned(tm_mday) > $unsigned(6'b110001);
  assign n4082 = tm_mon[3:0]; // extract
  assign n4084 = n4082 + 4'b0001;
  assign n4086 = n4081 ? 1'b1 : n3986;
  assign n4087 = n3988[3:0]; // extract
  assign n4088 = n4081 ? n4084 : n4087;
  assign n4090 = n4081 ? 6'b000001 : tm_mday;
  assign n4092 = tm_mon == 5'b01000;
  assign n4094 = $unsigned(tm_mday) > $unsigned(6'b110000);
  assign n4095 = tm_mon[3:0]; // extract
  assign n4097 = n4095 + 4'b0001;
  assign n4099 = n4094 ? 1'b1 : n3986;
  assign n4100 = n3988[3:0]; // extract
  assign n4101 = n4094 ? n4097 : n4100;
  assign n4103 = n4094 ? 6'b000001 : tm_mday;
  assign n4105 = tm_mon == 5'b01001;
  assign n4107 = $unsigned(tm_mday) > $unsigned(6'b110001);
  assign n4108 = tm_mon[3:0]; // extract
  assign n4110 = n4108 + 4'b0001;
  assign n4112 = n4107 ? 1'b1 : n3986;
  assign n4113 = n3988[3:0]; // extract
  assign n4114 = n4107 ? n4110 : n4113;
  assign n4116 = n4107 ? 6'b000001 : tm_mday;
  assign n4118 = tm_mon == 5'b10000;
  assign n4120 = $unsigned(tm_mday) > $unsigned(6'b110000);
  assign n4121 = tm_mon[3:0]; // extract
  assign n4123 = n4121 + 4'b0001;
  assign n4125 = n4120 ? 1'b1 : n3986;
  assign n4126 = n3988[3:0]; // extract
  assign n4127 = n4120 ? n4123 : n4126;
  assign n4129 = n4120 ? 6'b000001 : tm_mday;
  assign n4131 = tm_mon == 5'b10001;
  assign n4133 = $unsigned(tm_mday) > $unsigned(6'b110001);
  assign n4134 = tm_mon[3:0]; // extract
  assign n4136 = n4134 + 4'b0001;
  assign n4138 = n4133 ? 1'b1 : n3986;
  assign n4139 = n3988[3:0]; // extract
  assign n4140 = n4133 ? n4136 : n4139;
  assign n4142 = n4133 ? 6'b000001 : tm_mday;
  assign n4144 = tm_mon == 5'b10010;
  assign n4145 = {n4144, n4131, n4118, n4105, n4092, n4079, n4066, n4053, n4040, n4027, n4014, n4001};
  always @*
    case (n4145)
      12'b100000000000: n4146 = n4138;
      12'b010000000000: n4146 = n4125;
      12'b001000000000: n4146 = n4112;
      12'b000100000000: n4146 = n4099;
      12'b000010000000: n4146 = n4086;
      12'b000001000000: n4146 = n4073;
      12'b000000100000: n4146 = n4060;
      12'b000000010000: n4146 = n4047;
      12'b000000001000: n4146 = n4034;
      12'b000000000100: n4146 = n4021;
      12'b000000000010: n4146 = n4008;
      12'b000000000001: n4146 = n3995;
      default: n4146 = n3986;
    endcase
  assign n4147 = n3988[3:0]; // extract
  always @*
    case (n4145)
      12'b100000000000: n4148 = n4140;
      12'b010000000000: n4148 = n4127;
      12'b001000000000: n4148 = n4114;
      12'b000100000000: n4148 = n4101;
      12'b000010000000: n4148 = n4088;
      12'b000001000000: n4148 = n4075;
      12'b000000100000: n4148 = n4062;
      12'b000000010000: n4148 = n4049;
      12'b000000001000: n4148 = n4036;
      12'b000000000100: n4148 = n4023;
      12'b000000000010: n4148 = n4010;
      12'b000000000001: n4148 = n3997;
      default: n4148 = n4147;
    endcase
  assign n4149 = n3988[4]; // extract
  always @*
    case (n4145)
      12'b100000000000: n4150 = n4142;
      12'b010000000000: n4150 = n4129;
      12'b001000000000: n4150 = n4116;
      12'b000100000000: n4150 = n4103;
      12'b000010000000: n4150 = n4090;
      12'b000001000000: n4150 = n4077;
      12'b000000100000: n4150 = n4064;
      12'b000000010000: n4150 = n4051;
      12'b000000001000: n4150 = n4038;
      12'b000000000100: n4150 = n4025;
      12'b000000000010: n4150 = n4012;
      12'b000000000001: n4150 = n3999;
      default: n4150 = tm_mday;
    endcase
  assign n4151 = tm_mday[3:0]; // extract
  assign n4153 = $unsigned(n4151) > $unsigned(4'b1001);
  assign n4155 = tm_mday[5:4]; // extract
  assign n4157 = n4155 + 2'b01;
  assign n4159 = n4153 ? 1'b1 : n4146;
  assign n4160 = {n4157, 4'b0000};
  assign n4161 = n4153 ? n4160 : n4150;
  assign n4163 = $unsigned(tm_wday) > $unsigned(3'b110);
  assign n4165 = n4163 ? 1'b1 : n4159;
  assign n4167 = n4163 ? 3'b000 : tm_wday;
  assign n4169 = $unsigned(tm_hour) > $unsigned(6'b100011);
  assign n4171 = tm_wday + 3'b001;
  assign n4172 = tm_mday[3:0]; // extract
  assign n4174 = n4172 + 4'b0001;
  assign n4176 = n4169 ? 1'b1 : n4165;
  assign n4177 = n4161[3:0]; // extract
  assign n4178 = n4169 ? n4174 : n4177;
  assign n4179 = n4161[5:4]; // extract
  assign n4180 = n4169 ? n4171 : n4167;
  assign n4182 = n4169 ? 6'b000000 : tm_hour;
  assign n4183 = tm_hour[3:0]; // extract
  assign n4185 = $unsigned(n4183) > $unsigned(4'b1001);
  assign n4187 = tm_hour[5:4]; // extract
  assign n4189 = n4187 + 2'b01;
  assign n4191 = n4185 ? 1'b1 : n4176;
  assign n4192 = {n4189, 4'b0000};
  assign n4193 = n4185 ? n4192 : n4182;
  assign n4194 = tm_min[6:4]; // extract
  assign n4196 = $unsigned(n4194) > $unsigned(3'b101);
  assign n4198 = tm_hour[3:0]; // extract
  assign n4200 = n4198 + 4'b0001;
  assign n4202 = n4196 ? 1'b1 : n4191;
  assign n4203 = n4193[3:0]; // extract
  assign n4204 = n4196 ? n4200 : n4203;
  assign n4205 = n4193[5:4]; // extract
  assign n4206 = tm_min[6:4]; // extract
  assign n4207 = n4196 ? 3'b000 : n4206;
  assign n4208 = tm_min[3:0]; // extract
  assign n4210 = $unsigned(n4208) > $unsigned(4'b1001);
  assign n4212 = tm_min[6:4]; // extract
  assign n4214 = n4212 + 3'b001;
  assign n4216 = n4210 ? 1'b1 : n4202;
  assign n4217 = {n4214, 4'b0000};
  assign n4218 = tm_min[3:0]; // extract
  assign n4219 = {n4207, n4218};
  assign n4220 = n4210 ? n4217 : n4219;
  assign n4221 = tm_sec[6:4]; // extract
  assign n4223 = $unsigned(n4221) > $unsigned(3'b101);
  assign n4225 = tm_min[3:0]; // extract
  assign n4227 = n4225 + 4'b0001;
  assign n4229 = n4223 ? 1'b1 : n4216;
  assign n4230 = n4220[3:0]; // extract
  assign n4231 = n4223 ? n4227 : n4230;
  assign n4232 = n4220[6:4]; // extract
  assign n4233 = tm_sec[6:4]; // extract
  assign n4234 = n4223 ? 3'b000 : n4233;
  assign n4235 = tm_sec[3:0]; // extract
  assign n4237 = $unsigned(n4235) > $unsigned(4'b1001);
  assign n4239 = tm_sec[6:4]; // extract
  assign n4241 = n4239 + 3'b001;
  assign n4243 = n4237 ? 1'b1 : n4229;
  assign n4244 = {n4241, 4'b0000};
  assign n4245 = tm_sec[3:0]; // extract
  assign n4246 = {n4234, n4245};
  assign n4247 = n4237 ? n4244 : n4246;
  assign n4248 = {5'b0, secondcount};  // uext
  assign n4250 = $signed(n4248) >= $signed(32'b00000101111101011110000011111111);
  assign n4252 = rtc_timestamp + 32'b00000000000000000000000000000001;
  assign n4253 = tm_sec[3:0]; // extract
  assign n4255 = n4253 + 4'b0001;
  assign n4257 = $unsigned(diffseconds) > $unsigned(32'b00000000000000000000000000000000);
  assign n4258 = ~rtc_change;
  assign n4259 = n4258 & n4257;
  assign n4261 = diffseconds - 32'b00000000000000000000000000000001;
  assign n4262 = tm_sec[3:0]; // extract
  assign n4264 = n4262 + 4'b0001;
  assign n4266 = n4259 ? 1'b1 : n4243;
  assign n4267 = n4259 ? n4261 : diffseconds;
  assign n4268 = n4247[3:0]; // extract
  assign n4269 = n4259 ? n4264 : n4268;
  assign n4271 = n4250 ? 1'b1 : n4266;
  assign n4272 = n4250 ? n4252 : rtc_timestamp;
  assign n4273 = n4250 ? diffseconds : n4267;
  assign n4275 = n4250 ? 27'b000000000000000000000000000 : n3926;
  assign n4276 = n4250 ? n4255 : n4269;
  assign n4277 = n4247[6:4]; // extract
  assign n4279 = savertc_next ? 1'b0 : n4271;
  assign n4280 = savertc_next ? rtc_timestamp : n4272;
  assign n4281 = savertc_next ? diffseconds : n4273;
  assign n4282 = savertc_next ? n3926 : n4275;
  assign n4283 = {n3977, n3976};
  assign n4284 = savertc_next ? n3939 : n4283;
  assign n4285 = {n4149, n4148};
  assign n4286 = savertc_next ? n3940 : n4285;
  assign n4287 = {n4179, n4178};
  assign n4288 = savertc_next ? n3941 : n4287;
  assign n4289 = savertc_next ? n3942 : n4180;
  assign n4290 = {n4205, n4204};
  assign n4291 = savertc_next ? n3943 : n4290;
  assign n4292 = {n4232, n4231};
  assign n4293 = savertc_next ? n3944 : n4292;
  assign n4294 = {n4277, n4276};
  assign n4295 = savertc_next ? n3945 : n4294;
  assign n4297 = n3928 ? 1'b0 : n4279;
  assign n4299 = n3928 ? rtc_timestamp : n4280;
  assign n4300 = n3928 ? n3931 : n4281;
  assign n4301 = n3928 ? n3926 : n4282;
  assign n4302 = n3928 ? n3932 : n4284;
  assign n4303 = n3928 ? n3933 : n4286;
  assign n4304 = n3928 ? n3934 : n4288;
  assign n4305 = n3928 ? n3935 : n4289;
  assign n4306 = n3928 ? n3936 : n4291;
  assign n4307 = n3928 ? n3937 : n4293;
  assign n4308 = n3928 ? n3938 : n4295;
  assign n4309 = rtc_timestampnew != rtc_timestampnew_1;
  assign n4310 = n4309 ? rtc_timestampin : n4299;
  assign n4332 = {state, selected, retval, enable, datalen, command, clockslow};
  assign n4333 = n3413 | n3416;
  assign n4334 = {buf_tm_year, buf_tm_mon, buf_tm_mday, buf_tm_wday, buf_tm_hour, buf_tm_min, buf_tm_sec};
  always @(posedge clk100)
    n4335 <= n3864;
  initial
    n4335 = 1'b0;
  always @(posedge clk100)
    n4336 <= n3866;
  always @(posedge clk100)
    n4337 <= n3867;
  initial
    n4337 = 1'b0;
  always @(posedge clk100)
    n4338 <= n3869;
  initial
    n4338 = 1'b0;
  always @(posedge clk100)
    n4339 <= n3870;
  initial
    n4339 = 2'b00;
  always @(posedge clk100)
    n4340 <= n3871;
  always @(posedge clk100)
    n4341 <= n3872;
  always @(posedge clk100)
    n4342 <= n3873;
  always @(posedge clk100)
    n4343 <= n3874;
  always @(posedge clk100)
    n4344 <= n3875;
  always @(posedge clk100)
    n4345 <= n3876;
  always @(posedge clk100)
    n4346 <= n3877;
  always @(posedge clk100)
    n4347 <= n3878;
  initial
    n4347 = 56'b00000000000000000000000000000000000000000000000000000000;
  always @(posedge clk100)
    n4348 <= n3485;
  always @(posedge clk100)
    n4349 <= n3452;
  always @(posedge clk100)
    n4350 <= n3474;
  always @(posedge clk100)
    n4351 <= rtc_timestampnew;
  initial
    n4351 = 1'b0;
  always @(posedge clk100)
    n4352 <= n3880;
  initial
    n4352 = 1'b0;
  always @(posedge clk100)
    n4353 <= n3882;
  initial
    n4353 = 1'b0;
  always @(posedge clk100)
    n4354 <= n4297;
  initial
    n4354 = 1'b0;
  always @(posedge clk100)
    n4355 <= rtc_saveloaded;
  initial
    n4355 = 1'b0;
  always @(posedge clk100)
    n4356 <= n3884;
  initial
    n4356 = 1'b0;
  always @(posedge clk100)
    n4357 <= n3886;
  initial
    n4357 = 1'b0;
  assign n4358 = savectl_next ? n3425 : ctlval;
  always @(posedge clk100)
    n4359 <= n4358;
  initial
    n4359 = 8'b01000000;
  always @(posedge clk100)
    n4360 <= n4310;
  always @(posedge clk100)
    n4361 <= n4300;
  initial
    n4361 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n4362 <= n4301;
  initial
    n4362 = 27'b000000000000000000000000000;
  always @(posedge clk100)
    n4363 <= n4302;
  initial
    n4363 = 8'b00001001;
  always @(posedge clk100)
    n4364 <= n4303;
  initial
    n4364 = 5'b10010;
  always @(posedge clk100)
    n4365 <= n4304;
  initial
    n4365 = 6'b110001;
  always @(posedge clk100)
    n4366 <= n4305;
  initial
    n4366 = 3'b110;
  always @(posedge clk100)
    n4367 <= n4306;
  initial
    n4367 = 6'b100011;
  always @(posedge clk100)
    n4368 <= n4307;
  initial
    n4368 = 7'b1011001;
  always @(posedge clk100)
    n4369 <= n4308;
  initial
    n4369 = 7'b1000101;
  assign n4370 = n3915 ? tm_year : buf_tm_year;
  always @(posedge clk100)
    n4371 <= n4370;
  assign n4372 = n3915 ? tm_mon : buf_tm_mon;
  always @(posedge clk100)
    n4373 <= n4372;
  assign n4374 = n3915 ? tm_mday : buf_tm_mday;
  always @(posedge clk100)
    n4375 <= n4374;
  assign n4376 = n3915 ? tm_wday : buf_tm_wday;
  always @(posedge clk100)
    n4377 <= n4376;
  assign n4378 = n3915 ? tm_hour : buf_tm_hour;
  always @(posedge clk100)
    n4379 <= n4378;
  assign n4380 = n3915 ? tm_min : buf_tm_min;
  always @(posedge clk100)
    n4381 <= n4380;
  assign n4382 = n3915 ? tm_sec : buf_tm_sec;
  always @(posedge clk100)
    n4383 <= n4382;
  assign n4384 = gyrosensor[n3507 * 1 +: 1]; //(Bmux)
  assign n4385 = command[n3590 * 1 +: 1]; //(Bmux)
  assign n4386 = n3584[2]; // extract
  assign n4387 = ~n4386;
  assign n4388 = n3584[1]; // extract
  assign n4389 = ~n4388;
  assign n4390 = n4387 & n4389;
  assign n4391 = n4387 & n4388;
  assign n4392 = n4386 & n4389;
  assign n4393 = n4386 & n4388;
  assign n4394 = n3584[0]; // extract
  assign n4395 = ~n4394;
  assign n4396 = n4390 & n4395;
  assign n4397 = n4390 & n4394;
  assign n4398 = n4391 & n4395;
  assign n4399 = n4391 & n4394;
  assign n4400 = n4392 & n4395;
  assign n4401 = n4392 & n4394;
  assign n4402 = n4393 & n4395;
  assign n4403 = n4393 & n4394;
  assign n4404 = command[0]; // extract
  assign n4405 = n4396 ? n3594 : n4404;
  assign n4406 = command[1]; // extract
  assign n4407 = n4397 ? n3594 : n4406;
  assign n4408 = command[2]; // extract
  assign n4409 = n4398 ? n3594 : n4408;
  assign n4410 = command[3]; // extract
  assign n4411 = n4399 ? n3594 : n4410;
  assign n4412 = command[4]; // extract
  assign n4413 = n4400 ? n3594 : n4412;
  assign n4414 = command[5]; // extract
  assign n4415 = n4401 ? n3594 : n4414;
  assign n4416 = command[6]; // extract
  assign n4417 = n4402 ? n3594 : n4416;
  assign n4418 = command[7]; // extract
  assign n4419 = n4403 ? n3594 : n4418;
  assign n4420 = {n4419, n4417, n4415, n4413, n4411, n4409, n4407, n4405};
  assign n4421 = {n3681, n3683};
  assign n4423 = {8'bX, data};
  assign n4424 = n4423[n4421 * 1 +: 1]; //(Bmux)
  assign n4425 = data[55:1]; // extract
  assign n4427 = {9'bX, n4425};
  assign n4428 = n4427[n3722 * 8 +: 8]; //(Bmux)
  assign n4429 = n4428[6:0]; // extract
  assign n4430 = n3713[2]; // extract
  assign n4431 = ~n4430;
  assign n4432 = n3713[1]; // extract
  assign n4433 = ~n4432;
  assign n4434 = n4431 & n4433;
  assign n4435 = n4431 & n4432;
  assign n4436 = n4430 & n4433;
  assign n4437 = n4430 & n4432;
  assign n4438 = n3713[0]; // extract
  assign n4439 = ~n4438;
  assign n4440 = n4434 & n4439;
  assign n4441 = n4434 & n4438;
  assign n4442 = n4435 & n4439;
  assign n4443 = n4435 & n4438;
  assign n4444 = n4436 & n4439;
  assign n4445 = n4436 & n4438;
  assign n4446 = n4437 & n4439;
  assign n4447 = data[7:0]; // extract
  assign n4448 = n4440 ? n3725 : n4447;
  assign n4449 = data[15:8]; // extract
  assign n4450 = n4441 ? n3725 : n4449;
  assign n4451 = data[23:16]; // extract
  assign n4452 = n4442 ? n3725 : n4451;
  assign n4453 = data[31:24]; // extract
  assign n4454 = n4443 ? n3725 : n4453;
  assign n4455 = data[39:32]; // extract
  assign n4456 = n4444 ? n3725 : n4455;
  assign n4457 = data[47:40]; // extract
  assign n4458 = n4445 ? n3725 : n4457;
  assign n4459 = data[55:48]; // extract
  assign n4460 = n4446 ? n3725 : n4459;
  assign n4461 = {n4460, n4458, n4456, n4454, n4452, n4450, n4448};
  initial n4336 = 0;
  initial n4340 = 0;
  initial n4341 = 0;
  initial n4342 = 0;
  initial n4343 = 0;
  initial n4344 = 0;
  initial n4345 = 0;
  initial n4346 = 0;
  initial n4348 = 0;
  initial n4349 = 0;
  initial n4350 = 0;
  initial n4360 = 0;
  initial n4371 = 0;
  initial n4373 = 0;
  initial n4375 = 0;
  initial n4377 = 0;
  initial n4379 = 0;
  initial n4381 = 0;
  initial n4383 = 0;
endmodule
