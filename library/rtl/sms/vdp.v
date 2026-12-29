// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module vdp_Bbehavioral_7
  (input  clk_sys,
   input  ce_vdp,
   input  ce_pix,
   input  ce_sp,
   input  gg,
   input  ggres,
   input  se_bank,
   input  sp64,
   input  hl,
   input  mask_line_irq,
   input  capture_cpu_edges,
   input  legacy_ext_nt,
   input  rd_n,
   input  wr_n,
   output irq_n,
   input  wr_direct,
   input  [5:0] a_direct,
   input  [7:0] a,
   input  [7:0] d_in,
   output [7:0] d_out,
   input  [8:0] x,
   input  [8:0] y,
   input  [7:0] vcounter_cpu,
   output [11:0] color,
   input  palettemode,
   output y1,
   output mask_column,
   input  black_column,
   output smode_m1,
   output smode_m2,
   output smode_m3,
   output smode_m4,
   input  ysj_quirk,
   input  reset_n,
   output [127:0] ss_regs_out,
   input  [127:0] ss_regs_in,
   input  ss_regs_set,
   output [383:0] ss_cram_out,
   input  ss_cram_wr,
   input  [4:0] ss_cram_a,
   input  [11:0] ss_cram_d,
   input  ss_vram_en,
   input  [14:0] ss_vram_a,
   output [7:0] ss_vram_d,
   input  ss_vram_we,
   input  [14:0] ss_vram_wa,
   input  [7:0] ss_vram_wd);
  wire old_rd_n;
  wire old_wr_n;
  wire old_hl;
  wire old_wr_direct;
  wire data_write;
  wire address_ff;
  wire to_cram;
  wire spr_collide;
  wire spr_overflow;
  wire [14:0] vram_cpu_a;
  wire [13:0] xram_cpu_a;
  wire vram_cpu_we;
  wire cram_cpu_we;
  wire [7:0] vram_cpu_d_out;
  wire [7:0] vram_cpu_d_out_raw;
  wire [7:0] vram_cpu_d_outl;
  wire [7:0] cpu_write_data;
  wire xram_cpu_a_incr;
  wire xram_cpu_read;
  wire [14:0] vram_porta_address;
  wire vram_porta_wren;
  wire [7:0] vram_porta_data;
  wire [13:0] vram_vdp_a;
  wire [7:0] vram_vdp_d;
  wire [4:0] cram_vdp_a;
  wire [11:0] cram_vdp_d;
  wire [4:0] cram_vdp_a_in;
  wire [11:0] cram_vdp_d_in;
  wire display_on;
  wire disable_hscroll;
  wire disable_vscroll;
  wire mask_column0;
  wire [3:0] overscan;
  wire irq_frame_en;
  wire irq_line_en;
  wire [7:0] irq_line_count;
  wire [3:0] bg_address;
  wire [2:0] m2mg_address;
  wire [7:0] m2ct_address;
  wire [7:0] bg_scroll_x;
  wire [7:0] bg_scroll_x_latched;
  wire [7:0] bg_scroll_y;
  wire [6:0] spr_address;
  wire spr_shift;
  wire spr_tall;
  wire spr_wide;
  wire [2:0] spr_high_bits;
  wire [3:0] legacy_fg_color;
  wire last_x0;
  wire reset_flags;
  wire [2:0] irq_delay;
  wire collide_flag;
  wire [13:0] xspr_collide_shift;
  wire overflow_flag;
  wire line_overflow;
  wire [7:0] hbl_counter;
  wire vbl_irq;
  wire hbl_irq;
  wire [7:0] latched_x;
  wire [7:0] cram_latch;
  wire mode_m1;
  wire mode_m2;
  wire mode_m3;
  wire mode_m4;
  wire xmode_m1;
  wire xmode_m3;
  wire xmode_m4;
  wire n2964;
  wire n2965;
  wire [11:0] \vdp_main_inst.color ;
  wire \vdp_main_inst.y1 ;
  wire [14:0] n2972;
  wire [14:0] n2973;
  wire n2974;
  wire n2975;
  wire n2976;
  wire [7:0] n2977;
  wire [14:0] n2978;
  localparam [7:0] n2979 = 8'b00000000;
  localparam n2980 = 1'b0;
  wire [383:0] \vdp_cram_inst.ss_d ;
  wire [4:0] n2985;
  wire n2986;
  wire [4:0] n2987;
  wire [4:0] n2988;
  wire [1:0] n2989;
  wire [1:0] n2990;
  wire [3:0] n2991;
  wire [1:0] n2992;
  wire [5:0] n2993;
  wire [1:0] n2994;
  wire [7:0] n2995;
  wire [1:0] n2996;
  wire [9:0] n2997;
  wire [1:0] n2998;
  wire [11:0] n2999;
  wire n3000;
  wire [11:0] n3001;
  wire [3:0] n3002;
  wire [11:0] n3003;
  wire n3004;
  wire n3005;
  wire n3006;
  wire n3007;
  wire n3008;
  wire n3009;
  wire n3010;
  wire n3012;
  wire n3013;
  wire n3014;
  wire n3016;
  wire [6:0] n3017;
  wire [14:0] n3018;
  wire [14:0] n3019;
  wire [14:0] n3020;
  wire n3022;
  wire n3025;
  wire n3027;
  wire n3028;
  wire n3032;
  wire n3034;
  wire n3035;
  wire n3036;
  wire n3037;
  wire n3038;
  wire n3039;
  wire n3040;
  wire n3041;
  wire n3042;
  wire n3043;
  wire n3044;
  wire n3045;
  wire n3046;
  wire [3:0] n3047;
  wire [2:0] n3048;
  wire [7:0] n3049;
  wire [7:0] n3050;
  wire [7:0] n3051;
  wire [6:0] n3052;
  wire [2:0] n3053;
  wire [3:0] n3054;
  wire [3:0] n3055;
  wire [7:0] n3056;
  wire [13:0] n3057;
  wire n3058;
  wire n3059;
  wire [7:0] n3060;
  wire [7:0] n3061;
  wire n3062;
  wire n3063;
  wire n3064;
  wire n3066;
  wire n3067;
  wire n3068;
  wire [13:0] n3069;
  wire [7:0] n3070;
  wire [7:0] n3071;
  wire n3073;
  wire n3074;
  wire n3075;
  wire n3076;
  wire n3077;
  wire n3078;
  wire [3:0] n3079;
  wire n3080;
  wire n3081;
  wire [7:0] n3082;
  wire [3:0] n3083;
  wire [2:0] n3084;
  wire [7:0] n3085;
  wire [7:0] n3086;
  wire [7:0] n3087;
  wire [6:0] n3088;
  wire n3089;
  wire n3090;
  wire n3091;
  wire [2:0] n3092;
  wire [3:0] n3093;
  wire n3095;
  wire [7:0] n3096;
  wire n3097;
  wire n3098;
  wire n3099;
  wire n3100;
  wire n3101;
  wire n3102;
  wire [7:0] n3103;
  wire n3105;
  wire n3106;
  wire n3107;
  wire n3108;
  wire n3109;
  wire n3112;
  wire [7:0] n3113;
  wire n3114;
  wire n3115;
  wire n3116;
  wire n3117;
  wire n3118;
  wire n3119;
  wire n3120;
  wire [7:0] n3121;
  wire n3122;
  wire [5:0] n3123;
  wire [1:0] n3124;
  wire n3126;
  wire [1:0] n3127;
  wire n3129;
  wire n3131;
  wire [1:0] n3132;
  wire [3:0] n3133;
  wire [5:0] n3134;
  wire n3135;
  wire n3136;
  wire n3137;
  wire n3138;
  wire n3139;
  wire n3140;
  wire n3141;
  wire n3143;
  wire n3144;
  wire n3145;
  wire n3146;
  wire n3147;
  wire n3148;
  wire n3149;
  wire n3151;
  wire [3:0] n3152;
  wire n3154;
  wire [7:0] n3155;
  wire n3157;
  wire [2:0] n3158;
  wire n3160;
  wire [6:0] n3161;
  wire n3163;
  wire [2:0] n3164;
  wire n3166;
  wire [3:0] n3167;
  wire [3:0] n3168;
  wire n3170;
  wire [7:0] n3171;
  wire n3173;
  wire [7:0] n3174;
  wire n3176;
  wire [7:0] n3177;
  wire n3179;
  wire [10:0] n3180;
  reg n3181;
  reg n3182;
  reg n3183;
  reg n3184;
  reg [3:0] n3185;
  reg n3186;
  reg n3187;
  reg [7:0] n3188;
  reg [3:0] n3189;
  reg [2:0] n3190;
  reg [7:0] n3191;
  reg [7:0] n3192;
  reg [7:0] n3193;
  reg [6:0] n3194;
  reg n3195;
  reg n3196;
  reg n3197;
  reg [2:0] n3198;
  reg [3:0] n3199;
  reg n3200;
  reg n3201;
  reg n3202;
  reg n3203;
  wire n3204;
  wire [7:0] n3205;
  wire [7:0] n3206;
  wire [5:0] n3207;
  wire [5:0] n3208;
  wire n3209;
  wire n3210;
  wire n3211;
  wire n3212;
  wire n3213;
  wire [3:0] n3214;
  wire n3215;
  wire n3216;
  wire [7:0] n3217;
  wire [3:0] n3218;
  wire [2:0] n3219;
  wire [7:0] n3220;
  wire [7:0] n3221;
  wire [7:0] n3222;
  wire [6:0] n3223;
  wire n3224;
  wire n3225;
  wire n3226;
  wire [2:0] n3227;
  wire [3:0] n3228;
  wire n3229;
  wire n3230;
  wire n3231;
  wire n3232;
  wire n3233;
  wire n3235;
  wire n3237;
  wire n3238;
  wire [13:0] n3239;
  wire [13:0] n3240;
  wire [7:0] n3241;
  wire [7:0] n3242;
  wire n3244;
  wire n3245;
  wire n3246;
  wire n3247;
  wire n3248;
  wire n3249;
  wire [3:0] n3250;
  wire n3251;
  wire n3252;
  wire [7:0] n3253;
  wire [3:0] n3254;
  wire [2:0] n3255;
  wire [7:0] n3256;
  wire [7:0] n3257;
  wire [7:0] n3258;
  wire [6:0] n3259;
  wire n3260;
  wire n3261;
  wire n3262;
  wire [2:0] n3263;
  wire [3:0] n3264;
  wire n3265;
  wire n3266;
  wire n3267;
  wire n3268;
  wire n3269;
  wire n3270;
  wire n3271;
  wire [1:0] n3272;
  wire n3273;
  wire [2:0] n3274;
  wire n3276;
  wire n3278;
  wire n3280;
  wire n3283;
  wire [3:0] n3284;
  wire [4:0] n3285;
  wire [4:0] n3286;
  wire [4:0] n3287;
  wire [4:0] n3288;
  reg [4:0] n3289;
  wire n3290;
  wire n3291;
  wire n3292;
  wire n3293;
  reg n3294;
  wire n3295;
  wire n3296;
  wire n3297;
  wire n3298;
  reg n3299;
  wire n3300;
  wire n3301;
  wire n3302;
  wire n3303;
  reg n3304;
  reg n3307;
  reg n3309;
  reg n3311;
  reg n3313;
  reg n3316;
  wire [13:0] n3318;
  wire [7:0] n3319;
  wire n3321;
  wire [13:0] n3322;
  wire n3323;
  wire n3325;
  wire n3327;
  wire [7:0] n3328;
  wire [7:0] n3329;
  wire n3330;
  wire [13:0] n3331;
  wire [7:0] n3332;
  wire n3333;
  wire n3334;
  wire n3335;
  wire n3337;
  wire [7:0] n3338;
  wire n3339;
  wire n3340;
  wire n3341;
  wire [13:0] n3342;
  wire [7:0] n3343;
  wire n3344;
  wire n3345;
  wire n3346;
  wire n3347;
  wire n3348;
  wire n3349;
  wire n3350;
  wire [3:0] n3351;
  wire n3352;
  wire n3353;
  wire [7:0] n3354;
  wire [3:0] n3355;
  wire [2:0] n3356;
  wire [7:0] n3357;
  wire [7:0] n3358;
  wire [7:0] n3359;
  wire [6:0] n3360;
  wire n3361;
  wire n3362;
  wire n3363;
  wire [2:0] n3364;
  wire [3:0] n3365;
  wire n3366;
  wire n3367;
  wire n3368;
  wire n3369;
  wire n3370;
  wire n3371;
  wire n3373;
  wire n3374;
  wire n3376;
  wire n3378;
  wire n3379;
  wire n3380;
  wire n3382;
  wire n3384;
  wire n3385;
  wire [13:0] n3386;
  wire [7:0] n3387;
  wire [7:0] n3388;
  wire n3389;
  wire n3390;
  wire n3391;
  wire n3392;
  wire n3393;
  wire n3394;
  wire n3395;
  wire n3396;
  wire n3397;
  wire n3398;
  wire n3399;
  wire n3400;
  wire n3401;
  wire n3402;
  wire n3403;
  wire n3404;
  wire n3405;
  wire n3406;
  wire n3407;
  wire n3408;
  wire n3409;
  wire n3410;
  wire n3411;
  wire n3412;
  wire n3413;
  wire n3414;
  wire n3415;
  wire n3532;
  wire n3534;
  wire n3536;
  wire n3537;
  wire n3539;
  wire n3540;
  wire n3541;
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
  wire n3555;
  wire n3557;
  wire n3558;
  wire n3559;
  wire n3565;
  wire [7:0] n3566;
  wire n3567;
  wire n3568;
  wire n3570;
  wire n3571;
  wire n3572;
  wire n3573;
  wire n3574;
  wire n3576;
  wire n3578;
  wire n3579;
  wire n3580;
  wire n3582;
  wire n3583;
  wire n3584;
  wire n3586;
  wire n3587;
  wire n3589;
  wire n3590;
  wire [7:0] n3592;
  wire [7:0] n3593;
  wire n3594;
  wire [7:0] n3595;
  wire n3596;
  wire n3598;
  wire [7:0] n3599;
  wire n3600;
  wire n3601;
  wire n3602;
  wire n3603;
  wire n3604;
  wire [7:0] n3605;
  wire n3606;
  wire [2:0] n3614;
  wire n3615;
  wire n3616;
  wire n3617;
  wire n3618;
  wire n3619;
  wire n3620;
  wire n3621;
  wire n3622;
  wire n3623;
  wire n3624;
  wire n3625;
  wire n3626;
  wire [2:0] n3627;
  wire n3629;
  wire n3632;
  wire n3634;
  wire n3635;
  wire n3637;
  wire n3639;
  wire n3640;
  wire n3642;
  wire n3644;
  wire n3645;
  wire n3646;
  wire n3647;
  wire n3648;
  wire n3650;
  wire n3652;
  wire n3653;
  wire n3655;
  wire n3656;
  wire n3657;
  wire [12:0] n3658;
  wire n3660;
  wire n3662;
  wire n3663;
  wire n3664;
  wire n3666;
  wire n3667;
  wire n3668;
  wire n3669;
  wire n3671;
  wire n3672;
  wire n3673;
  wire n3674;
  wire n3676;
  wire n3678;
  wire n3680;
  wire n3682;
  wire n3683;
  wire n3684;
  wire n3685;
  wire n3686;
  wire n3687;
  wire n3688;
  wire n3689;
  wire n3691;
  wire [2:0] n3693;
  wire n3695;
  wire [2:0] n3696;
  wire n3698;
  wire [2:0] n3700;
  wire n3701;
  wire [2:0] n3702;
  wire n3703;
  wire [13:0] n3704;
  wire [13:0] n3705;
  wire n3706;
  wire n3707;
  wire n3708;
  wire [2:0] n3709;
  wire n3710;
  wire [13:0] n3712;
  wire n3713;
  wire n3714;
  wire n3725;
  wire [7:0] n3726;
  wire n3728;
  wire [7:0] n3729;
  wire n3730;
  wire [7:0] n3731;
  wire [7:0] n3733;
  wire [127:0] n3736;
  reg n3737;
  wire n3738;
  wire n3739;
  wire [7:0] n3740;
  reg [7:0] n3741;
  reg n3742;
  reg n3743;
  reg n3744;
  reg n3745;
  wire n3746;
  wire n3747;
  reg n3748;
  reg n3749;
  wire n3750;
  wire n3751;
  reg n3752;
  wire n3753;
  wire [13:0] n3754;
  reg [13:0] n3755;
  wire n3756;
  wire [7:0] n3757;
  reg [7:0] n3758;
  reg [7:0] n3759;
  wire n3760;
  wire n3761;
  reg n3762;
  reg n3763;
  reg n3764;
  reg n3765;
  reg n3766;
  reg n3767;
  reg [3:0] n3768;
  reg n3769;
  reg n3770;
  reg [7:0] n3771;
  reg [3:0] n3772;
  wire n3773;
  wire [2:0] n3774;
  reg [2:0] n3775;
  wire n3776;
  wire [7:0] n3777;
  reg [7:0] n3778;
  reg [7:0] n3779;
  reg [7:0] n3780;
  reg [7:0] n3781;
  reg [6:0] n3782;
  reg n3783;
  reg n3784;
  reg n3785;
  reg [2:0] n3786;
  reg [3:0] n3787;
  reg n3788;
  reg n3789;
  reg [2:0] n3790;
  reg n3791;
  reg [13:0] n3792;
  reg n3793;
  reg n3794;
  reg [7:0] n3795;
  reg n3796;
  reg n3797;
  wire n3798;
  wire n3799;
  wire [7:0] n3800;
  reg [7:0] n3801;
  wire n3802;
  wire [7:0] n3803;
  reg [7:0] n3804;
  reg n3805;
  reg n3806;
  reg n3807;
  reg n3808;
  assign irq_n = n3737; //(module output)
  assign d_out = n3741; //(module output)
  assign color = \vdp_main_inst.color ; //(module output)
  assign y1 = \vdp_main_inst.y1 ; //(module output)
  assign mask_column = mask_column0; //(module output)
  assign smode_m1 = n3027; //(module output)
  assign smode_m2 = mode_m2; //(module output)
  assign smode_m3 = n3028; //(module output)
  assign smode_m4 = mode_m4; //(module output)
  assign ss_regs_out = n3736; //(module output)
  assign ss_cram_out = \vdp_cram_inst.ss_d ; //(module output)
  assign ss_vram_d = vram_cpu_d_out_raw; //(module output)
  // upstream/rtl/vdp:118
  assign old_rd_n = n3742; // (signal)
  // upstream/rtl/vdp:119
  assign old_wr_n = n3743; // (signal)
  // upstream/rtl/vdp:120
  assign old_hl = n3744; // (signal)
  // upstream/rtl/vdp:121
  assign old_wr_direct = n3745; // (signal)
  // upstream/rtl/vdp:124
  assign data_write = n3748; // (signal)
  // upstream/rtl/vdp:125
  assign address_ff = n3749;
  initial
    n3749 = 1'b0;
  // upstream/rtl/vdp:126
  assign to_cram = n3752;
  // upstream/rtl/vdp:131
  assign vram_cpu_a = n3019; // (signal)
  // upstream/rtl/vdp:132
  assign xram_cpu_a = n3755; // (signal)
  // upstream/rtl/vdp:133
  assign vram_cpu_we = n3014; // (signal)
  // upstream/rtl/vdp:134
  assign cram_cpu_we = n3010; // (signal)
  // upstream/rtl/vdp:135
  assign vram_cpu_d_out = vram_cpu_d_out_raw; // (signal)
  // upstream/rtl/vdp:137
  assign vram_cpu_d_outl = n3758; // (signal)
  // upstream/rtl/vdp:138
  assign cpu_write_data = n3759;
  initial
    n3759 = 8'b00000000;
  // upstream/rtl/vdp:139
  assign xram_cpu_a_incr = n3762;
  // upstream/rtl/vdp:140
  assign xram_cpu_read = n3763;
  initial
    n3763 = 1'b0;
  // upstream/rtl/vdp:143
  assign vram_porta_address = n2972; // (signal)
  // upstream/rtl/vdp:144
  assign vram_porta_wren = n2976; // (signal)
  // upstream/rtl/vdp:145
  assign vram_porta_data = n2977; // (signal)
  // upstream/rtl/vdp:152
  assign cram_vdp_a_in = n2987; // (signal)
  // upstream/rtl/vdp:153
  assign cram_vdp_d_in = n3001; // (signal)
  // upstream/rtl/vdp:156
  assign display_on = n3764;
  initial
    n3764 = 1'b1;
  // upstream/rtl/vdp:157
  assign disable_hscroll = n3765;
  initial
    n3765 = 1'b0;
  // upstream/rtl/vdp:158
  assign disable_vscroll = n3766;
  initial
    n3766 = 1'b0;
  // upstream/rtl/vdp:159
  assign mask_column0 = n3767;
  initial
    n3767 = 1'b0;
  // upstream/rtl/vdp:160
  assign overscan = n3768;
  initial
    n3768 = 4'b0000;
  // upstream/rtl/vdp:161
  assign irq_frame_en = n3769;
  initial
    n3769 = 1'b0;
  // upstream/rtl/vdp:162
  assign irq_line_en = n3770;
  initial
    n3770 = 1'b0;
  // upstream/rtl/vdp:163
  assign irq_line_count = n3771;
  initial
    n3771 = 8'b11111111;
  // upstream/rtl/vdp:164
  assign bg_address = n3772;
  initial
    n3772 = 4'b0000;
  // upstream/rtl/vdp:165
  assign m2mg_address = n3775;
  // upstream/rtl/vdp:166
  assign m2ct_address = n3778;
  // upstream/rtl/vdp:167
  assign bg_scroll_x = n3779;
  initial
    n3779 = 8'b00000000;
  // upstream/rtl/vdp:168
  assign bg_scroll_x_latched = n3780;
  // upstream/rtl/vdp:169
  assign bg_scroll_y = n3781;
  initial
    n3781 = 8'b00000000;
  // upstream/rtl/vdp:170
  assign spr_address = n3782;
  initial
    n3782 = 7'b0000000;
  // upstream/rtl/vdp:171
  assign spr_shift = n3783;
  initial
    n3783 = 1'b0;
  // upstream/rtl/vdp:172
  assign spr_tall = n3784;
  initial
    n3784 = 1'b0;
  // upstream/rtl/vdp:173
  assign spr_wide = n3785;
  initial
    n3785 = 1'b0;
  // upstream/rtl/vdp:174
  assign spr_high_bits = n3786;
  initial
    n3786 = 3'b000;
  // upstream/rtl/vdp:175
  assign legacy_fg_color = n3787;
  initial
    n3787 = 4'b0000;
  // upstream/rtl/vdp:178
  assign last_x0 = n3788;
  // upstream/rtl/vdp:179
  assign reset_flags = n3789; // (signal)
  // upstream/rtl/vdp:180
  assign irq_delay = n3790;
  // upstream/rtl/vdp:181
  assign collide_flag = n3791;
  // upstream/rtl/vdp:183
  assign xspr_collide_shift = n3792;
  // upstream/rtl/vdp:184
  assign overflow_flag = n3793;
  // upstream/rtl/vdp:185
  assign line_overflow = n3794;
  // upstream/rtl/vdp:186
  assign hbl_counter = n3795;
  // upstream/rtl/vdp:187
  assign vbl_irq = n3796; // (signal)
  // upstream/rtl/vdp:188
  assign hbl_irq = n3797; // (signal)
  // upstream/rtl/vdp:189
  assign latched_x = n3801; // (signal)
  // upstream/rtl/vdp:191
  assign cram_latch = n3804; // (signal)
  // upstream/rtl/vdp:192
  assign mode_m1 = n3805; // (signal)
  // upstream/rtl/vdp:193
  assign mode_m2 = n3806; // (signal)
  // upstream/rtl/vdp:194
  assign mode_m3 = n3807; // (signal)
  // upstream/rtl/vdp:195
  assign mode_m4 = n3808; // (signal)
  // upstream/rtl/vdp:196
  assign xmode_m1 = n2964; // (signal)
  // upstream/rtl/vdp:197
  assign xmode_m3 = n2965; // (signal)
  // upstream/rtl/vdp:198
  assign xmode_m4 = mode_m4; // (signal)
  // upstream/rtl/vdp:203
  assign n2964 = mode_m1 & mode_m2;
  // upstream/rtl/vdp:204
  assign n2965 = mode_m3 & mode_m2;
  // upstream/rtl/vdp:207
  vdp_main_Bbehavioral_7 vdp_main_inst (
    .clk_sys(clk_sys),
    .ce_vdp(ce_vdp),
    .ce_pix(ce_pix),
    .ce_sp(ce_sp),
    .ggres(ggres),
    .sp64(sp64),
    .legacy_ext_nt(legacy_ext_nt),
    .vram_d(vram_vdp_d),
    .cram_d(cram_vdp_d),
    .x(x),
    .y(y),
    .palettemode(palettemode),
    .display_on(display_on),
    .mask_column0(mask_column0),
    .black_column(black_column),
    .mode_m1_raw(mode_m1),
    .mode_m2_raw(mode_m2),
    .mode_m3_raw(mode_m3),
    .smode_m1(xmode_m1),
    .smode_m3(xmode_m3),
    .smode_m4(xmode_m4),
    .ysj_quirk(ysj_quirk),
    .overscan(overscan),
    .text_fg_color(legacy_fg_color),
    .bg_address(bg_address),
    .m2mg_address(m2mg_address),
    .m2ct_address(m2ct_address),
    .bg_scroll_x(bg_scroll_x_latched),
    .bg_scroll_y(bg_scroll_y),
    .disable_hscroll(disable_hscroll),
    .disable_vscroll(disable_vscroll),
    .spr_address(spr_address),
    .spr_high_bits(spr_high_bits),
    .spr_shift(spr_shift),
    .spr_tall(spr_tall),
    .spr_wide(spr_wide),
    .ss_regs_set(ss_regs_set),
    .vram_a(vram_vdp_a),
    .cram_a(cram_vdp_a),
    .color(\vdp_main_inst.color ),
    .y1(\vdp_main_inst.y1 ),
    .spr_collide(spr_collide),
    .spr_overflow(spr_overflow));
  // upstream/rtl/vdp:263
  assign n2972 = ss_vram_we ? ss_vram_wa : n2973;
  // upstream/rtl/vdp:263
  assign n2973 = ss_vram_en ? ss_vram_a : vram_cpu_a;
  // upstream/rtl/vdp:266
  assign n2974 = ~ss_vram_en;
  // upstream/rtl/vdp:266
  assign n2975 = vram_cpu_we & n2974;
  // upstream/rtl/vdp:266
  assign n2976 = ss_vram_we | n2975;
  // upstream/rtl/vdp:267
  assign n2977 = ss_vram_we ? ss_vram_wd : cpu_write_data;
  // upstream/rtl/vdp:269
  dpram_Brtl_15_8_f8d0212558df9752eb44381ca87663907f59d33e vdp_vram_inst (
    .address_a(vram_porta_address),
    .address_b(n2978),
    .clock_a(clk_sys),
    .clock_b(clk_sys),
    .data_a(vram_porta_data),
    .data_b(8'b00000000),
    .wren_a(vram_porta_wren),
    .wren_b(1'b0),
    .q_a(vram_cpu_d_out_raw),
    .q_b(vram_vdp_d));
  // upstream/rtl/vdp:285
  assign n2978 = {se_bank, vram_vdp_a};
  // upstream/rtl/vdp:295
  vdp_cram_Bbehavioral vdp_cram_inst (
    .cpu_clk(clk_sys),
    .cpu_we(cram_cpu_we),
    .cpu_a(cram_vdp_a_in),
    .cpu_d(cram_vdp_d_in),
    .vdp_clk(clk_sys),
    .vdp_a(cram_vdp_a),
    .ss_wr(ss_cram_wr),
    .ss_a(ss_cram_a),
    .ss_wd(ss_cram_d),
    .vdp_d(cram_vdp_d),
    .ss_d(\vdp_cram_inst.ss_d ));
  // upstream/rtl/vdp:310
  assign n2985 = xram_cpu_a[4:0]; // extract
  // upstream/rtl/vdp:310
  assign n2986 = ~gg;
  // upstream/rtl/vdp:310
  assign n2987 = n2986 ? n2985 : n2988;
  // upstream/rtl/vdp:310
  assign n2988 = xram_cpu_a[5:1]; // extract
  // upstream/rtl/vdp:311
  assign n2989 = cpu_write_data[5:4]; // extract
  // upstream/rtl/vdp:311
  assign n2990 = cpu_write_data[5:4]; // extract
  // upstream/rtl/vdp:311
  assign n2991 = {n2989, n2990};
  // upstream/rtl/vdp:312
  assign n2992 = cpu_write_data[3:2]; // extract
  // upstream/rtl/vdp:311
  assign n2993 = {n2991, n2992};
  // upstream/rtl/vdp:312
  assign n2994 = cpu_write_data[3:2]; // extract
  // upstream/rtl/vdp:312
  assign n2995 = {n2993, n2994};
  // upstream/rtl/vdp:313
  assign n2996 = cpu_write_data[1:0]; // extract
  // upstream/rtl/vdp:312
  assign n2997 = {n2995, n2996};
  // upstream/rtl/vdp:313
  assign n2998 = cpu_write_data[1:0]; // extract
  // upstream/rtl/vdp:313
  assign n2999 = {n2997, n2998};
  // upstream/rtl/vdp:314
  assign n3000 = ~gg;
  // upstream/rtl/vdp:314
  assign n3001 = n3000 ? n2999 : n3003;
  // upstream/rtl/vdp:314
  assign n3002 = cpu_write_data[3:0]; // extract
  // upstream/rtl/vdp:314
  assign n3003 = {n3002, cram_latch};
  // upstream/rtl/vdp:315
  assign n3004 = ~gg;
  // upstream/rtl/vdp:315
  assign n3005 = xram_cpu_a[0]; // extract
  // upstream/rtl/vdp:315
  assign n3006 = n3004 | n3005;
  // upstream/rtl/vdp:315
  assign n3007 = n3006 & to_cram;
  // upstream/rtl/vdp:315
  assign n3008 = ~wr_direct;
  // upstream/rtl/vdp:315
  assign n3009 = n3008 & n3007;
  // upstream/rtl/vdp:315
  assign n3010 = n3009 ? data_write : 1'b0;
  // upstream/rtl/vdp:316
  assign n3012 = ~to_cram;
  // upstream/rtl/vdp:316
  assign n3013 = wr_direct | n3012;
  // upstream/rtl/vdp:316
  assign n3014 = n3013 ? data_write : 1'b0;
  // upstream/rtl/vdp:317
  assign n3016 = ~se_bank;
  // upstream/rtl/vdp:317
  assign n3017 = {n3016, a_direct};
  // upstream/rtl/vdp:317
  assign n3018 = {n3017, a};
  // upstream/rtl/vdp:317
  assign n3019 = wr_direct ? n3018 : n3020;
  // upstream/rtl/vdp:317
  assign n3020 = {se_bank, xram_cpu_a};
  // upstream/rtl/vdp:347
  assign n3022 = to_cram ? 1'b1 : 1'b0;
  // upstream/rtl/vdp:351
  assign n3025 = reset_flags ? 1'b1 : 1'b0;
  // upstream/rtl/vdp:361
  assign n3027 = mode_m1 & mode_m2;
  // upstream/rtl/vdp:363
  assign n3028 = mode_m3 & mode_m2;
  // upstream/rtl/vdp:369
  assign n3032 = ~reset_n;
  // upstream/rtl/vdp:406
  assign n3034 = ss_regs_in[0]; // extract
  // upstream/rtl/vdp:407
  assign n3035 = ss_regs_in[1]; // extract
  // upstream/rtl/vdp:408
  assign n3036 = ss_regs_in[2]; // extract
  // upstream/rtl/vdp:409
  assign n3037 = ss_regs_in[3]; // extract
  // upstream/rtl/vdp:410
  assign n3038 = ss_regs_in[4]; // extract
  // upstream/rtl/vdp:411
  assign n3039 = ss_regs_in[5]; // extract
  // upstream/rtl/vdp:412
  assign n3040 = ss_regs_in[6]; // extract
  // upstream/rtl/vdp:413
  assign n3041 = ss_regs_in[7]; // extract
  // upstream/rtl/vdp:414
  assign n3042 = ss_regs_in[8]; // extract
  // upstream/rtl/vdp:415
  assign n3043 = ss_regs_in[9]; // extract
  // upstream/rtl/vdp:416
  assign n3044 = ss_regs_in[10]; // extract
  // upstream/rtl/vdp:417
  assign n3045 = ss_regs_in[11]; // extract
  // upstream/rtl/vdp:418
  assign n3046 = ss_regs_in[12]; // extract
  // upstream/rtl/vdp:419
  assign n3047 = ss_regs_in[16:13]; // extract
  // upstream/rtl/vdp:420
  assign n3048 = ss_regs_in[19:17]; // extract
  // upstream/rtl/vdp:421
  assign n3049 = ss_regs_in[27:20]; // extract
  // upstream/rtl/vdp:422
  assign n3050 = ss_regs_in[35:28]; // extract
  // upstream/rtl/vdp:423
  assign n3051 = ss_regs_in[43:36]; // extract
  // upstream/rtl/vdp:424
  assign n3052 = ss_regs_in[50:44]; // extract
  // upstream/rtl/vdp:425
  assign n3053 = ss_regs_in[53:51]; // extract
  // upstream/rtl/vdp:426
  assign n3054 = ss_regs_in[57:54]; // extract
  // upstream/rtl/vdp:427
  assign n3055 = ss_regs_in[61:58]; // extract
  // upstream/rtl/vdp:428
  assign n3056 = ss_regs_in[69:62]; // extract
  // upstream/rtl/vdp:429
  assign n3057 = ss_regs_in[83:70]; // extract
  // upstream/rtl/vdp:430
  assign n3058 = ss_regs_in[84]; // extract
  // upstream/rtl/vdp:431
  assign n3059 = ss_regs_in[85]; // extract
  // upstream/rtl/vdp:432
  assign n3060 = ss_regs_in[93:86]; // extract
  // upstream/rtl/vdp:433
  assign n3061 = ss_regs_in[101:94]; // extract
  // upstream/rtl/vdp:434
  assign n3062 = ss_regs_in[102]; // extract
  // upstream/rtl/vdp:405
  assign n3063 = ss_regs_set ? rd_n : old_rd_n;
  // upstream/rtl/vdp:405
  assign n3064 = ss_regs_set ? wr_n : old_wr_n;
  // upstream/rtl/vdp:405
  assign n3066 = ss_regs_set ? wr_direct : old_wr_direct;
  // upstream/rtl/vdp:405
  assign n3067 = ss_regs_set ? n3058 : address_ff;
  // upstream/rtl/vdp:405
  assign n3068 = ss_regs_set ? n3059 : to_cram;
  // upstream/rtl/vdp:405
  assign n3069 = ss_regs_set ? n3057 : xram_cpu_a;
  // upstream/rtl/vdp:405
  assign n3070 = ss_regs_set ? n3060 : vram_cpu_d_outl;
  // upstream/rtl/vdp:405
  assign n3071 = ss_regs_set ? d_in : cpu_write_data;
  // upstream/rtl/vdp:405
  assign n3073 = ss_regs_set ? 1'b0 : xram_cpu_a_incr;
  // upstream/rtl/vdp:405
  assign n3074 = ss_regs_set ? n3062 : xram_cpu_read;
  // upstream/rtl/vdp:405
  assign n3075 = ss_regs_set ? n3041 : display_on;
  // upstream/rtl/vdp:405
  assign n3076 = ss_regs_set ? n3034 : disable_hscroll;
  // upstream/rtl/vdp:405
  assign n3077 = ss_regs_set ? n3035 : disable_vscroll;
  // upstream/rtl/vdp:405
  assign n3078 = ss_regs_set ? n3036 : mask_column0;
  // upstream/rtl/vdp:405
  assign n3079 = ss_regs_set ? n3055 : overscan;
  // upstream/rtl/vdp:405
  assign n3080 = ss_regs_set ? n3042 : irq_frame_en;
  // upstream/rtl/vdp:405
  assign n3081 = ss_regs_set ? n3037 : irq_line_en;
  // upstream/rtl/vdp:405
  assign n3082 = ss_regs_set ? n3056 : irq_line_count;
  // upstream/rtl/vdp:405
  assign n3083 = ss_regs_set ? n3047 : bg_address;
  // upstream/rtl/vdp:405
  assign n3084 = ss_regs_set ? n3048 : m2mg_address;
  // upstream/rtl/vdp:405
  assign n3085 = ss_regs_set ? n3049 : m2ct_address;
  // upstream/rtl/vdp:405
  assign n3086 = ss_regs_set ? n3050 : bg_scroll_x;
  // upstream/rtl/vdp:405
  assign n3087 = ss_regs_set ? n3051 : bg_scroll_y;
  // upstream/rtl/vdp:405
  assign n3088 = ss_regs_set ? n3052 : spr_address;
  // upstream/rtl/vdp:405
  assign n3089 = ss_regs_set ? n3038 : spr_shift;
  // upstream/rtl/vdp:405
  assign n3090 = ss_regs_set ? n3045 : spr_tall;
  // upstream/rtl/vdp:405
  assign n3091 = ss_regs_set ? n3046 : spr_wide;
  // upstream/rtl/vdp:405
  assign n3092 = ss_regs_set ? n3053 : spr_high_bits;
  // upstream/rtl/vdp:405
  assign n3093 = ss_regs_set ? n3054 : legacy_fg_color;
  // upstream/rtl/vdp:405
  assign n3095 = ss_regs_set ? 1'b0 : reset_flags;
  // upstream/rtl/vdp:405
  assign n3096 = ss_regs_set ? n3061 : cram_latch;
  // upstream/rtl/vdp:405
  assign n3097 = ss_regs_set ? n3043 : mode_m1;
  // upstream/rtl/vdp:405
  assign n3098 = ss_regs_set ? n3040 : mode_m2;
  // upstream/rtl/vdp:405
  assign n3099 = ss_regs_set ? n3044 : mode_m3;
  // upstream/rtl/vdp:405
  assign n3100 = ss_regs_set ? n3039 : mode_m4;
  // upstream/rtl/vdp:451
  assign n3101 = ~old_hl;
  // upstream/rtl/vdp:451
  assign n3102 = hl & n3101;
  // upstream/rtl/vdp:452
  assign n3103 = x[8:1]; // extract
  // upstream/rtl/vdp:459
  assign n3105 = old_wr_n != wr_n;
  // upstream/rtl/vdp:459
  assign n3106 = n3105 & capture_cpu_edges;
  // upstream/rtl/vdp:458
  assign n3107 = ce_vdp | n3106;
  // upstream/rtl/vdp:464
  assign n3108 = ~old_wr_direct;
  // upstream/rtl/vdp:464
  assign n3109 = wr_direct & n3108;
  // upstream/rtl/vdp:464
  assign n3112 = n3109 ? 1'b1 : 1'b0;
  // upstream/rtl/vdp:464
  assign n3113 = n3109 ? d_in : n3071;
  // upstream/rtl/vdp:468
  assign n3114 = ~wr_n;
  // upstream/rtl/vdp:468
  assign n3115 = n3114 & old_wr_n;
  // upstream/rtl/vdp:469
  assign n3116 = a[0]; // extract
  // upstream/rtl/vdp:469
  assign n3117 = ~n3116;
  // upstream/rtl/vdp:475
  assign n3118 = xram_cpu_a[0]; // extract
  // upstream/rtl/vdp:475
  assign n3119 = ~n3118;
  // upstream/rtl/vdp:475
  assign n3120 = n3119 & to_cram;
  // upstream/rtl/vdp:458
  assign n3121 = n3411 ? d_in : n3096;
  // upstream/rtl/vdp:479
  assign n3122 = ~address_ff;
  // upstream/rtl/vdp:482
  assign n3123 = d_in[5:0]; // extract
  // upstream/rtl/vdp:483
  assign n3124 = d_in[7:6]; // extract
  // upstream/rtl/vdp:483
  assign n3126 = n3124 == 2'b11;
  // upstream/rtl/vdp:484
  assign n3127 = d_in[7:6]; // extract
  // upstream/rtl/vdp:484
  assign n3129 = n3127 == 2'b00;
  // upstream/rtl/vdp:484
  assign n3131 = n3129 ? 1'b1 : n3074;
  // upstream/rtl/vdp:487
  assign n3132 = d_in[7:6]; // extract
  // upstream/rtl/vdp:487
  assign n3133 = d_in[3:0]; // extract
  // upstream/rtl/vdp:487
  assign n3134 = {n3132, n3133};
  // upstream/rtl/vdp:489
  assign n3135 = xram_cpu_a[7]; // extract
  // upstream/rtl/vdp:490
  assign n3136 = xram_cpu_a[6]; // extract
  // upstream/rtl/vdp:491
  assign n3137 = xram_cpu_a[5]; // extract
  // upstream/rtl/vdp:492
  assign n3138 = xram_cpu_a[4]; // extract
  // upstream/rtl/vdp:493
  assign n3139 = xram_cpu_a[3]; // extract
  // upstream/rtl/vdp:494
  assign n3140 = xram_cpu_a[2]; // extract
  // upstream/rtl/vdp:495
  assign n3141 = xram_cpu_a[1]; // extract
  // upstream/rtl/vdp:488
  assign n3143 = n3134 == 6'b100000;
  // upstream/rtl/vdp:497
  assign n3144 = xram_cpu_a[6]; // extract
  // upstream/rtl/vdp:498
  assign n3145 = xram_cpu_a[5]; // extract
  // upstream/rtl/vdp:499
  assign n3146 = xram_cpu_a[4]; // extract
  // upstream/rtl/vdp:500
  assign n3147 = xram_cpu_a[3]; // extract
  // upstream/rtl/vdp:501
  assign n3148 = xram_cpu_a[1]; // extract
  // upstream/rtl/vdp:502
  assign n3149 = xram_cpu_a[0]; // extract
  // upstream/rtl/vdp:496
  assign n3151 = n3134 == 6'b100001;
  // upstream/rtl/vdp:504
  assign n3152 = xram_cpu_a[3:0]; // extract
  // upstream/rtl/vdp:503
  assign n3154 = n3134 == 6'b100010;
  // upstream/rtl/vdp:506
  assign n3155 = xram_cpu_a[7:0]; // extract
  // upstream/rtl/vdp:505
  assign n3157 = n3134 == 6'b100011;
  // upstream/rtl/vdp:508
  assign n3158 = xram_cpu_a[2:0]; // extract
  // upstream/rtl/vdp:507
  assign n3160 = n3134 == 6'b100100;
  // upstream/rtl/vdp:510
  assign n3161 = xram_cpu_a[6:0]; // extract
  // upstream/rtl/vdp:509
  assign n3163 = n3134 == 6'b100101;
  // upstream/rtl/vdp:512
  assign n3164 = xram_cpu_a[2:0]; // extract
  // upstream/rtl/vdp:511
  assign n3166 = n3134 == 6'b100110;
  // upstream/rtl/vdp:514
  assign n3167 = xram_cpu_a[7:4]; // extract
  // upstream/rtl/vdp:515
  assign n3168 = xram_cpu_a[3:0]; // extract
  // upstream/rtl/vdp:513
  assign n3170 = n3134 == 6'b100111;
  // upstream/rtl/vdp:517
  assign n3171 = xram_cpu_a[7:0]; // extract
  // upstream/rtl/vdp:516
  assign n3173 = n3134 == 6'b101000;
  // upstream/rtl/vdp:519
  assign n3174 = xram_cpu_a[7:0]; // extract
  // upstream/rtl/vdp:518
  assign n3176 = n3134 == 6'b101001;
  // upstream/rtl/vdp:521
  assign n3177 = xram_cpu_a[7:0]; // extract
  // upstream/rtl/vdp:520
  assign n3179 = n3134 == 6'b101010;
  // upstream/rtl/vdp:487
  assign n3180 = {n3179, n3176, n3173, n3170, n3166, n3163, n3160, n3157, n3154, n3151, n3143};
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3181 = n3075;
      11'b01000000000: n3181 = n3075;
      11'b00100000000: n3181 = n3075;
      11'b00010000000: n3181 = n3075;
      11'b00001000000: n3181 = n3075;
      11'b00000100000: n3181 = n3075;
      11'b00000010000: n3181 = n3075;
      11'b00000001000: n3181 = n3075;
      11'b00000000100: n3181 = n3075;
      11'b00000000010: n3181 = n3144;
      11'b00000000001: n3181 = n3075;
      default: n3181 = n3075;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3182 = n3076;
      11'b01000000000: n3182 = n3076;
      11'b00100000000: n3182 = n3076;
      11'b00010000000: n3182 = n3076;
      11'b00001000000: n3182 = n3076;
      11'b00000100000: n3182 = n3076;
      11'b00000010000: n3182 = n3076;
      11'b00000001000: n3182 = n3076;
      11'b00000000100: n3182 = n3076;
      11'b00000000010: n3182 = n3076;
      11'b00000000001: n3182 = n3136;
      default: n3182 = n3076;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3183 = n3077;
      11'b01000000000: n3183 = n3077;
      11'b00100000000: n3183 = n3077;
      11'b00010000000: n3183 = n3077;
      11'b00001000000: n3183 = n3077;
      11'b00000100000: n3183 = n3077;
      11'b00000010000: n3183 = n3077;
      11'b00000001000: n3183 = n3077;
      11'b00000000100: n3183 = n3077;
      11'b00000000010: n3183 = n3077;
      11'b00000000001: n3183 = n3135;
      default: n3183 = n3077;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3184 = n3078;
      11'b01000000000: n3184 = n3078;
      11'b00100000000: n3184 = n3078;
      11'b00010000000: n3184 = n3078;
      11'b00001000000: n3184 = n3078;
      11'b00000100000: n3184 = n3078;
      11'b00000010000: n3184 = n3078;
      11'b00000001000: n3184 = n3078;
      11'b00000000100: n3184 = n3078;
      11'b00000000010: n3184 = n3078;
      11'b00000000001: n3184 = n3137;
      default: n3184 = n3078;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3185 = n3079;
      11'b01000000000: n3185 = n3079;
      11'b00100000000: n3185 = n3079;
      11'b00010000000: n3185 = n3168;
      11'b00001000000: n3185 = n3079;
      11'b00000100000: n3185 = n3079;
      11'b00000010000: n3185 = n3079;
      11'b00000001000: n3185 = n3079;
      11'b00000000100: n3185 = n3079;
      11'b00000000010: n3185 = n3079;
      11'b00000000001: n3185 = n3079;
      default: n3185 = n3079;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3186 = n3080;
      11'b01000000000: n3186 = n3080;
      11'b00100000000: n3186 = n3080;
      11'b00010000000: n3186 = n3080;
      11'b00001000000: n3186 = n3080;
      11'b00000100000: n3186 = n3080;
      11'b00000010000: n3186 = n3080;
      11'b00000001000: n3186 = n3080;
      11'b00000000100: n3186 = n3080;
      11'b00000000010: n3186 = n3145;
      11'b00000000001: n3186 = n3080;
      default: n3186 = n3080;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3187 = n3081;
      11'b01000000000: n3187 = n3081;
      11'b00100000000: n3187 = n3081;
      11'b00010000000: n3187 = n3081;
      11'b00001000000: n3187 = n3081;
      11'b00000100000: n3187 = n3081;
      11'b00000010000: n3187 = n3081;
      11'b00000001000: n3187 = n3081;
      11'b00000000100: n3187 = n3081;
      11'b00000000010: n3187 = n3081;
      11'b00000000001: n3187 = n3138;
      default: n3187 = n3081;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3188 = n3177;
      11'b01000000000: n3188 = n3082;
      11'b00100000000: n3188 = n3082;
      11'b00010000000: n3188 = n3082;
      11'b00001000000: n3188 = n3082;
      11'b00000100000: n3188 = n3082;
      11'b00000010000: n3188 = n3082;
      11'b00000001000: n3188 = n3082;
      11'b00000000100: n3188 = n3082;
      11'b00000000010: n3188 = n3082;
      11'b00000000001: n3188 = n3082;
      default: n3188 = n3082;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3189 = n3083;
      11'b01000000000: n3189 = n3083;
      11'b00100000000: n3189 = n3083;
      11'b00010000000: n3189 = n3083;
      11'b00001000000: n3189 = n3083;
      11'b00000100000: n3189 = n3083;
      11'b00000010000: n3189 = n3083;
      11'b00000001000: n3189 = n3083;
      11'b00000000100: n3189 = n3152;
      11'b00000000010: n3189 = n3083;
      11'b00000000001: n3189 = n3083;
      default: n3189 = n3083;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3190 = n3084;
      11'b01000000000: n3190 = n3084;
      11'b00100000000: n3190 = n3084;
      11'b00010000000: n3190 = n3084;
      11'b00001000000: n3190 = n3084;
      11'b00000100000: n3190 = n3084;
      11'b00000010000: n3190 = n3158;
      11'b00000001000: n3190 = n3084;
      11'b00000000100: n3190 = n3084;
      11'b00000000010: n3190 = n3084;
      11'b00000000001: n3190 = n3084;
      default: n3190 = n3084;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3191 = n3085;
      11'b01000000000: n3191 = n3085;
      11'b00100000000: n3191 = n3085;
      11'b00010000000: n3191 = n3085;
      11'b00001000000: n3191 = n3085;
      11'b00000100000: n3191 = n3085;
      11'b00000010000: n3191 = n3085;
      11'b00000001000: n3191 = n3155;
      11'b00000000100: n3191 = n3085;
      11'b00000000010: n3191 = n3085;
      11'b00000000001: n3191 = n3085;
      default: n3191 = n3085;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3192 = n3086;
      11'b01000000000: n3192 = n3086;
      11'b00100000000: n3192 = n3171;
      11'b00010000000: n3192 = n3086;
      11'b00001000000: n3192 = n3086;
      11'b00000100000: n3192 = n3086;
      11'b00000010000: n3192 = n3086;
      11'b00000001000: n3192 = n3086;
      11'b00000000100: n3192 = n3086;
      11'b00000000010: n3192 = n3086;
      11'b00000000001: n3192 = n3086;
      default: n3192 = n3086;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3193 = n3087;
      11'b01000000000: n3193 = n3174;
      11'b00100000000: n3193 = n3087;
      11'b00010000000: n3193 = n3087;
      11'b00001000000: n3193 = n3087;
      11'b00000100000: n3193 = n3087;
      11'b00000010000: n3193 = n3087;
      11'b00000001000: n3193 = n3087;
      11'b00000000100: n3193 = n3087;
      11'b00000000010: n3193 = n3087;
      11'b00000000001: n3193 = n3087;
      default: n3193 = n3087;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3194 = n3088;
      11'b01000000000: n3194 = n3088;
      11'b00100000000: n3194 = n3088;
      11'b00010000000: n3194 = n3088;
      11'b00001000000: n3194 = n3088;
      11'b00000100000: n3194 = n3161;
      11'b00000010000: n3194 = n3088;
      11'b00000001000: n3194 = n3088;
      11'b00000000100: n3194 = n3088;
      11'b00000000010: n3194 = n3088;
      11'b00000000001: n3194 = n3088;
      default: n3194 = n3088;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3195 = n3089;
      11'b01000000000: n3195 = n3089;
      11'b00100000000: n3195 = n3089;
      11'b00010000000: n3195 = n3089;
      11'b00001000000: n3195 = n3089;
      11'b00000100000: n3195 = n3089;
      11'b00000010000: n3195 = n3089;
      11'b00000001000: n3195 = n3089;
      11'b00000000100: n3195 = n3089;
      11'b00000000010: n3195 = n3089;
      11'b00000000001: n3195 = n3139;
      default: n3195 = n3089;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3196 = n3090;
      11'b01000000000: n3196 = n3090;
      11'b00100000000: n3196 = n3090;
      11'b00010000000: n3196 = n3090;
      11'b00001000000: n3196 = n3090;
      11'b00000100000: n3196 = n3090;
      11'b00000010000: n3196 = n3090;
      11'b00000001000: n3196 = n3090;
      11'b00000000100: n3196 = n3090;
      11'b00000000010: n3196 = n3148;
      11'b00000000001: n3196 = n3090;
      default: n3196 = n3090;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3197 = n3091;
      11'b01000000000: n3197 = n3091;
      11'b00100000000: n3197 = n3091;
      11'b00010000000: n3197 = n3091;
      11'b00001000000: n3197 = n3091;
      11'b00000100000: n3197 = n3091;
      11'b00000010000: n3197 = n3091;
      11'b00000001000: n3197 = n3091;
      11'b00000000100: n3197 = n3091;
      11'b00000000010: n3197 = n3149;
      11'b00000000001: n3197 = n3091;
      default: n3197 = n3091;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3198 = n3092;
      11'b01000000000: n3198 = n3092;
      11'b00100000000: n3198 = n3092;
      11'b00010000000: n3198 = n3092;
      11'b00001000000: n3198 = n3164;
      11'b00000100000: n3198 = n3092;
      11'b00000010000: n3198 = n3092;
      11'b00000001000: n3198 = n3092;
      11'b00000000100: n3198 = n3092;
      11'b00000000010: n3198 = n3092;
      11'b00000000001: n3198 = n3092;
      default: n3198 = n3092;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3199 = n3093;
      11'b01000000000: n3199 = n3093;
      11'b00100000000: n3199 = n3093;
      11'b00010000000: n3199 = n3167;
      11'b00001000000: n3199 = n3093;
      11'b00000100000: n3199 = n3093;
      11'b00000010000: n3199 = n3093;
      11'b00000001000: n3199 = n3093;
      11'b00000000100: n3199 = n3093;
      11'b00000000010: n3199 = n3093;
      11'b00000000001: n3199 = n3093;
      default: n3199 = n3093;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3200 = n3097;
      11'b01000000000: n3200 = n3097;
      11'b00100000000: n3200 = n3097;
      11'b00010000000: n3200 = n3097;
      11'b00001000000: n3200 = n3097;
      11'b00000100000: n3200 = n3097;
      11'b00000010000: n3200 = n3097;
      11'b00000001000: n3200 = n3097;
      11'b00000000100: n3200 = n3097;
      11'b00000000010: n3200 = n3146;
      11'b00000000001: n3200 = n3097;
      default: n3200 = n3097;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3201 = n3098;
      11'b01000000000: n3201 = n3098;
      11'b00100000000: n3201 = n3098;
      11'b00010000000: n3201 = n3098;
      11'b00001000000: n3201 = n3098;
      11'b00000100000: n3201 = n3098;
      11'b00000010000: n3201 = n3098;
      11'b00000001000: n3201 = n3098;
      11'b00000000100: n3201 = n3098;
      11'b00000000010: n3201 = n3098;
      11'b00000000001: n3201 = n3141;
      default: n3201 = n3098;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3202 = n3099;
      11'b01000000000: n3202 = n3099;
      11'b00100000000: n3202 = n3099;
      11'b00010000000: n3202 = n3099;
      11'b00001000000: n3202 = n3099;
      11'b00000100000: n3202 = n3099;
      11'b00000010000: n3202 = n3099;
      11'b00000001000: n3202 = n3099;
      11'b00000000100: n3202 = n3099;
      11'b00000000010: n3202 = n3147;
      11'b00000000001: n3202 = n3099;
      default: n3202 = n3099;
    endcase
  // upstream/rtl/vdp:487
  always @*
    case (n3180)
      11'b10000000000: n3203 = n3100;
      11'b01000000000: n3203 = n3100;
      11'b00100000000: n3203 = n3100;
      11'b00010000000: n3203 = n3100;
      11'b00001000000: n3203 = n3100;
      11'b00000100000: n3203 = n3100;
      11'b00000010000: n3203 = n3100;
      11'b00000001000: n3203 = n3100;
      11'b00000000100: n3203 = n3100;
      11'b00000000010: n3203 = n3100;
      11'b00000000001: n3203 = n3140;
      default: n3203 = n3100;
    endcase
  // upstream/rtl/vdp:479
  assign n3204 = n3122 ? n3068 : n3126;
  // upstream/rtl/vdp:132
  assign n3205 = n3069[7:0]; // extract
  // upstream/rtl/vdp:479
  assign n3206 = n3122 ? d_in : n3205;
  // upstream/rtl/vdp:132
  assign n3207 = n3069[13:8]; // extract
  // upstream/rtl/vdp:479
  assign n3208 = n3122 ? n3207 : n3123;
  // upstream/rtl/vdp:479
  assign n3209 = n3122 ? n3074 : n3131;
  // upstream/rtl/vdp:479
  assign n3210 = n3122 ? n3075 : n3181;
  // upstream/rtl/vdp:479
  assign n3211 = n3122 ? n3076 : n3182;
  // upstream/rtl/vdp:479
  assign n3212 = n3122 ? n3077 : n3183;
  // upstream/rtl/vdp:479
  assign n3213 = n3122 ? n3078 : n3184;
  // upstream/rtl/vdp:479
  assign n3214 = n3122 ? n3079 : n3185;
  // upstream/rtl/vdp:479
  assign n3215 = n3122 ? n3080 : n3186;
  // upstream/rtl/vdp:479
  assign n3216 = n3122 ? n3081 : n3187;
  // upstream/rtl/vdp:479
  assign n3217 = n3122 ? n3082 : n3188;
  // upstream/rtl/vdp:479
  assign n3218 = n3122 ? n3083 : n3189;
  // upstream/rtl/vdp:479
  assign n3219 = n3122 ? n3084 : n3190;
  // upstream/rtl/vdp:479
  assign n3220 = n3122 ? n3085 : n3191;
  // upstream/rtl/vdp:479
  assign n3221 = n3122 ? n3086 : n3192;
  // upstream/rtl/vdp:479
  assign n3222 = n3122 ? n3087 : n3193;
  // upstream/rtl/vdp:479
  assign n3223 = n3122 ? n3088 : n3194;
  // upstream/rtl/vdp:479
  assign n3224 = n3122 ? n3089 : n3195;
  // upstream/rtl/vdp:479
  assign n3225 = n3122 ? n3090 : n3196;
  // upstream/rtl/vdp:479
  assign n3226 = n3122 ? n3091 : n3197;
  // upstream/rtl/vdp:479
  assign n3227 = n3122 ? n3092 : n3198;
  // upstream/rtl/vdp:479
  assign n3228 = n3122 ? n3093 : n3199;
  // upstream/rtl/vdp:479
  assign n3229 = n3122 ? n3097 : n3200;
  // upstream/rtl/vdp:479
  assign n3230 = n3122 ? n3098 : n3201;
  // upstream/rtl/vdp:479
  assign n3231 = n3122 ? n3099 : n3202;
  // upstream/rtl/vdp:479
  assign n3232 = n3122 ? n3100 : n3203;
  // upstream/rtl/vdp:525
  assign n3233 = ~address_ff;
  // upstream/rtl/vdp:468
  assign n3235 = n3339 ? 1'b1 : n3112;
  // upstream/rtl/vdp:469
  assign n3237 = n3117 ? 1'b0 : n3233;
  // upstream/rtl/vdp:469
  assign n3238 = n3117 ? n3068 : n3204;
  // upstream/rtl/vdp:469
  assign n3239 = {n3208, n3206};
  // upstream/rtl/vdp:469
  assign n3240 = n3117 ? n3069 : n3239;
  // upstream/rtl/vdp:469
  assign n3241 = n3117 ? d_in : n3070;
  // upstream/rtl/vdp:468
  assign n3242 = n3344 ? d_in : n3113;
  // upstream/rtl/vdp:469
  assign n3244 = n3117 ? 1'b1 : n3073;
  // upstream/rtl/vdp:469
  assign n3245 = n3117 ? n3074 : n3209;
  // upstream/rtl/vdp:469
  assign n3246 = n3117 ? n3075 : n3210;
  // upstream/rtl/vdp:469
  assign n3247 = n3117 ? n3076 : n3211;
  // upstream/rtl/vdp:469
  assign n3248 = n3117 ? n3077 : n3212;
  // upstream/rtl/vdp:469
  assign n3249 = n3117 ? n3078 : n3213;
  // upstream/rtl/vdp:469
  assign n3250 = n3117 ? n3079 : n3214;
  // upstream/rtl/vdp:469
  assign n3251 = n3117 ? n3080 : n3215;
  // upstream/rtl/vdp:469
  assign n3252 = n3117 ? n3081 : n3216;
  // upstream/rtl/vdp:469
  assign n3253 = n3117 ? n3082 : n3217;
  // upstream/rtl/vdp:469
  assign n3254 = n3117 ? n3083 : n3218;
  // upstream/rtl/vdp:469
  assign n3255 = n3117 ? n3084 : n3219;
  // upstream/rtl/vdp:469
  assign n3256 = n3117 ? n3085 : n3220;
  // upstream/rtl/vdp:469
  assign n3257 = n3117 ? n3086 : n3221;
  // upstream/rtl/vdp:469
  assign n3258 = n3117 ? n3087 : n3222;
  // upstream/rtl/vdp:469
  assign n3259 = n3117 ? n3088 : n3223;
  // upstream/rtl/vdp:469
  assign n3260 = n3117 ? n3089 : n3224;
  // upstream/rtl/vdp:469
  assign n3261 = n3117 ? n3090 : n3225;
  // upstream/rtl/vdp:469
  assign n3262 = n3117 ? n3091 : n3226;
  // upstream/rtl/vdp:469
  assign n3263 = n3117 ? n3092 : n3227;
  // upstream/rtl/vdp:469
  assign n3264 = n3117 ? n3093 : n3228;
  // upstream/rtl/vdp:469
  assign n3265 = n3120 & n3117;
  // upstream/rtl/vdp:469
  assign n3266 = n3117 ? n3097 : n3229;
  // upstream/rtl/vdp:469
  assign n3267 = n3117 ? n3098 : n3230;
  // upstream/rtl/vdp:469
  assign n3268 = n3117 ? n3099 : n3231;
  // upstream/rtl/vdp:469
  assign n3269 = n3117 ? n3100 : n3232;
  // upstream/rtl/vdp:528
  assign n3270 = ~rd_n;
  // upstream/rtl/vdp:528
  assign n3271 = n3270 & old_rd_n;
  // upstream/rtl/vdp:529
  assign n3272 = a[7:6]; // extract
  // upstream/rtl/vdp:529
  assign n3273 = a[0]; // extract
  // upstream/rtl/vdp:529
  assign n3274 = {n3272, n3273};
  // upstream/rtl/vdp:530
  assign n3276 = n3274 == 3'b010;
  // upstream/rtl/vdp:532
  assign n3278 = n3274 == 3'b011;
  // upstream/rtl/vdp:534
  assign n3280 = n3274 == 3'b100;
  // upstream/rtl/vdp:540
  assign n3283 = n3274 == 3'b101;
  // upstream/rtl/vdp:529
  assign n3284 = {n3283, n3280, n3278, n3276};
  // upstream/rtl/vdp:6
  assign n3285 = vcounter_cpu[4:0]; // extract
  // upstream/rtl/vdp:189
  assign n3286 = latched_x[4:0]; // extract
  // upstream/rtl/vdp:137
  assign n3287 = vram_cpu_d_outl[4:0]; // extract
  // upstream/rtl/vdp:32
  assign n3288 = n3741[4:0]; // extract
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3289 = 5'b11111;
      4'b0100: n3289 = n3287;
      4'b0010: n3289 = n3286;
      4'b0001: n3289 = n3285;
      default: n3289 = n3288;
    endcase
  // upstream/rtl/vdp:6
  assign n3290 = vcounter_cpu[5]; // extract
  // upstream/rtl/vdp:189
  assign n3291 = latched_x[5]; // extract
  // upstream/rtl/vdp:137
  assign n3292 = vram_cpu_d_outl[5]; // extract
  // upstream/rtl/vdp:32
  assign n3293 = n3741[5]; // extract
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3294 = collide_flag;
      4'b0100: n3294 = n3292;
      4'b0010: n3294 = n3291;
      4'b0001: n3294 = n3290;
      default: n3294 = n3293;
    endcase
  // upstream/rtl/vdp:6
  assign n3295 = vcounter_cpu[6]; // extract
  // upstream/rtl/vdp:189
  assign n3296 = latched_x[6]; // extract
  // upstream/rtl/vdp:137
  assign n3297 = vram_cpu_d_outl[6]; // extract
  // upstream/rtl/vdp:32
  assign n3298 = n3741[6]; // extract
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3299 = overflow_flag;
      4'b0100: n3299 = n3297;
      4'b0010: n3299 = n3296;
      4'b0001: n3299 = n3295;
      default: n3299 = n3298;
    endcase
  // upstream/rtl/vdp:6
  assign n3300 = vcounter_cpu[7]; // extract
  // upstream/rtl/vdp:189
  assign n3301 = latched_x[7]; // extract
  // upstream/rtl/vdp:137
  assign n3302 = vram_cpu_d_outl[7]; // extract
  // upstream/rtl/vdp:32
  assign n3303 = n3741[7]; // extract
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3304 = vbl_irq;
      4'b0100: n3304 = n3302;
      4'b0010: n3304 = n3301;
      4'b0001: n3304 = n3300;
      default: n3304 = n3303;
    endcase
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3307 = 1'b0;
      4'b0100: n3307 = 1'b0;
      4'b0010: n3307 = n3067;
      4'b0001: n3307 = n3067;
      default: n3307 = n3067;
    endcase
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3309 = n3073;
      4'b0100: n3309 = 1'b1;
      4'b0010: n3309 = n3073;
      4'b0001: n3309 = n3073;
      default: n3309 = n3073;
    endcase
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3311 = n3074;
      4'b0100: n3311 = 1'b1;
      4'b0010: n3311 = n3074;
      4'b0001: n3311 = n3074;
      default: n3311 = n3074;
    endcase
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3313 = 1'b1;
      4'b0100: n3313 = n3095;
      4'b0010: n3313 = n3095;
      4'b0001: n3313 = n3095;
      default: n3313 = n3095;
    endcase
  // upstream/rtl/vdp:529
  always @*
    case (n3284)
      4'b1000: n3316 = 1'b1;
      4'b0100: n3316 = 1'b0;
      4'b0010: n3316 = 1'b0;
      4'b0001: n3316 = 1'b0;
      default: n3316 = 1'b0;
    endcase
  // upstream/rtl/vdp:551
  assign n3318 = xram_cpu_a + 14'b00000000000001;
  // upstream/rtl/vdp:550
  assign n3319 = n3323 ? vram_cpu_d_out : n3070;
  // upstream/rtl/vdp:557
  assign n3321 = xram_cpu_read ? 1'b1 : n3073;
  // upstream/rtl/vdp:550
  assign n3322 = xram_cpu_a_incr ? n3318 : n3069;
  // upstream/rtl/vdp:550
  assign n3323 = xram_cpu_read & xram_cpu_a_incr;
  // upstream/rtl/vdp:550
  assign n3325 = xram_cpu_a_incr ? 1'b0 : n3321;
  // upstream/rtl/vdp:550
  assign n3327 = xram_cpu_a_incr ? 1'b0 : n3074;
  // upstream/rtl/vdp:528
  assign n3328 = {n3304, n3299, n3294, n3289};
  // upstream/rtl/vdp:528
  assign n3329 = n3271 ? n3328 : n3741;
  // upstream/rtl/vdp:528
  assign n3330 = n3271 ? n3307 : n3067;
  // upstream/rtl/vdp:528
  assign n3331 = n3271 ? n3069 : n3322;
  // upstream/rtl/vdp:528
  assign n3332 = n3271 ? n3070 : n3319;
  // upstream/rtl/vdp:528
  assign n3333 = n3271 ? n3309 : n3325;
  // upstream/rtl/vdp:528
  assign n3334 = n3271 ? n3311 : n3327;
  // upstream/rtl/vdp:528
  assign n3335 = n3271 ? n3313 : n3095;
  // upstream/rtl/vdp:528
  assign n3337 = n3271 ? n3316 : 1'b0;
  // upstream/rtl/vdp:468
  assign n3338 = n3115 ? n3741 : n3329;
  // upstream/rtl/vdp:468
  assign n3339 = n3117 & n3115;
  // upstream/rtl/vdp:468
  assign n3340 = n3115 ? n3237 : n3330;
  // upstream/rtl/vdp:458
  assign n3341 = n3385 ? n3238 : n3068;
  // upstream/rtl/vdp:468
  assign n3342 = n3115 ? n3240 : n3331;
  // upstream/rtl/vdp:468
  assign n3343 = n3115 ? n3241 : n3332;
  // upstream/rtl/vdp:468
  assign n3344 = n3117 & n3115;
  // upstream/rtl/vdp:468
  assign n3345 = n3115 ? n3244 : n3333;
  // upstream/rtl/vdp:468
  assign n3346 = n3115 ? n3245 : n3334;
  // upstream/rtl/vdp:458
  assign n3347 = n3391 ? n3246 : n3075;
  // upstream/rtl/vdp:458
  assign n3348 = n3392 ? n3247 : n3076;
  // upstream/rtl/vdp:458
  assign n3349 = n3393 ? n3248 : n3077;
  // upstream/rtl/vdp:458
  assign n3350 = n3394 ? n3249 : n3078;
  // upstream/rtl/vdp:458
  assign n3351 = n3395 ? n3250 : n3079;
  // upstream/rtl/vdp:458
  assign n3352 = n3396 ? n3251 : n3080;
  // upstream/rtl/vdp:458
  assign n3353 = n3397 ? n3252 : n3081;
  // upstream/rtl/vdp:458
  assign n3354 = n3398 ? n3253 : n3082;
  // upstream/rtl/vdp:458
  assign n3355 = n3399 ? n3254 : n3083;
  // upstream/rtl/vdp:458
  assign n3356 = n3400 ? n3255 : n3084;
  // upstream/rtl/vdp:458
  assign n3357 = n3401 ? n3256 : n3085;
  // upstream/rtl/vdp:458
  assign n3358 = n3402 ? n3257 : n3086;
  // upstream/rtl/vdp:458
  assign n3359 = n3403 ? n3258 : n3087;
  // upstream/rtl/vdp:458
  assign n3360 = n3404 ? n3259 : n3088;
  // upstream/rtl/vdp:458
  assign n3361 = n3405 ? n3260 : n3089;
  // upstream/rtl/vdp:458
  assign n3362 = n3406 ? n3261 : n3090;
  // upstream/rtl/vdp:458
  assign n3363 = n3407 ? n3262 : n3091;
  // upstream/rtl/vdp:458
  assign n3364 = n3408 ? n3263 : n3092;
  // upstream/rtl/vdp:458
  assign n3365 = n3409 ? n3264 : n3093;
  // upstream/rtl/vdp:468
  assign n3366 = n3115 ? n3095 : n3335;
  // upstream/rtl/vdp:468
  assign n3367 = n3265 & n3115;
  // upstream/rtl/vdp:458
  assign n3368 = n3412 ? n3266 : n3097;
  // upstream/rtl/vdp:458
  assign n3369 = n3413 ? n3267 : n3098;
  // upstream/rtl/vdp:458
  assign n3370 = n3414 ? n3268 : n3099;
  // upstream/rtl/vdp:458
  assign n3371 = n3415 ? n3269 : n3100;
  // upstream/rtl/vdp:468
  assign n3373 = n3115 ? 1'b0 : n3337;
  // upstream/rtl/vdp:560
  assign n3374 = ~n3373;
  // upstream/rtl/vdp:560
  assign n3376 = n3374 ? 1'b0 : n3366;
  // upstream/rtl/vdp:458
  assign n3378 = n3107 ? rd_n : n3063;
  // upstream/rtl/vdp:458
  assign n3379 = n3107 ? wr_n : n3064;
  // upstream/rtl/vdp:458
  assign n3380 = n3107 ? wr_direct : n3066;
  // upstream/rtl/vdp:458
  assign n3382 = n3107 ? n3235 : 1'b0;
  // upstream/rtl/vdp:458
  assign n3384 = n3107 ? n3340 : n3067;
  // upstream/rtl/vdp:458
  assign n3385 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3386 = n3107 ? n3342 : n3069;
  // upstream/rtl/vdp:458
  assign n3387 = n3107 ? n3343 : n3070;
  // upstream/rtl/vdp:458
  assign n3388 = n3107 ? n3242 : n3071;
  // upstream/rtl/vdp:458
  assign n3389 = n3107 ? n3345 : n3073;
  // upstream/rtl/vdp:458
  assign n3390 = n3107 ? n3346 : n3074;
  // upstream/rtl/vdp:458
  assign n3391 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3392 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3393 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3394 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3395 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3396 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3397 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3398 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3399 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3400 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3401 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3402 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3403 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3404 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3405 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3406 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3407 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3408 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3409 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3410 = n3107 ? n3376 : n3095;
  // upstream/rtl/vdp:458
  assign n3411 = n3367 & n3107;
  // upstream/rtl/vdp:458
  assign n3412 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3413 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3414 = n3115 & n3107;
  // upstream/rtl/vdp:458
  assign n3415 = n3115 & n3107;
  // upstream/rtl/vdp:572
  assign n3532 = ss_regs_in[115]; // extract
  // upstream/rtl/vdp:575
  assign n3534 = x == 9'b111100101;
  // upstream/rtl/vdp:575
  assign n3536 = y == 9'b011100000;
  // upstream/rtl/vdp:575
  assign n3537 = xmode_m1 & n3536;
  // upstream/rtl/vdp:576
  assign n3539 = y == 9'b011110000;
  // upstream/rtl/vdp:576
  assign n3540 = xmode_m3 & n3539;
  // upstream/rtl/vdp:576
  assign n3541 = n3537 | n3540;
  // upstream/rtl/vdp:577
  assign n3543 = y == 9'b011000000;
  // upstream/rtl/vdp:577
  assign n3544 = ~xmode_m1;
  // upstream/rtl/vdp:577
  assign n3545 = n3544 & n3543;
  // upstream/rtl/vdp:577
  assign n3546 = ~xmode_m3;
  // upstream/rtl/vdp:577
  assign n3547 = n3546 & n3545;
  // upstream/rtl/vdp:577
  assign n3548 = n3541 | n3547;
  // upstream/rtl/vdp:575
  assign n3549 = n3548 & n3534;
  // upstream/rtl/vdp:578
  assign n3550 = x[0]; // extract
  // upstream/rtl/vdp:578
  assign n3551 = last_x0 == n3550;
  // upstream/rtl/vdp:578
  assign n3552 = ~n3551;
  // upstream/rtl/vdp:578
  assign n3553 = n3552 & n3549;
  // upstream/rtl/vdp:580
  assign n3555 = reset_flags ? 1'b0 : vbl_irq;
  // upstream/rtl/vdp:575
  assign n3557 = n3553 ? 1'b1 : n3555;
  // upstream/rtl/vdp:573
  assign n3558 = ce_vdp ? n3557 : vbl_irq;
  // upstream/rtl/vdp:570
  assign n3559 = ss_regs_set ? n3532 : n3558;
  // upstream/rtl/vdp:591
  assign n3565 = x[0]; // extract
  // upstream/rtl/vdp:593
  assign n3566 = ss_regs_in[111:104]; // extract
  // upstream/rtl/vdp:594
  assign n3567 = ss_regs_in[116]; // extract
  // upstream/rtl/vdp:596
  assign n3568 = x[0]; // extract
  // upstream/rtl/vdp:597
  assign n3570 = x == 9'b111100110;
  // upstream/rtl/vdp:597
  assign n3571 = x[0]; // extract
  // upstream/rtl/vdp:597
  assign n3572 = last_x0 == n3571;
  // upstream/rtl/vdp:597
  assign n3573 = ~n3572;
  // upstream/rtl/vdp:597
  assign n3574 = n3573 & n3570;
  // upstream/rtl/vdp:598
  assign n3576 = $unsigned(y) < $unsigned(9'b011000000);
  // upstream/rtl/vdp:598
  assign n3578 = $unsigned(y) < $unsigned(9'b011110000);
  // upstream/rtl/vdp:598
  assign n3579 = xmode_m3 & n3578;
  // upstream/rtl/vdp:598
  assign n3580 = n3576 | n3579;
  // upstream/rtl/vdp:598
  assign n3582 = $unsigned(y) < $unsigned(9'b011100000);
  // upstream/rtl/vdp:598
  assign n3583 = xmode_m1 & n3582;
  // upstream/rtl/vdp:598
  assign n3584 = n3580 | n3583;
  // upstream/rtl/vdp:598
  assign n3586 = y == 9'b111111111;
  // upstream/rtl/vdp:598
  assign n3587 = n3584 | n3586;
  // upstream/rtl/vdp:599
  assign n3589 = hbl_counter == 8'b00000000;
  // upstream/rtl/vdp:600
  assign n3590 = hbl_irq | irq_line_en;
  // upstream/rtl/vdp:603
  assign n3592 = hbl_counter - 8'b00000001;
  // upstream/rtl/vdp:599
  assign n3593 = n3589 ? irq_line_count : n3592;
  // upstream/rtl/vdp:598
  assign n3594 = n3596 ? n3590 : hbl_irq;
  // upstream/rtl/vdp:598
  assign n3595 = n3587 ? n3593 : irq_line_count;
  // upstream/rtl/vdp:598
  assign n3596 = n3589 & n3587;
  // upstream/rtl/vdp:608
  assign n3598 = reset_flags ? 1'b0 : hbl_irq;
  // upstream/rtl/vdp:595
  assign n3599 = n3602 ? n3595 : hbl_counter;
  // upstream/rtl/vdp:597
  assign n3600 = n3574 ? n3594 : n3598;
  // upstream/rtl/vdp:595
  assign n3601 = ce_vdp ? n3568 : last_x0;
  // upstream/rtl/vdp:595
  assign n3602 = n3574 & ce_vdp;
  // upstream/rtl/vdp:595
  assign n3603 = ce_vdp ? n3600 : hbl_irq;
  // upstream/rtl/vdp:590
  assign n3604 = ss_regs_set ? n3565 : n3601;
  // upstream/rtl/vdp:590
  assign n3605 = ss_regs_set ? n3566 : n3599;
  // upstream/rtl/vdp:590
  assign n3606 = ss_regs_set ? n3567 : n3603;
  // upstream/rtl/vdp:619
  assign n3614 = ss_regs_in[114:112]; // extract
  // upstream/rtl/vdp:620
  assign n3615 = ss_regs_in[117]; // extract
  // upstream/rtl/vdp:621
  assign n3616 = ss_regs_in[118]; // extract
  // upstream/rtl/vdp:622
  assign n3617 = ss_regs_in[119]; // extract
  // upstream/rtl/vdp:625
  assign n3618 = ss_regs_in[115]; // extract
  // upstream/rtl/vdp:625
  assign n3619 = ss_regs_in[8]; // extract
  // upstream/rtl/vdp:625
  assign n3620 = n3619 & n3618;
  // upstream/rtl/vdp:626
  assign n3621 = ss_regs_in[116]; // extract
  // upstream/rtl/vdp:626
  assign n3622 = ss_regs_in[3]; // extract
  // upstream/rtl/vdp:626
  assign n3623 = n3622 & n3621;
  // upstream/rtl/vdp:626
  assign n3624 = ~mask_line_irq;
  // upstream/rtl/vdp:626
  assign n3625 = n3624 & n3623;
  // upstream/rtl/vdp:625
  assign n3626 = n3620 | n3625;
  // upstream/rtl/vdp:627
  assign n3627 = ss_regs_in[114:112]; // extract
  // upstream/rtl/vdp:627
  assign n3629 = n3627 == 3'b000;
  // upstream/rtl/vdp:627
  assign n3632 = n3629 ? 1'b0 : 1'b1;
  // upstream/rtl/vdp:625
  assign n3634 = n3626 ? n3632 : 1'b1;
  // upstream/rtl/vdp:638
  assign n3635 = ~ce_vdp;
  // upstream/rtl/vdp:639
  assign n3637 = $unsigned(x) < $unsigned(9'b100000000);
  // upstream/rtl/vdp:639
  assign n3639 = $unsigned(x) > $unsigned(9'b111100101);
  // upstream/rtl/vdp:639
  assign n3640 = n3637 | n3639;
  // upstream/rtl/vdp:639
  assign n3642 = $unsigned(y) < $unsigned(9'b011101010);
  // upstream/rtl/vdp:639
  assign n3644 = $unsigned(y) >= $unsigned(9'b111110000);
  // upstream/rtl/vdp:639
  assign n3645 = n3642 | n3644;
  // upstream/rtl/vdp:639
  assign n3646 = n3645 & n3640;
  // upstream/rtl/vdp:640
  assign n3647 = ~line_overflow;
  // upstream/rtl/vdp:640
  assign n3648 = n3647 & spr_overflow;
  // upstream/rtl/vdp:638
  assign n3650 = n3656 ? 1'b1 : overflow_flag;
  // upstream/rtl/vdp:640
  assign n3652 = n3648 ? 1'b1 : line_overflow;
  // upstream/rtl/vdp:639
  assign n3653 = n3648 & n3646;
  // upstream/rtl/vdp:639
  assign n3655 = n3646 ? n3652 : 1'b0;
  // upstream/rtl/vdp:638
  assign n3656 = n3653 & n3635;
  // upstream/rtl/vdp:638
  assign n3657 = n3635 ? n3655 : line_overflow;
  // upstream/rtl/vdp:650
  assign n3658 = xspr_collide_shift[12:0]; // extract
  // upstream/rtl/vdp:651
  assign n3660 = $unsigned(x) <= $unsigned(9'b100000000);
  // upstream/rtl/vdp:651
  assign n3662 = n3660 ? spr_collide : 1'b0;
  // upstream/rtl/vdp:656
  assign n3663 = xspr_collide_shift[13]; // extract
  // upstream/rtl/vdp:656
  assign n3664 = display_on & n3663;
  // upstream/rtl/vdp:658
  assign n3666 = $unsigned(y) < $unsigned(9'b011101010);
  // upstream/rtl/vdp:658
  assign n3667 = ~xmode_m1;
  // upstream/rtl/vdp:658
  assign n3668 = ~xmode_m3;
  // upstream/rtl/vdp:658
  assign n3669 = n3668 & n3667;
  // upstream/rtl/vdp:658
  assign n3671 = $unsigned(y) >= $unsigned(9'b111110000);
  // upstream/rtl/vdp:658
  assign n3672 = n3671 & n3669;
  // upstream/rtl/vdp:658
  assign n3673 = n3666 | n3672;
  // upstream/rtl/vdp:657
  assign n3674 = n3673 & n3664;
  // upstream/rtl/vdp:656
  assign n3676 = n3674 ? 1'b1 : collide_flag;
  // upstream/rtl/vdp:663
  assign n3678 = reset_flags ? 1'b0 : n3676;
  // upstream/rtl/vdp:649
  assign n3680 = n3706 ? 1'b0 : n3650;
  // upstream/rtl/vdp:649
  assign n3682 = n3707 ? 1'b1 : n3657;
  // upstream/rtl/vdp:669
  assign n3683 = irq_frame_en & vbl_irq;
  // upstream/rtl/vdp:670
  assign n3684 = irq_line_en & hbl_irq;
  // upstream/rtl/vdp:670
  assign n3685 = ~mask_line_irq;
  // upstream/rtl/vdp:670
  assign n3686 = n3685 & n3684;
  // upstream/rtl/vdp:669
  assign n3687 = n3683 | n3686;
  // upstream/rtl/vdp:671
  assign n3688 = ~reset_flags;
  // upstream/rtl/vdp:671
  assign n3689 = n3688 & n3687;
  // upstream/rtl/vdp:672
  assign n3691 = irq_delay == 3'b000;
  // upstream/rtl/vdp:675
  assign n3693 = irq_delay - 3'b001;
  // upstream/rtl/vdp:672
  assign n3695 = n3691 ? 1'b0 : n3737;
  // upstream/rtl/vdp:672
  assign n3696 = n3691 ? irq_delay : n3693;
  // upstream/rtl/vdp:669
  assign n3698 = n3689 ? n3695 : 1'b1;
  // upstream/rtl/vdp:669
  assign n3700 = n3689 ? n3696 : 3'b111;
  // upstream/rtl/vdp:649
  assign n3701 = ce_vdp ? n3698 : n3737;
  // upstream/rtl/vdp:649
  assign n3702 = ce_vdp ? n3700 : irq_delay;
  // upstream/rtl/vdp:649
  assign n3703 = ce_vdp ? n3678 : collide_flag;
  // upstream/rtl/vdp:649
  assign n3704 = {n3658, n3662};
  // upstream/rtl/vdp:649
  assign n3705 = ce_vdp ? n3704 : xspr_collide_shift;
  // upstream/rtl/vdp:649
  assign n3706 = reset_flags & ce_vdp;
  // upstream/rtl/vdp:649
  assign n3707 = reset_flags & ce_vdp;
  // upstream/rtl/vdp:618
  assign n3708 = ss_regs_set ? n3634 : n3701;
  // upstream/rtl/vdp:618
  assign n3709 = ss_regs_set ? n3614 : n3702;
  // upstream/rtl/vdp:618
  assign n3710 = ss_regs_set ? n3615 : n3703;
  // upstream/rtl/vdp:618
  assign n3712 = ss_regs_set ? 14'b00000000000000 : n3705;
  // upstream/rtl/vdp:618
  assign n3713 = ss_regs_set ? n3616 : n3680;
  // upstream/rtl/vdp:618
  assign n3714 = ss_regs_set ? n3617 : n3682;
  // upstream/rtl/vdp:692
  assign n3725 = ~reset_n;
  // upstream/rtl/vdp:696
  assign n3726 = ss_regs_in[127:120]; // extract
  // upstream/rtl/vdp:698
  assign n3728 = x == 9'b111100111;
  // upstream/rtl/vdp:697
  assign n3729 = n3730 ? bg_scroll_x : bg_scroll_x_latched;
  // upstream/rtl/vdp:697
  assign n3730 = n3728 & ce_pix;
  // upstream/rtl/vdp:694
  assign n3731 = ss_regs_set ? n3726 : n3729;
  // upstream/rtl/vdp:692
  assign n3733 = n3725 ? 8'b00000000 : n3731;
  // upstream/rtl/vdp:91
  assign n3736 = {bg_scroll_x_latched, line_overflow, overflow_flag, collide_flag, hbl_irq, vbl_irq, irq_delay, hbl_counter, n3025, xram_cpu_read, cram_latch, vram_cpu_d_outl, n3022, address_ff, xram_cpu_a, irq_line_count, overscan, legacy_fg_color, spr_high_bits, spr_address, bg_scroll_y, bg_scroll_x, m2ct_address, m2mg_address, bg_address, spr_wide, spr_tall, mode_m3, mode_m1, irq_frame_en, display_on, mode_m2, mode_m4, spr_shift, irq_line_en, mask_column0, disable_vscroll, disable_hscroll};
  // upstream/rtl/vdp:617
  always @(posedge clk_sys)
    n3737 <= n3708;
  // upstream/rtl/vdp:32
  assign n3738 = ~n3032;
  // upstream/rtl/vdp:32
  assign n3739 = n3107 & n3738;
  // upstream/rtl/vdp:400
  assign n3740 = n3739 ? n3338 : n3741;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3741 <= n3740;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3742 <= 1'b1;
    else
      n3742 <= n3378;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3743 <= 1'b1;
    else
      n3743 <= n3379;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3744 <= 1'b0;
    else
      n3744 <= hl;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3745 <= 1'b0;
    else
      n3745 <= n3380;
  // upstream/rtl/vdp:124
  assign n3746 = ~n3032;
  // upstream/rtl/vdp:400
  assign n3747 = n3746 ? n3382 : data_write;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3748 <= n3747;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3749 <= 1'b0;
    else
      n3749 <= n3384;
  // upstream/rtl/vdp:126
  assign n3750 = ~n3032;
  // upstream/rtl/vdp:400
  assign n3751 = n3750 ? n3341 : to_cram;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3752 <= n3751;
  initial
    n3752 = 1'b0;
  // upstream/rtl/vdp:132
  assign n3753 = ~n3032;
  // upstream/rtl/vdp:400
  assign n3754 = n3753 ? n3386 : xram_cpu_a;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3755 <= n3754;
  // upstream/rtl/vdp:137
  assign n3756 = ~n3032;
  // upstream/rtl/vdp:400
  assign n3757 = n3756 ? n3387 : vram_cpu_d_outl;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3758 <= n3757;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3759 <= 8'b00000000;
    else
      n3759 <= n3388;
  // upstream/rtl/vdp:139
  assign n3760 = ~n3032;
  // upstream/rtl/vdp:400
  assign n3761 = n3760 ? n3389 : xram_cpu_a_incr;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3762 <= n3761;
  initial
    n3762 = 1'b0;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3763 <= 1'b0;
    else
      n3763 <= n3390;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3764 <= 1'b0;
    else
      n3764 <= n3347;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3765 <= 1'b0;
    else
      n3765 <= n3348;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3766 <= 1'b0;
    else
      n3766 <= n3349;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3767 <= 1'b1;
    else
      n3767 <= n3350;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3768 <= 4'b0000;
    else
      n3768 <= n3351;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3769 <= 1'b0;
    else
      n3769 <= n3352;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3770 <= 1'b1;
    else
      n3770 <= n3353;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3771 <= 8'b11111111;
    else
      n3771 <= n3354;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3772 <= 4'b1110;
    else
      n3772 <= n3355;
  // upstream/rtl/vdp:165
  assign n3773 = ~n3032;
  // upstream/rtl/vdp:400
  assign n3774 = n3773 ? n3356 : m2mg_address;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3775 <= n3774;
  initial
    n3775 = 3'b000;
  // upstream/rtl/vdp:166
  assign n3776 = ~n3032;
  // upstream/rtl/vdp:400
  assign n3777 = n3776 ? n3357 : m2ct_address;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3778 <= n3777;
  initial
    n3778 = 8'b11111111;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3779 <= 8'b00000000;
    else
      n3779 <= n3358;
  // upstream/rtl/vdp:691
  always @(posedge clk_sys)
    n3780 <= n3733;
  initial
    n3780 = 8'b00000000;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3781 <= 8'b00000000;
    else
      n3781 <= n3359;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3782 <= 7'b1111111;
    else
      n3782 <= n3360;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3783 <= 1'b0;
    else
      n3783 <= n3361;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3784 <= 1'b0;
    else
      n3784 <= n3362;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3785 <= 1'b0;
    else
      n3785 <= n3363;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3786 <= 3'b000;
    else
      n3786 <= n3364;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3787 <= 4'b0000;
    else
      n3787 <= n3365;
  // upstream/rtl/vdp:589
  always @(posedge clk_sys)
    n3788 <= n3604;
  initial
    n3788 = 1'b0;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3789 <= 1'b1;
    else
      n3789 <= n3410;
  // upstream/rtl/vdp:617
  always @(posedge clk_sys)
    n3790 <= n3709;
  initial
    n3790 = 3'b111;
  // upstream/rtl/vdp:617
  always @(posedge clk_sys)
    n3791 <= n3710;
  initial
    n3791 = 1'b0;
  // upstream/rtl/vdp:617
  always @(posedge clk_sys)
    n3792 <= n3712;
  initial
    n3792 = 14'b00000000000000;
  // upstream/rtl/vdp:617
  always @(posedge clk_sys)
    n3793 <= n3713;
  initial
    n3793 = 1'b0;
  // upstream/rtl/vdp:617
  always @(posedge clk_sys)
    n3794 <= n3714;
  initial
    n3794 = 1'b0;
  // upstream/rtl/vdp:589
  always @(posedge clk_sys)
    n3795 <= n3605;
  initial
    n3795 = 8'b00000000;
  // upstream/rtl/vdp:569
  always @(posedge clk_sys)
    n3796 <= n3559;
  // upstream/rtl/vdp:589
  always @(posedge clk_sys)
    n3797 <= n3606;
  // upstream/rtl/vdp:189
  assign n3798 = ~n3032;
  // upstream/rtl/vdp:189
  assign n3799 = n3102 & n3798;
  // upstream/rtl/vdp:400
  assign n3800 = n3799 ? n3103 : latched_x;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3801 <= n3800;
  // upstream/rtl/vdp:191
  assign n3802 = ~n3032;
  // upstream/rtl/vdp:400
  assign n3803 = n3802 ? n3121 : cram_latch;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys)
    n3804 <= n3803;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3805 <= 1'b0;
    else
      n3805 <= n3368;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3806 <= 1'b0;
    else
      n3806 <= n3369;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3807 <= 1'b0;
    else
      n3807 <= n3370;
  // upstream/rtl/vdp:400
  always @(posedge clk_sys or posedge n3032)
    if (n3032)
      n3808 <= 1'b1;
    else
      n3808 <= n3371;
endmodule
