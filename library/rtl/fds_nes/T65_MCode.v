// Derived from MiSTer NES T65(b), GHDL 6.0.0 conversion to Verilog-2001.
// Original notices, upstream revision and limitations in ORIGINS.txt.
// Copyright (c) 2002...2015
//               Daniel Wallner (jesus <at> opencores <dot> org)
//               Mike Johnson   (mikej <at> fpgaarcade <dot> com)
//               Wolfgang Scherr (WoS <at> pin4 <dot> at>
//               Morten Leikvoll ()
//
// All rights reserved
//
// Redistribution and use in source and synthezised forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// Redistributions of source code must retain the above copyright notice,
// this list of conditions and the following disclaimer.
//
// Redistributions in synthesized form must reproduce the above copyright
// notice, this list of conditions and the following disclaimer in the
// documentation and/or other materials provided with the distribution.
//
// Neither the name of the author nor the names of other contributors may
// be used to endorse or promote products derived from this software without
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
// PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.
//

module T65_MCode
  (input  [1:0] mode,
   input  bcd_en,
   input  [7:0] ir,
   input  [2:0] mcycle,
   input  [7:0] p,
   input  rdy_mod,
   output [2:0] lcycle,
   output [4:0] alu_op,
   output [3:0] set_busa_to,
   output [1:0] set_addr_to,
   output [3:0] write_data,
   output [1:0] jump,
   output [1:0] baadd,
   output [1:0] baquirk,
   output breakatna,
   output adadd,
   output addy,
   output pcadd,
   output inc_s,
   output dec_s,
   output lda,
   output ldp,
   output ldx,
   output ldy,
   output lds,
   output lddi,
   output ldalu,
   output ldad,
   output ldbal,
   output ldbah,
   output savep,
   output write);
  wire branch;
  wire alumore;
  wire [2:0] n1992;
  wire n1993;
  wire n1994;
  wire n1996;
  wire n1997;
  wire n1999;
  wire n2000;
  wire n2001;
  wire n2003;
  wire n2004;
  wire n2006;
  wire n2007;
  wire n2008;
  wire n2010;
  wire n2011;
  wire n2013;
  wire n2014;
  wire n2015;
  wire n2017;
  wire n2018;
  wire [6:0] n2019;
  reg n2020;
  wire [2:0] n2023;
  wire [1:0] n2024;
  wire [2:0] n2025;
  wire n2027;
  wire n2028;
  wire [3:0] n2031;
  wire [3:0] n2033;
  wire n2035;
  wire [2:0] n2036;
  wire n2038;
  wire n2039;
  wire [3:0] n2042;
  wire [3:0] n2044;
  wire n2046;
  wire [2:0] n2047;
  wire n2049;
  wire [3:0] n2052;
  wire n2055;
  wire [2:0] n2056;
  wire n2058;
  wire [2:0] n2059;
  wire n2061;
  wire n2062;
  wire [2:0] n2063;
  wire n2065;
  wire n2066;
  wire n2067;
  wire [3:0] n2070;
  wire [3:0] n2072;
  wire n2074;
  wire [2:0] n2075;
  reg [3:0] n2079;
  reg [3:0] n2081;
  reg n2083;
  wire n2085;
  wire [1:0] n2086;
  wire n2087;
  wire n2089;
  wire n2090;
  wire n2092;
  wire n2093;
  wire n2096;
  wire n2098;
  wire n2100;
  wire n2102;
  wire [2:0] n2103;
  wire n2105;
  wire [3:0] n2108;
  wire n2111;
  wire [2:0] n2112;
  reg [3:0] n2114;
  reg n2119;
  reg n2123;
  reg n2125;
  reg n2127;
  wire n2129;
  wire [1:0] n2130;
  wire n2131;
  wire n2132;
  wire n2135;
  wire n2137;
  reg [3:0] n2140;
  reg n2142;
  wire n2144;
  wire [1:0] n2145;
  wire n2146;
  wire n2147;
  wire n2150;
  wire n2152;
  reg [3:0] n2155;
  reg n2157;
  wire n2159;
  wire [3:0] n2160;
  reg [3:0] n2162;
  reg [3:0] n2165;
  reg n2168;
  reg n2171;
  reg n2174;
  reg n2177;
  wire [1:0] n2179;
  wire n2181;
  wire n2182;
  wire n2183;
  wire n2185;
  wire n2186;
  wire n2187;
  wire n2188;
  wire n2189;
  wire n2191;
  wire [3:0] n2194;
  wire [3:0] n2195;
  wire [4:0] n2196;
  wire n2198;
  wire n2200;
  wire n2202;
  wire n2204;
  wire n2206;
  wire n2208;
  wire [5:0] n2209;
  reg [1:0] n2216;
  reg [3:0] n2220;
  reg [1:0] n2223;
  reg n2228;
  reg n2231;
  reg n2236;
  wire n2238;
  wire n2240;
  wire n2242;
  wire n2244;
  wire n2246;
  wire n2248;
  wire [4:0] n2249;
  reg [1:0] n2254;
  reg [3:0] n2257;
  reg [1:0] n2261;
  reg n2265;
  reg n2268;
  reg n2272;
  wire n2274;
  wire n2276;
  wire n2278;
  wire n2280;
  wire n2282;
  wire n2284;
  wire [4:0] n2285;
  reg [3:0] n2287;
  reg [1:0] n2293;
  reg [1:0] n2296;
  reg n2301;
  reg n2304;
  reg n2307;
  wire n2309;
  wire n2311;
  wire n2313;
  wire n2315;
  wire n2317;
  wire n2319;
  wire [4:0] n2320;
  reg [1:0] n2325;
  reg [1:0] n2329;
  reg n2333;
  reg n2336;
  wire n2338;
  wire n2340;
  wire n2341;
  wire n2342;
  wire [2:0] n2345;
  wire n2348;
  wire n2349;
  wire n2350;
  wire n2351;
  wire [3:0] n2352;
  wire n2354;
  wire n2356;
  wire n2358;
  wire [3:0] n2360;
  wire n2363;
  wire n2365;
  wire n2367;
  wire [3:0] n2369;
  wire n2372;
  wire n2374;
  wire [3:0] n2375;
  reg [3:0] n2378;
  reg n2380;
  wire [1:0] n2384;
  wire [3:0] n2385;
  wire n2387;
  wire n2389;
  wire n2391;
  wire [1:0] n2392;
  reg [1:0] n2394;
  reg [3:0] n2395;
  reg n2398;
  reg n2400;
  wire n2402;
  wire n2404;
  wire n2405;
  wire n2407;
  wire n2408;
  wire n2410;
  wire n2411;
  wire n2413;
  wire n2414;
  wire n2415;
  wire [2:0] n2418;
  wire [3:0] n2420;
  wire n2422;
  wire n2424;
  wire n2426;
  wire n2428;
  wire n2430;
  wire n2432;
  wire n2434;
  wire n2436;
  wire [3:0] n2437;
  reg n2439;
  reg n2442;
  reg n2443;
  reg n2444;
  wire n2446;
  wire n2447;
  wire n2448;
  wire n2449;
  wire n2452;
  wire n2454;
  wire n2456;
  wire n2457;
  wire n2458;
  wire n2459;
  wire [1:0] n2462;
  wire n2464;
  wire n2466;
  wire n2468;
  wire n2470;
  wire [3:0] n2471;
  reg [3:0] n2473;
  reg [1:0] n2476;
  reg n2479;
  reg n2481;
  reg n2483;
  wire n2485;
  wire n2487;
  wire n2488;
  wire n2490;
  wire n2491;
  wire n2493;
  wire n2494;
  wire n2496;
  wire n2498;
  wire [1:0] n2499;
  reg [1:0] n2502;
  wire n2504;
  wire n2506;
  wire n2507;
  wire n2509;
  wire n2510;
  wire n2512;
  wire n2514;
  wire [1:0] n2515;
  reg [3:0] n2517;
  wire n2519;
  wire n2521;
  wire n2523;
  wire [1:0] n2524;
  reg [3:0] n2526;
  wire n2528;
  wire n2530;
  wire n2532;
  wire n2534;
  wire n2536;
  wire [1:0] n2537;
  reg [3:0] n2539;
  wire n2541;
  wire n2543;
  wire n2544;
  wire n2551;
  wire n2553;
  wire n2554;
  wire n2556;
  wire n2557;
  wire n2559;
  wire n2560;
  wire n2567;
  wire n2569;
  wire n2570;
  wire n2572;
  wire n2574;
  wire [1:0] n2575;
  reg [3:0] n2577;
  wire n2579;
  wire n2581;
  wire n2582;
  wire n2584;
  wire n2586;
  wire n2588;
  wire [1:0] n2589;
  reg [3:0] n2591;
  wire n2593;
  wire n2595;
  wire n2597;
  wire [1:0] n2598;
  reg [1:0] n2601;
  wire n2603;
  wire [15:0] n2606;
  reg [2:0] n2612;
  reg [3:0] n2614;
  reg [1:0] n2616;
  reg [3:0] n2617;
  reg [1:0] n2619;
  reg n2621;
  reg n2623;
  reg n2626;
  reg n2628;
  reg n2631;
  reg n2633;
  reg n2635;
  reg n2637;
  reg n2639;
  reg n2641;
  wire n2643;
  wire n2645;
  wire n2646;
  wire n2648;
  wire n2649;
  wire n2651;
  wire n2652;
  wire n2654;
  wire n2655;
  wire [1:0] n2656;
  wire n2658;
  wire n2660;
  wire n2661;
  wire n2662;
  wire [2:0] n2665;
  wire [2:0] n2667;
  wire n2670;
  wire n2672;
  wire n2674;
  wire n2676;
  wire [2:0] n2677;
  wire n2679;
  wire n2682;
  wire n2684;
  wire n2686;
  wire n2687;
  wire n2688;
  wire [1:0] n2689;
  wire n2691;
  wire n2692;
  wire [1:0] n2695;
  wire n2698;
  wire n2701;
  wire n2703;
  wire n2705;
  wire n2707;
  wire [6:0] n2708;
  reg [3:0] n2710;
  reg [1:0] n2717;
  reg [1:0] n2720;
  reg [1:0] n2723;
  reg n2726;
  reg n2728;
  reg n2731;
  reg n2734;
  reg n2737;
  reg n2740;
  reg n2743;
  reg n2746;
  reg n2749;
  wire n2751;
  wire n2753;
  wire n2754;
  wire [2:0] n2755;
  wire n2757;
  wire n2759;
  wire n2761;
  reg [1:0] n2764;
  wire n2766;
  wire n2768;
  wire [2:0] n2769;
  wire n2771;
  wire n2773;
  wire n2774;
  wire n2776;
  wire n2777;
  wire n2779;
  wire n2780;
  wire n2782;
  wire n2784;
  wire [3:0] n2787;
  wire n2789;
  wire [3:0] n2790;
  reg [3:0] n2794;
  reg n2799;
  reg n2801;
  wire n2803;
  reg [1:0] n2806;
  wire [3:0] n2807;
  wire [1:0] n2809;
  wire n2810;
  wire n2811;
  wire n2813;
  wire n2815;
  wire n2817;
  wire [3:0] n2818;
  wire n2820;
  wire [3:0] n2821;
  wire n2823;
  wire n2824;
  wire [3:0] n2825;
  wire n2827;
  wire n2828;
  wire [2:0] n2831;
  wire [1:0] n2834;
  wire [2:0] n2836;
  wire [1:0] n2838;
  wire n2840;
  wire n2842;
  wire [1:0] n2843;
  reg [2:0] n2845;
  reg [1:0] n2847;
  reg n2848;
  wire n2850;
  wire n2852;
  wire n2853;
  wire [2:0] n2854;
  wire n2856;
  wire n2859;
  wire n2861;
  wire [2:0] n2862;
  wire n2864;
  wire n2867;
  wire n2869;
  wire n2871;
  wire [2:0] n2872;
  reg [1:0] n2875;
  reg [1:0] n2878;
  reg n2881;
  reg n2883;
  reg n2885;
  wire n2887;
  wire [1:0] n2888;
  wire n2890;
  wire n2891;
  wire n2892;
  wire n2894;
  wire n2895;
  wire n2896;
  wire n2897;
  wire n2898;
  wire n2900;
  wire n2901;
  wire n2902;
  wire n2904;
  wire n2906;
  wire n2908;
  wire n2911;
  wire n2913;
  wire n2915;
  wire n2917;
  wire n2918;
  wire n2919;
  wire [3:0] n2921;
  wire n2924;
  wire n2927;
  wire n2929;
  wire [3:0] n2930;
  reg [3:0] n2931;
  reg [1:0] n2936;
  reg [1:0] n2939;
  reg n2942;
  reg n2945;
  reg n2948;
  reg n2951;
  reg n2954;
  reg n2956;
  wire [1:0] n2957;
  wire n2959;
  wire n2961;
  wire n2963;
  wire [2:0] n2964;
  wire n2966;
  wire n2969;
  wire n2971;
  wire n2973;
  wire [2:0] n2974;
  reg [1:0] n2977;
  reg [1:0] n2980;
  reg n2983;
  reg n2985;
  wire [2:0] n2988;
  wire [3:0] n2989;
  wire [1:0] n2990;
  wire [1:0] n2991;
  wire n2992;
  wire n2994;
  wire n2996;
  wire n2997;
  wire n2999;
  wire n3000;
  wire n3002;
  wire n3004;
  wire n3006;
  wire n3007;
  wire n3009;
  wire n3010;
  wire [1:0] n3011;
  wire n3013;
  wire [4:0] n3014;
  wire n3016;
  wire n3017;
  wire n3018;
  wire n3019;
  wire n3021;
  wire n3023;
  wire [1:0] n3024;
  reg [1:0] n3028;
  reg n3031;
  wire n3033;
  wire n3035;
  wire [1:0] n3038;
  wire n3040;
  wire [1:0] n3043;
  wire n3045;
  wire n3047;
  wire [1:0] n3050;
  wire [1:0] n3053;
  wire [1:0] n3056;
  wire n3058;
  wire n3060;
  wire [3:0] n3061;
  reg [1:0] n3063;
  reg [1:0] n3067;
  reg [1:0] n3069;
  reg n3073;
  reg n3076;
  reg n3079;
  wire [2:0] n3082;
  wire [1:0] n3084;
  wire [1:0] n3085;
  wire [1:0] n3087;
  wire n3088;
  wire n3090;
  wire n3092;
  wire [2:0] n3093;
  wire n3095;
  wire n3098;
  wire n3100;
  wire n3102;
  wire [2:0] n3103;
  wire n3105;
  wire n3108;
  wire n3110;
  wire n3112;
  wire [3:0] n3113;
  reg [1:0] n3116;
  reg [1:0] n3120;
  reg n3123;
  reg n3126;
  reg n3128;
  reg n3130;
  wire [2:0] n3132;
  wire [1:0] n3133;
  wire [1:0] n3134;
  wire [1:0] n3136;
  wire n3138;
  wire n3139;
  wire n3140;
  wire n3142;
  wire n3144;
  wire n3146;
  wire [1:0] n3147;
  wire n3149;
  wire n3150;
  wire n3151;
  wire n3153;
  wire n3154;
  wire n3155;
  wire n3156;
  wire n3157;
  wire n3159;
  wire n3160;
  wire n3161;
  wire n3163;
  wire n3165;
  wire n3167;
  wire n3169;
  wire n3172;
  wire n3174;
  wire n3176;
  wire n3178;
  wire n3179;
  wire n3180;
  wire [3:0] n3182;
  wire n3185;
  wire n3187;
  wire [4:0] n3188;
  reg [3:0] n3189;
  reg [1:0] n3194;
  reg [1:0] n3198;
  reg n3201;
  reg n3204;
  reg n3207;
  reg n3210;
  reg n3213;
  reg n3216;
  reg n3218;
  wire [1:0] n3219;
  wire n3221;
  wire n3223;
  wire n3225;
  wire n3227;
  wire [2:0] n3228;
  wire n3230;
  wire n3233;
  wire n3235;
  wire n3237;
  wire [3:0] n3238;
  reg [1:0] n3241;
  reg [1:0] n3245;
  reg n3248;
  reg n3251;
  reg n3253;
  wire [2:0] n3256;
  wire [3:0] n3257;
  wire [1:0] n3258;
  wire [1:0] n3259;
  wire n3260;
  wire n3262;
  wire n3264;
  wire n3265;
  wire n3266;
  wire n3268;
  wire n3269;
  wire n3271;
  wire n3273;
  wire n3275;
  wire n3276;
  wire n3278;
  wire n3279;
  wire [2:0] n3282;
  wire n3284;
  wire n3286;
  wire n3288;
  wire [2:0] n3289;
  reg [1:0] n3293;
  reg n3296;
  reg n3299;
  wire n3301;
  wire [1:0] n3302;
  wire n3304;
  wire n3306;
  wire n3307;
  wire n3308;
  wire [2:0] n3311;
  wire [2:0] n3313;
  wire n3316;
  wire n3318;
  wire n3320;
  wire n3322;
  wire [2:0] n3323;
  wire n3325;
  wire [3:0] n3326;
  wire n3328;
  wire [1:0] n3331;
  wire n3332;
  wire n3333;
  wire n3335;
  wire n3336;
  wire n3339;
  wire [1:0] n3341;
  wire n3343;
  wire n3346;
  wire n3348;
  wire n3350;
  wire n3351;
  wire n3352;
  wire [1:0] n3353;
  wire n3355;
  wire n3356;
  wire [1:0] n3359;
  wire n3362;
  wire n3365;
  wire n3367;
  wire n3369;
  wire n3371;
  wire [6:0] n3372;
  reg [3:0] n3375;
  reg [1:0] n3382;
  reg [1:0] n3385;
  reg [1:0] n3390;
  reg [1:0] n3392;
  reg n3394;
  reg n3396;
  reg n3399;
  reg n3402;
  reg n3405;
  reg n3408;
  reg n3411;
  reg n3414;
  reg n3417;
  wire n3419;
  wire n3421;
  wire n3422;
  wire [1:0] n3423;
  wire n3425;
  wire n3426;
  wire n3427;
  wire n3429;
  wire n3430;
  wire n3431;
  wire n3432;
  wire n3433;
  wire n3435;
  wire n3436;
  wire n3437;
  wire n3439;
  wire n3441;
  wire n3443;
  wire n3445;
  wire n3448;
  wire n3450;
  wire n3452;
  wire n3453;
  wire n3454;
  wire n3457;
  wire n3459;
  wire n3461;
  wire n3462;
  wire n3463;
  wire [3:0] n3465;
  wire n3468;
  wire n3470;
  wire [4:0] n3471;
  reg [3:0] n3472;
  reg [1:0] n3478;
  reg [1:0] n3481;
  reg n3484;
  reg n3487;
  reg n3490;
  reg n3493;
  reg n3496;
  reg n3499;
  reg n3501;
  wire [1:0] n3502;
  wire n3504;
  wire n3505;
  wire n3506;
  wire n3508;
  wire n3510;
  wire n3512;
  wire [2:0] n3513;
  wire n3515;
  wire n3518;
  wire [2:0] n3519;
  wire n3521;
  wire n3524;
  wire n3526;
  wire n3528;
  wire [3:0] n3529;
  reg [1:0] n3533;
  reg [1:0] n3536;
  reg n3539;
  reg n3541;
  reg n3544;
  reg n3546;
  wire [2:0] n3549;
  wire [3:0] n3550;
  wire [1:0] n3551;
  wire [1:0] n3552;
  wire n3553;
  wire n3555;
  wire n3556;
  wire n3558;
  wire n3560;
  wire n3561;
  wire n3563;
  wire n3564;
  wire n3566;
  wire n3568;
  wire n3570;
  wire n3571;
  wire n3573;
  wire n3574;
  wire n3576;
  wire n3577;
  wire [1:0] n3578;
  wire n3580;
  wire n3582;
  wire n3583;
  wire n3584;
  wire [2:0] n3587;
  wire [2:0] n3589;
  wire n3592;
  wire n3594;
  wire n3596;
  wire [2:0] n3597;
  wire n3599;
  wire [3:0] n3600;
  wire n3602;
  wire [1:0] n3605;
  wire n3606;
  wire n3607;
  wire n3609;
  wire n3610;
  wire n3613;
  wire [1:0] n3615;
  wire n3617;
  wire n3620;
  wire n3622;
  wire n3624;
  wire n3625;
  wire n3626;
  wire [1:0] n3627;
  wire n3629;
  wire n3630;
  wire [1:0] n3633;
  wire n3636;
  wire n3639;
  wire n3641;
  wire n3643;
  wire n3645;
  wire [5:0] n3646;
  reg [3:0] n3649;
  reg [1:0] n3654;
  reg [1:0] n3658;
  reg [1:0] n3662;
  reg [1:0] n3664;
  reg n3666;
  reg n3668;
  reg n3671;
  reg n3674;
  reg n3677;
  reg n3680;
  reg n3683;
  reg n3686;
  wire n3688;
  wire n3690;
  wire n3691;
  wire [1:0] n3692;
  wire n3694;
  wire n3695;
  wire n3696;
  wire n3698;
  wire n3699;
  wire n3700;
  wire n3701;
  wire n3702;
  wire n3704;
  wire n3705;
  wire n3706;
  wire n3708;
  wire n3710;
  wire n3712;
  wire n3714;
  wire n3716;
  wire n3719;
  wire n3721;
  wire n3723;
  wire n3725;
  wire n3726;
  wire n3727;
  wire [3:0] n3729;
  wire n3732;
  wire n3734;
  wire [5:0] n3735;
  reg [3:0] n3737;
  reg [1:0] n3743;
  reg [1:0] n3747;
  reg [1:0] n3751;
  reg n3754;
  reg n3757;
  reg n3760;
  reg n3763;
  reg n3766;
  reg n3769;
  reg n3771;
  wire [1:0] n3772;
  wire n3774;
  wire n3776;
  wire n3777;
  wire n3778;
  wire n3779;
  wire [1:0] n3780;
  wire n3782;
  wire n3783;
  wire n3785;
  wire n3786;
  wire n3788;
  wire n3790;
  wire [1:0] n3791;
  wire n3793;
  wire [3:0] n3794;
  wire n3796;
  wire n3797;
  wire [3:0] n3800;
  wire n3802;
  wire [2:0] n3803;
  wire n3805;
  wire [1:0] n3806;
  wire n3808;
  wire n3810;
  wire n3811;
  wire n3813;
  wire [1:0] n3814;
  reg [1:0] n3818;
  wire [1:0] n3820;
  wire n3823;
  wire n3826;
  wire n3828;
  wire n3830;
  wire [4:0] n3831;
  reg [3:0] n3832;
  reg [1:0] n3836;
  reg [1:0] n3840;
  reg [1:0] n3844;
  reg [1:0] n3846;
  reg n3848;
  reg n3851;
  reg n3854;
  reg n3856;
  wire [2:0] n3859;
  wire [3:0] n3860;
  wire [1:0] n3861;
  wire [1:0] n3862;
  wire [1:0] n3863;
  wire [1:0] n3865;
  wire n3867;
  wire n3868;
  wire n3870;
  wire n3872;
  wire n3873;
  wire n3874;
  wire n3876;
  wire n3877;
  wire n3879;
  wire n3881;
  wire n3883;
  wire n3884;
  wire n3886;
  wire n3887;
  wire n3889;
  wire n3890;
  wire [13:0] n3891;
  reg [2:0] n3894;
  reg [3:0] n3896;
  reg [1:0] n3898;
  reg [3:0] n3900;
  reg [1:0] n3902;
  reg [1:0] n3905;
  reg [1:0] n3908;
  reg n3911;
  reg n3914;
  reg n3917;
  reg n3920;
  reg n3923;
  reg n3926;
  reg n3928;
  reg n3930;
  reg n3932;
  reg n3933;
  reg n3934;
  reg n3936;
  reg n3939;
  reg n3942;
  reg n3945;
  reg n3948;
  reg n3951;
  reg n3954;
  reg n3957;
  wire [1:0] n3962;
  wire [2:0] n3963;
  wire [2:0] n3964;
  wire n3966;
  wire n3968;
  wire n3969;
  wire n3971;
  wire n3973;
  wire [2:0] n3974;
  reg [4:0] n3979;
  wire n3981;
  wire n3983;
  wire n3984;
  wire n3986;
  wire n3987;
  wire [2:0] n3988;
  wire n3990;
  wire n3992;
  wire n3993;
  wire n3995;
  wire [1:0] n3996;
  reg [4:0] n4000;
  wire n4002;
  wire [2:0] n4003;
  wire n4005;
  reg [4:0] n4008;
  wire n4010;
  wire [2:0] n4011;
  wire n4013;
  reg [4:0] n4016;
  wire [2:0] n4017;
  reg [4:0] n4018;
  wire n4020;
  wire [2:0] n4021;
  wire [30:0] n4022;
  wire n4024;
  wire n4026;
  wire n4028;
  wire n4030;
  wire n4032;
  wire n4034;
  wire n4036;
  wire [6:0] n4037;
  reg [4:0] n4046;
  wire n4048;
  wire [2:0] n4049;
  wire [30:0] n4050;
  wire [2:0] n4051;
  wire n4053;
  wire n4055;
  wire n4056;
  wire [4:0] n4059;
  wire n4062;
  wire [2:0] n4063;
  wire n4065;
  wire n4067;
  wire n4068;
  wire [4:0] n4071;
  wire n4074;
  wire n4076;
  wire n4078;
  wire [2:0] n4079;
  wire n4081;
  wire [4:0] n4084;
  wire n4087;
  wire n4089;
  wire n4091;
  wire [6:0] n4092;
  reg [4:0] n4098;
  wire n4100;
  wire [2:0] n4101;
  wire [30:0] n4102;
  wire n4104;
  wire [4:0] n4107;
  wire n4109;
  wire n4111;
  wire n4113;
  wire n4115;
  wire n4117;
  wire n4118;
  wire n4120;
  wire [2:0] n4121;
  wire [30:0] n4122;
  wire n4124;
  wire n4126;
  wire n4128;
  wire n4130;
  wire n4132;
  wire n4134;
  wire n4136;
  wire [6:0] n4137;
  reg [4:0] n4146;
  wire [2:0] n4147;
  wire [30:0] n4148;
  wire n4150;
  wire n4152;
  wire n4154;
  wire n4156;
  wire n4158;
  wire n4160;
  wire [2:0] n4161;
  wire n4163;
  wire [4:0] n4166;
  wire n4169;
  wire [6:0] n4170;
  reg [4:0] n4178;
  wire [4:0] n4179;
  wire [4:0] n4181;
  wire [4:0] n4183;
  wire [4:0] n4185;
  wire [4:0] n4187;
  reg [4:0] n4188;
  wire [2:0] n4189;
  reg [4:0] n4190;
  assign lcycle = n3894;
  assign alu_op = n4190;
  assign set_busa_to = n3896;
  assign set_addr_to = n3898;
  assign write_data = n3900;
  assign jump = n3902;
  assign baadd = n3905;
  assign baquirk = n3908;
  assign breakatna = n3911;
  assign adadd = n3914;
  assign addy = n3917;
  assign pcadd = n3920;
  assign inc_s = n3923;
  assign dec_s = n3926;
  assign lda = n3928;
  assign ldp = n3930;
  assign ldx = n3932;
  assign ldy = n3933;
  assign lds = n3934;
  assign lddi = n3936;
  assign ldalu = n3939;
  assign ldad = n3942;
  assign ldbal = n3945;
  assign ldbah = n3948;
  assign savep = n3951;
  assign write = n3954;
  // T65_MCode L97
  assign branch = n2020;
  // T65_MCode L98
  assign alumore = n3957;
  assign n1992 = ir[7:5];
  assign n1993 = p[7];
  // T65_MCode L103
  assign n1994 = ~n1993;
  // T65_MCode L103
  assign n1996 = n1992 == 3'b000;
  assign n1997 = p[7];
  // T65_MCode L104
  assign n1999 = n1992 == 3'b001;
  assign n2000 = p[6];
  // T65_MCode L105
  assign n2001 = ~n2000;
  // T65_MCode L105
  assign n2003 = n1992 == 3'b010;
  assign n2004 = p[6];
  // T65_MCode L106
  assign n2006 = n1992 == 3'b011;
  assign n2007 = p[0];
  // T65_MCode L107
  assign n2008 = ~n2007;
  // T65_MCode L107
  assign n2010 = n1992 == 3'b100;
  assign n2011 = p[0];
  // T65_MCode L108
  assign n2013 = n1992 == 3'b101;
  assign n2014 = p[1];
  // T65_MCode L109
  assign n2015 = ~n2014;
  // T65_MCode L109
  assign n2017 = n1992 == 3'b110;
  assign n2018 = p[1];
  // T65_MCode L102
  assign n2019 = {n2017, n2013, n2010, n2006, n2003, n1999, n1996};
  // T65_MCode L102
  always @*
    case (n2019)
      7'b1000000: n2020 = n2015;
      7'b0100000: n2020 = n2011;
      7'b0010000: n2020 = n2008;
      7'b0001000: n2020 = n2004;
      7'b0000100: n2020 = n2001;
      7'b0000010: n2020 = n1997;
      7'b0000001: n2020 = n1994;
      default: n2020 = n2018;
    endcase
  assign n2023 = ir[7:5];
  assign n2024 = ir[1:0];
  assign n2025 = ir[4:2];
  // T65_MCode L146
  assign n2027 = n2025 == 3'b111;
  // T65_MCode L147
  assign n2028 = ~rdy_mod;
  // T65_MCode L147
  assign n2031 = n2028 ? 4'b1011 : 4'b0011;
  // T65_MCode L146
  assign n2033 = n2027 ? n2031 : 4'b0011;
  // T65_MCode L144
  assign n2035 = n2024 == 2'b00;
  assign n2036 = ir[4:2];
  // T65_MCode L157
  assign n2038 = n2036 == 3'b111;
  // T65_MCode L158
  assign n2039 = ~rdy_mod;
  // T65_MCode L158
  assign n2042 = n2039 ? 4'b1010 : 4'b0010;
  // T65_MCode L157
  assign n2044 = n2038 ? n2042 : 4'b0010;
  // T65_MCode L155
  assign n2046 = n2024 == 2'b10;
  assign n2047 = ir[4:2];
  // T65_MCode L167
  assign n2049 = n2047 == 3'b110;
  // T65_MCode L167
  assign n2052 = n2049 ? 4'b1001 : 4'b0001;
  // T65_MCode L167
  assign n2055 = n2049 ? 1'b1 : 1'b0;
  assign n2056 = ir[4:2];
  // T65_MCode L173
  assign n2058 = n2056 == 3'b111;
  assign n2059 = ir[4:2];
  // T65_MCode L173
  assign n2061 = n2059 == 3'b110;
  // T65_MCode L173
  assign n2062 = n2058 | n2061;
  assign n2063 = ir[4:2];
  // T65_MCode L173
  assign n2065 = n2063 == 3'b100;
  // T65_MCode L173
  assign n2066 = n2062 | n2065;
  // T65_MCode L174
  assign n2067 = ~rdy_mod;
  // T65_MCode L174
  assign n2070 = n2067 ? 4'b1001 : 4'b1000;
  // T65_MCode L173
  assign n2072 = n2066 ? n2070 : 4'b1000;
  // T65_MCode L166
  assign n2074 = n2024 == 2'b11;
  // T65_MCode L143
  assign n2075 = {n2074, n2046, n2035};
  // T65_MCode L143
  always @*
    case (n2075)
      3'b100: n2079 = n2052;
      3'b010: n2079 = 4'b0010;
      3'b001: n2079 = 4'b0011;
      default: n2079 = 4'b0001;
    endcase
  // T65_MCode L143
  always @*
    case (n2075)
      3'b100: n2081 = n2072;
      3'b010: n2081 = n2044;
      3'b001: n2081 = n2033;
      default: n2081 = 4'b0001;
    endcase
  // T65_MCode L143
  always @*
    case (n2075)
      3'b100: n2083 = n2055;
      3'b010: n2083 = 1'b0;
      3'b001: n2083 = 1'b0;
      default: n2083 = 1'b0;
    endcase
  // T65_MCode L142
  assign n2085 = n2023 == 3'b100;
  assign n2086 = ir[1:0];
  assign n2087 = ir[4];
  // T65_MCode L189
  assign n2089 = n2087 != 1'b1;
  assign n2090 = ir[2];
  // T65_MCode L189
  assign n2092 = n2090 != 1'b0;
  // T65_MCode L189
  assign n2093 = n2089 | n2092;
  // T65_MCode L189
  assign n2096 = n2093 ? 1'b1 : 1'b0;
  // T65_MCode L188
  assign n2098 = n2086 == 2'b00;
  // T65_MCode L192
  assign n2100 = n2086 == 2'b01;
  // T65_MCode L194
  assign n2102 = n2086 == 2'b10;
  assign n2103 = ir[4:2];
  // T65_MCode L199
  assign n2105 = n2103 == 3'b110;
  // T65_MCode L199
  assign n2108 = n2105 ? 4'b0100 : 4'b0000;
  // T65_MCode L199
  assign n2111 = n2105 ? 1'b1 : 1'b0;
  // T65_MCode L187
  assign n2112 = {n2102, n2100, n2098};
  // T65_MCode L187
  always @*
    case (n2112)
      3'b100: n2114 = 4'b0000;
      3'b010: n2114 = 4'b0000;
      3'b001: n2114 = 4'b0000;
      default: n2114 = n2108;
    endcase
  // T65_MCode L187
  always @*
    case (n2112)
      3'b100: n2119 = 1'b0;
      3'b010: n2119 = 1'b1;
      3'b001: n2119 = 1'b0;
      default: n2119 = 1'b1;
    endcase
  // T65_MCode L187
  always @*
    case (n2112)
      3'b100: n2123 = 1'b1;
      3'b010: n2123 = 1'b0;
      3'b001: n2123 = 1'b0;
      default: n2123 = 1'b1;
    endcase
  // T65_MCode L187
  always @*
    case (n2112)
      3'b100: n2125 = 1'b0;
      3'b010: n2125 = 1'b0;
      3'b001: n2125 = n2096;
      default: n2125 = 1'b0;
    endcase
  // T65_MCode L187
  always @*
    case (n2112)
      3'b100: n2127 = 1'b0;
      3'b010: n2127 = 1'b0;
      3'b001: n2127 = 1'b0;
      default: n2127 = n2111;
    endcase
  // T65_MCode L185
  assign n2129 = n2023 == 3'b101;
  assign n2130 = ir[1:0];
  assign n2131 = ir[4];
  // T65_MCode L207
  assign n2132 = ~n2131;
  // T65_MCode L207
  assign n2135 = n2132 ? 1'b1 : 1'b0;
  // T65_MCode L206
  assign n2137 = n2130 == 2'b00;
  // T65_MCode L205
  always @*
    case (n2137)
      1'b1: n2140 = 4'b0011;
      default: n2140 = 4'b0001;
    endcase
  // T65_MCode L205
  always @*
    case (n2137)
      1'b1: n2142 = n2135;
      default: n2142 = 1'b0;
    endcase
  // T65_MCode L204
  assign n2144 = n2023 == 3'b110;
  assign n2145 = ir[1:0];
  assign n2146 = ir[4];
  // T65_MCode L217
  assign n2147 = ~n2146;
  // T65_MCode L217
  assign n2150 = n2147 ? 1'b1 : 1'b0;
  // T65_MCode L216
  assign n2152 = n2145 == 2'b00;
  // T65_MCode L215
  always @*
    case (n2152)
      1'b1: n2155 = 4'b0010;
      default: n2155 = 4'b0001;
    endcase
  // T65_MCode L215
  always @*
    case (n2152)
      1'b1: n2157 = n2150;
      default: n2157 = 1'b0;
    endcase
  // T65_MCode L214
  assign n2159 = n2023 == 3'b111;
  // T65_MCode L141
  assign n2160 = {n2159, n2144, n2129, n2085};
  // T65_MCode L141
  always @*
    case (n2160)
      4'b1000: n2162 = n2155;
      4'b0100: n2162 = n2140;
      4'b0010: n2162 = n2114;
      4'b0001: n2162 = n2079;
      default: n2162 = 4'b0001;
    endcase
  // T65_MCode L141
  always @*
    case (n2160)
      4'b1000: n2165 = 4'b0000;
      4'b0100: n2165 = 4'b0000;
      4'b0010: n2165 = 4'b0000;
      4'b0001: n2165 = n2081;
      default: n2165 = 4'b0000;
    endcase
  // T65_MCode L141
  always @*
    case (n2160)
      4'b1000: n2168 = 1'b0;
      4'b0100: n2168 = 1'b0;
      4'b0010: n2168 = n2119;
      4'b0001: n2168 = 1'b0;
      default: n2168 = 1'b0;
    endcase
  // T65_MCode L141
  always @*
    case (n2160)
      4'b1000: n2171 = n2157;
      4'b0100: n2171 = 1'b0;
      4'b0010: n2171 = n2123;
      4'b0001: n2171 = 1'b0;
      default: n2171 = 1'b0;
    endcase
  // T65_MCode L141
  always @*
    case (n2160)
      4'b1000: n2174 = 1'b0;
      4'b0100: n2174 = n2142;
      4'b0010: n2174 = n2125;
      4'b0001: n2174 = 1'b0;
      default: n2174 = 1'b0;
    endcase
  // T65_MCode L141
  always @*
    case (n2160)
      4'b1000: n2177 = 1'b0;
      4'b0100: n2177 = 1'b0;
      4'b0010: n2177 = n2127;
      4'b0001: n2177 = n2083;
      default: n2177 = 1'b0;
    endcase
  assign n2179 = ir[7:6];
  // T65_MCode L227
  assign n2181 = n2179 != 2'b10;
  assign n2182 = ir[1];
  // T65_MCode L227
  assign n2183 = n2182 & n2181;
  // T65_MCode L227
  assign n2185 = mode == 2'b00;
  assign n2186 = ir[0];
  // T65_MCode L227
  assign n2187 = ~n2186;
  // T65_MCode L227
  assign n2188 = n2185 | n2187;
  // T65_MCode L227
  assign n2189 = n2188 & n2183;
  // T65_MCode L228
  assign n2191 = ir == 8'b11101011;
  // T65_MCode L228
  assign n2194 = n2191 ? 4'b0001 : 4'b0000;
  // T65_MCode L227
  assign n2195 = n2189 ? n2194 : n2162;
  assign n2196 = ir[4:0];
  // T65_MCode L248
  assign n2198 = mcycle == 3'b001;
  // T65_MCode L252
  assign n2200 = mcycle == 3'b010;
  // T65_MCode L257
  assign n2202 = mcycle == 3'b011;
  // T65_MCode L262
  assign n2204 = mcycle == 3'b100;
  // T65_MCode L265
  assign n2206 = mcycle == 3'b101;
  // T65_MCode L268
  assign n2208 = mcycle == 3'b110;
  // T65_MCode L247
  assign n2209 = {n2208, n2206, n2204, n2202, n2200, n2198};
  // T65_MCode L247
  always @*
    case (n2209)
      6'b100000: n2216 = 2'b00;
      6'b010000: n2216 = 2'b11;
      6'b001000: n2216 = 2'b11;
      6'b000100: n2216 = 2'b01;
      6'b000010: n2216 = 2'b01;
      6'b000001: n2216 = 2'b01;
      default: n2216 = 2'b00;
    endcase
  // T65_MCode L247
  always @*
    case (n2209)
      6'b100000: n2220 = n2165;
      6'b010000: n2220 = n2165;
      6'b001000: n2220 = n2165;
      6'b000100: n2220 = 4'b0101;
      6'b000010: n2220 = 4'b0110;
      6'b000001: n2220 = 4'b0111;
      default: n2220 = n2165;
    endcase
  // T65_MCode L247
  always @*
    case (n2209)
      6'b100000: n2223 = 2'b10;
      6'b010000: n2223 = 2'b00;
      6'b001000: n2223 = 2'b00;
      6'b000100: n2223 = 2'b00;
      6'b000010: n2223 = 2'b00;
      6'b000001: n2223 = 2'b00;
      default: n2223 = 2'b00;
    endcase
  // T65_MCode L247
  always @*
    case (n2209)
      6'b100000: n2228 = 1'b0;
      6'b010000: n2228 = 1'b0;
      6'b001000: n2228 = 1'b1;
      6'b000100: n2228 = 1'b1;
      6'b000010: n2228 = 1'b1;
      6'b000001: n2228 = 1'b0;
      default: n2228 = 1'b0;
    endcase
  // T65_MCode L247
  always @*
    case (n2209)
      6'b100000: n2231 = 1'b0;
      6'b010000: n2231 = 1'b1;
      6'b001000: n2231 = 1'b0;
      6'b000100: n2231 = 1'b0;
      6'b000010: n2231 = 1'b0;
      6'b000001: n2231 = 1'b0;
      default: n2231 = 1'b0;
    endcase
  // T65_MCode L247
  always @*
    case (n2209)
      6'b100000: n2236 = 1'b0;
      6'b010000: n2236 = 1'b0;
      6'b001000: n2236 = 1'b0;
      6'b000100: n2236 = 1'b1;
      6'b000010: n2236 = 1'b1;
      6'b000001: n2236 = 1'b1;
      default: n2236 = 1'b0;
    endcase
  // T65_MCode L244
  assign n2238 = ir == 8'b00000000;
  // T65_MCode L275
  assign n2240 = mcycle == 3'b001;
  // T65_MCode L279
  assign n2242 = mcycle == 3'b010;
  // T65_MCode L283
  assign n2244 = mcycle == 3'b011;
  // T65_MCode L288
  assign n2246 = mcycle == 3'b100;
  // T65_MCode L290
  assign n2248 = mcycle == 3'b101;
  // T65_MCode L274
  assign n2249 = {n2248, n2246, n2244, n2242, n2240};
  // T65_MCode L274
  always @*
    case (n2249)
      5'b10000: n2254 = 2'b00;
      5'b01000: n2254 = 2'b00;
      5'b00100: n2254 = 2'b01;
      5'b00010: n2254 = 2'b01;
      5'b00001: n2254 = 2'b01;
      default: n2254 = 2'b00;
    endcase
  // T65_MCode L274
  always @*
    case (n2249)
      5'b10000: n2257 = n2165;
      5'b01000: n2257 = n2165;
      5'b00100: n2257 = 4'b0110;
      5'b00010: n2257 = 4'b0111;
      5'b00001: n2257 = n2165;
      default: n2257 = n2165;
    endcase
  // T65_MCode L274
  always @*
    case (n2249)
      5'b10000: n2261 = 2'b10;
      5'b01000: n2261 = 2'b00;
      5'b00100: n2261 = 2'b00;
      5'b00010: n2261 = 2'b00;
      5'b00001: n2261 = 2'b01;
      default: n2261 = 2'b00;
    endcase
  // T65_MCode L274
  always @*
    case (n2249)
      5'b10000: n2265 = 1'b0;
      5'b01000: n2265 = 1'b1;
      5'b00100: n2265 = 1'b1;
      5'b00010: n2265 = 1'b0;
      5'b00001: n2265 = 1'b0;
      default: n2265 = 1'b0;
    endcase
  // T65_MCode L274
  always @*
    case (n2249)
      5'b10000: n2268 = 1'b0;
      5'b01000: n2268 = 1'b0;
      5'b00100: n2268 = 1'b0;
      5'b00010: n2268 = 1'b0;
      5'b00001: n2268 = 1'b1;
      default: n2268 = 1'b0;
    endcase
  // T65_MCode L274
  always @*
    case (n2249)
      5'b10000: n2272 = 1'b0;
      5'b01000: n2272 = 1'b0;
      5'b00100: n2272 = 1'b1;
      5'b00010: n2272 = 1'b1;
      5'b00001: n2272 = 1'b0;
      default: n2272 = 1'b0;
    endcase
  // T65_MCode L272
  assign n2274 = ir == 8'b00100000;
  // T65_MCode L297
  assign n2276 = mcycle == 3'b001;
  // T65_MCode L299
  assign n2278 = mcycle == 3'b010;
  // T65_MCode L302
  assign n2280 = mcycle == 3'b011;
  // T65_MCode L306
  assign n2282 = mcycle == 3'b100;
  // T65_MCode L311
  assign n2284 = mcycle == 3'b101;
  // T65_MCode L296
  assign n2285 = {n2284, n2282, n2280, n2278, n2276};
  // T65_MCode L296
  always @*
    case (n2285)
      5'b10000: n2287 = n2195;
      5'b01000: n2287 = n2195;
      5'b00100: n2287 = 4'b0000;
      5'b00010: n2287 = n2195;
      5'b00001: n2287 = n2195;
      default: n2287 = n2195;
    endcase
  // T65_MCode L296
  always @*
    case (n2285)
      5'b10000: n2293 = 2'b00;
      5'b01000: n2293 = 2'b01;
      5'b00100: n2293 = 2'b01;
      5'b00010: n2293 = 2'b01;
      5'b00001: n2293 = 2'b01;
      default: n2293 = 2'b00;
    endcase
  // T65_MCode L296
  always @*
    case (n2285)
      5'b10000: n2296 = 2'b10;
      5'b01000: n2296 = 2'b00;
      5'b00100: n2296 = 2'b00;
      5'b00010: n2296 = 2'b00;
      5'b00001: n2296 = 2'b00;
      default: n2296 = 2'b00;
    endcase
  // T65_MCode L296
  always @*
    case (n2285)
      5'b10000: n2301 = 1'b0;
      5'b01000: n2301 = 1'b1;
      5'b00100: n2301 = 1'b1;
      5'b00010: n2301 = 1'b1;
      5'b00001: n2301 = 1'b0;
      default: n2301 = 1'b0;
    endcase
  // T65_MCode L296
  always @*
    case (n2285)
      5'b10000: n2304 = 1'b0;
      5'b01000: n2304 = 1'b1;
      5'b00100: n2304 = 1'b0;
      5'b00010: n2304 = 1'b0;
      5'b00001: n2304 = 1'b0;
      default: n2304 = 1'b0;
    endcase
  // T65_MCode L296
  always @*
    case (n2285)
      5'b10000: n2307 = 1'b0;
      5'b01000: n2307 = 1'b1;
      5'b00100: n2307 = 1'b0;
      5'b00010: n2307 = 1'b0;
      5'b00001: n2307 = 1'b0;
      default: n2307 = 1'b0;
    endcase
  // T65_MCode L294
  assign n2309 = ir == 8'b01000000;
  // T65_MCode L318
  assign n2311 = mcycle == 3'b001;
  // T65_MCode L320
  assign n2313 = mcycle == 3'b010;
  // T65_MCode L323
  assign n2315 = mcycle == 3'b011;
  // T65_MCode L327
  assign n2317 = mcycle == 3'b100;
  // T65_MCode L329
  assign n2319 = mcycle == 3'b101;
  // T65_MCode L317
  assign n2320 = {n2319, n2317, n2315, n2313, n2311};
  // T65_MCode L317
  always @*
    case (n2320)
      5'b10000: n2325 = 2'b00;
      5'b01000: n2325 = 2'b00;
      5'b00100: n2325 = 2'b01;
      5'b00010: n2325 = 2'b01;
      5'b00001: n2325 = 2'b01;
      default: n2325 = 2'b00;
    endcase
  // T65_MCode L317
  always @*
    case (n2320)
      5'b10000: n2329 = 2'b01;
      5'b01000: n2329 = 2'b10;
      5'b00100: n2329 = 2'b00;
      5'b00010: n2329 = 2'b00;
      5'b00001: n2329 = 2'b00;
      default: n2329 = 2'b00;
    endcase
  // T65_MCode L317
  always @*
    case (n2320)
      5'b10000: n2333 = 1'b0;
      5'b01000: n2333 = 1'b0;
      5'b00100: n2333 = 1'b1;
      5'b00010: n2333 = 1'b1;
      5'b00001: n2333 = 1'b0;
      default: n2333 = 1'b0;
    endcase
  // T65_MCode L317
  always @*
    case (n2320)
      5'b10000: n2336 = 1'b0;
      5'b01000: n2336 = 1'b0;
      5'b00100: n2336 = 1'b1;
      5'b00010: n2336 = 1'b0;
      5'b00001: n2336 = 1'b0;
      default: n2336 = 1'b0;
    endcase
  // T65_MCode L315
  assign n2338 = ir == 8'b01100000;
  // T65_MCode L335
  assign n2340 = mode == 2'b00;
  assign n2341 = ir[1];
  // T65_MCode L335
  assign n2342 = n2341 & n2340;
  // T65_MCode L335
  assign n2345 = n2342 ? 3'b001 : 3'b010;
  // T65_MCode L340
  assign n2348 = mode != 2'b00;
  assign n2349 = ir[1];
  // T65_MCode L340
  assign n2350 = ~n2349;
  // T65_MCode L340
  assign n2351 = n2348 | n2350;
  assign n2352 = ir[7:4];
  // T65_MCode L343
  assign n2354 = n2352 == 4'b0000;
  // T65_MCode L345
  assign n2356 = n2352 == 4'b0100;
  // T65_MCode L348
  assign n2358 = mode != 2'b00;
  // T65_MCode L348
  assign n2360 = n2358 ? 4'b0011 : n2165;
  // T65_MCode L348
  assign n2363 = n2358 ? 1'b1 : 1'b0;
  // T65_MCode L347
  assign n2365 = n2352 == 4'b0101;
  // T65_MCode L354
  assign n2367 = mode != 2'b00;
  // T65_MCode L354
  assign n2369 = n2367 ? 4'b0010 : n2165;
  // T65_MCode L354
  assign n2372 = n2367 ? 1'b1 : 1'b0;
  // T65_MCode L353
  assign n2374 = n2352 == 4'b1101;
  // T65_MCode L342
  assign n2375 = {n2374, n2365, n2356, n2354};
  // T65_MCode L342
  always @*
    case (n2375)
      4'b1000: n2378 = n2369;
      4'b0100: n2378 = n2360;
      4'b0010: n2378 = 4'b0001;
      4'b0001: n2378 = 4'b0101;
      default: n2378 = n2165;
    endcase
  // T65_MCode L342
  always @*
    case (n2375)
      4'b1000: n2380 = n2372;
      4'b0100: n2380 = n2363;
      4'b0010: n2380 = 1'b1;
      4'b0001: n2380 = 1'b1;
      default: n2380 = 1'b1;
    endcase
  // T65_MCode L340
  assign n2384 = n2351 ? 2'b01 : 2'b00;
  // T65_MCode L340
  assign n2385 = n2351 ? n2378 : n2165;
  // T65_MCode L340
  assign n2387 = n2351 ? n2380 : 1'b0;
  // T65_MCode L339
  assign n2389 = mcycle == 3'b001;
  // T65_MCode L363
  assign n2391 = mcycle == 3'b010;
  // T65_MCode L338
  assign n2392 = {n2391, n2389};
  // T65_MCode L338
  always @*
    case (n2392)
      2'b10: n2394 = 2'b00;
      2'b01: n2394 = n2384;
      default: n2394 = 2'b00;
    endcase
  // T65_MCode L338
  always @*
    case (n2392)
      2'b10: n2395 = n2165;
      2'b01: n2395 = n2385;
      default: n2395 = n2165;
    endcase
  // T65_MCode L338
  always @*
    case (n2392)
      2'b10: n2398 = 1'b1;
      2'b01: n2398 = 1'b0;
      default: n2398 = 1'b0;
    endcase
  // T65_MCode L338
  always @*
    case (n2392)
      2'b10: n2400 = 1'b0;
      2'b01: n2400 = n2387;
      default: n2400 = 1'b0;
    endcase
  // T65_MCode L333
  assign n2402 = ir == 8'b00001000;
  // T65_MCode L333
  assign n2404 = ir == 8'b01001000;
  // T65_MCode L333
  assign n2405 = n2402 | n2404;
  // T65_MCode L333
  assign n2407 = ir == 8'b01011010;
  // T65_MCode L333
  assign n2408 = n2405 | n2407;
  // T65_MCode L333
  assign n2410 = ir == 8'b11011010;
  // T65_MCode L333
  assign n2411 = n2408 | n2410;
  // T65_MCode L369
  assign n2413 = mode == 2'b00;
  assign n2414 = ir[1];
  // T65_MCode L369
  assign n2415 = n2414 & n2413;
  // T65_MCode L369
  assign n2418 = n2415 ? 3'b001 : 3'b011;
  assign n2420 = ir[7:4];
  // T65_MCode L373
  assign n2422 = n2420 == 4'b0010;
  // T65_MCode L375
  assign n2424 = n2420 == 4'b0110;
  // T65_MCode L378
  assign n2426 = mode != 2'b00;
  // T65_MCode L378
  assign n2428 = n2426 ? 1'b1 : n2174;
  // T65_MCode L377
  assign n2430 = n2420 == 4'b0111;
  // T65_MCode L382
  assign n2432 = mode != 2'b00;
  // T65_MCode L382
  assign n2434 = n2432 ? 1'b1 : n2171;
  // T65_MCode L381
  assign n2436 = n2420 == 4'b1111;
  // T65_MCode L372
  assign n2437 = {n2436, n2430, n2424, n2422};
  // T65_MCode L372
  always @*
    case (n2437)
      4'b1000: n2439 = n2168;
      4'b0100: n2439 = n2168;
      4'b0010: n2439 = 1'b1;
      4'b0001: n2439 = n2168;
      default: n2439 = n2168;
    endcase
  // T65_MCode L372
  always @*
    case (n2437)
      4'b1000: n2442 = 1'b0;
      4'b0100: n2442 = 1'b0;
      4'b0010: n2442 = 1'b0;
      4'b0001: n2442 = 1'b1;
      default: n2442 = 1'b0;
    endcase
  // T65_MCode L372
  always @*
    case (n2437)
      4'b1000: n2443 = n2434;
      4'b0100: n2443 = n2171;
      4'b0010: n2443 = n2171;
      4'b0001: n2443 = n2171;
      default: n2443 = n2171;
    endcase
  // T65_MCode L372
  always @*
    case (n2437)
      4'b1000: n2444 = n2174;
      4'b0100: n2444 = n2428;
      4'b0010: n2444 = n2174;
      4'b0001: n2444 = n2174;
      default: n2444 = n2174;
    endcase
  // T65_MCode L389
  assign n2446 = mode != 2'b00;
  assign n2447 = ir[1];
  // T65_MCode L389
  assign n2448 = ~n2447;
  // T65_MCode L389
  assign n2449 = n2446 | n2448;
  // T65_MCode L389
  assign n2452 = n2449 ? 1'b1 : 1'b0;
  // T65_MCode L388
  assign n2454 = mcycle == 3'b000;
  // T65_MCode L393
  assign n2456 = mode != 2'b00;
  assign n2457 = ir[1];
  // T65_MCode L393
  assign n2458 = ~n2457;
  // T65_MCode L393
  assign n2459 = n2456 | n2458;
  // T65_MCode L393
  assign n2462 = n2459 ? 2'b01 : 2'b00;
  // T65_MCode L393
  assign n2464 = n2459 ? 1'b0 : n2442;
  // T65_MCode L392
  assign n2466 = mcycle == 3'b001;
  // T65_MCode L397
  assign n2468 = mcycle == 3'b010;
  // T65_MCode L401
  assign n2470 = mcycle == 3'b011;
  // T65_MCode L387
  assign n2471 = {n2470, n2468, n2466, n2454};
  // T65_MCode L387
  always @*
    case (n2471)
      4'b1000: n2473 = 4'b0000;
      4'b0100: n2473 = n2195;
      4'b0010: n2473 = n2195;
      4'b0001: n2473 = n2195;
      default: n2473 = n2195;
    endcase
  // T65_MCode L387
  always @*
    case (n2471)
      4'b1000: n2476 = 2'b00;
      4'b0100: n2476 = 2'b01;
      4'b0010: n2476 = n2462;
      4'b0001: n2476 = 2'b00;
      default: n2476 = 2'b00;
    endcase
  // T65_MCode L387
  always @*
    case (n2471)
      4'b1000: n2479 = 1'b0;
      4'b0100: n2479 = 1'b1;
      4'b0010: n2479 = 1'b0;
      4'b0001: n2479 = 1'b0;
      default: n2479 = 1'b0;
    endcase
  // T65_MCode L387
  always @*
    case (n2471)
      4'b1000: n2481 = n2442;
      4'b0100: n2481 = 1'b0;
      4'b0010: n2481 = n2464;
      4'b0001: n2481 = n2442;
      default: n2481 = n2442;
    endcase
  // T65_MCode L387
  always @*
    case (n2471)
      4'b1000: n2483 = 1'b0;
      4'b0100: n2483 = 1'b0;
      4'b0010: n2483 = 1'b0;
      4'b0001: n2483 = n2452;
      default: n2483 = 1'b0;
    endcase
  // T65_MCode L367
  assign n2485 = ir == 8'b00101000;
  // T65_MCode L367
  assign n2487 = ir == 8'b01101000;
  // T65_MCode L367
  assign n2488 = n2485 | n2487;
  // T65_MCode L367
  assign n2490 = ir == 8'b01111010;
  // T65_MCode L367
  assign n2491 = n2488 | n2490;
  // T65_MCode L367
  assign n2493 = ir == 8'b11111010;
  // T65_MCode L367
  assign n2494 = n2491 | n2493;
  // T65_MCode L408
  assign n2496 = mcycle == 3'b000;
  // T65_MCode L409
  assign n2498 = mcycle == 3'b001;
  // T65_MCode L407
  assign n2499 = {n2498, n2496};
  // T65_MCode L407
  always @*
    case (n2499)
      2'b10: n2502 = 2'b01;
      2'b01: n2502 = 2'b00;
      default: n2502 = 2'b00;
    endcase
  // T65_MCode L405
  assign n2504 = ir == 8'b10100000;
  // T65_MCode L405
  assign n2506 = ir == 8'b11000000;
  // T65_MCode L405
  assign n2507 = n2504 | n2506;
  // T65_MCode L405
  assign n2509 = ir == 8'b11100000;
  // T65_MCode L405
  assign n2510 = n2507 | n2509;
  // T65_MCode L416
  assign n2512 = mcycle == 3'b000;
  // T65_MCode L417
  assign n2514 = mcycle == 3'b001;
  // T65_MCode L415
  assign n2515 = {n2514, n2512};
  // T65_MCode L415
  always @*
    case (n2515)
      2'b10: n2517 = 4'b0011;
      2'b01: n2517 = n2195;
      default: n2517 = n2195;
    endcase
  // T65_MCode L413
  assign n2519 = ir == 8'b10001000;
  // T65_MCode L424
  assign n2521 = mcycle == 3'b000;
  // T65_MCode L425
  assign n2523 = mcycle == 3'b001;
  // T65_MCode L423
  assign n2524 = {n2523, n2521};
  // T65_MCode L423
  always @*
    case (n2524)
      2'b10: n2526 = 4'b0010;
      2'b01: n2526 = n2195;
      default: n2526 = n2195;
    endcase
  // T65_MCode L421
  assign n2528 = ir == 8'b11001010;
  // T65_MCode L430
  assign n2530 = mode != 2'b00;
  // T65_MCode L430
  assign n2532 = n2530 ? 1'b1 : n2168;
  // T65_MCode L436
  assign n2534 = mcycle == 3'b000;
  // T65_MCode L437
  assign n2536 = mcycle == 3'b001;
  // T65_MCode L435
  assign n2537 = {n2536, n2534};
  // T65_MCode L435
  always @*
    case (n2537)
      2'b10: n2539 = 4'b0100;
      2'b01: n2539 = n2195;
      default: n2539 = n2195;
    endcase
  // T65_MCode L429
  assign n2541 = ir == 8'b00011010;
  // T65_MCode L429
  assign n2543 = ir == 8'b00111010;
  // T65_MCode L429
  assign n2544 = n2541 | n2543;
  // T65_MCode L441
  assign n2551 = ir == 8'b00001010;
  // T65_MCode L441
  assign n2553 = ir == 8'b00101010;
  // T65_MCode L441
  assign n2554 = n2551 | n2553;
  // T65_MCode L441
  assign n2556 = ir == 8'b01001010;
  // T65_MCode L441
  assign n2557 = n2554 | n2556;
  // T65_MCode L441
  assign n2559 = ir == 8'b01101010;
  // T65_MCode L441
  assign n2560 = n2557 | n2559;
  // T65_MCode L449
  assign n2567 = ir == 8'b10001010;
  // T65_MCode L449
  assign n2569 = ir == 8'b10011000;
  // T65_MCode L449
  assign n2570 = n2567 | n2569;
  // T65_MCode L458
  assign n2572 = mcycle == 3'b000;
  // T65_MCode L459
  assign n2574 = mcycle == 3'b001;
  // T65_MCode L457
  assign n2575 = {n2574, n2572};
  // T65_MCode L457
  always @*
    case (n2575)
      2'b10: n2577 = 4'b0001;
      2'b01: n2577 = n2195;
      default: n2577 = n2195;
    endcase
  // T65_MCode L456
  assign n2579 = ir == 8'b10101010;
  // T65_MCode L456
  assign n2581 = ir == 8'b10101000;
  // T65_MCode L456
  assign n2582 = n2579 | n2581;
  // T65_MCode L463
  assign n2584 = ir == 8'b10011010;
  // T65_MCode L468
  assign n2586 = mcycle == 3'b000;
  // T65_MCode L469
  assign n2588 = mcycle == 3'b001;
  // T65_MCode L467
  assign n2589 = {n2588, n2586};
  // T65_MCode L467
  always @*
    case (n2589)
      2'b10: n2591 = 4'b0100;
      2'b01: n2591 = n2195;
      default: n2591 = n2195;
    endcase
  // T65_MCode L465
  assign n2593 = ir == 8'b10111010;
  // T65_MCode L475
  assign n2595 = mcycle == 3'b000;
  // T65_MCode L476
  assign n2597 = mcycle == 3'b001;
  // T65_MCode L474
  assign n2598 = {n2597, n2595};
  // T65_MCode L474
  always @*
    case (n2598)
      2'b10: n2601 = 2'b01;
      2'b01: n2601 = 2'b00;
      default: n2601 = 2'b00;
    endcase
  // T65_MCode L473
  assign n2603 = ir == 8'b10000000;
  // T65_MCode L243
  assign n2606 = {n2603, n2593, n2584, n2582, n2570, n2560, n2544, n2528, n2519, n2510, n2494, n2411, n2338, n2309, n2274, n2238};
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2612 = 3'b001;
      16'b0100000000000000: n2612 = 3'b001;
      16'b0010000000000000: n2612 = 3'b001;
      16'b0001000000000000: n2612 = 3'b001;
      16'b0000100000000000: n2612 = 3'b001;
      16'b0000010000000000: n2612 = 3'b001;
      16'b0000001000000000: n2612 = 3'b001;
      16'b0000000100000000: n2612 = 3'b001;
      16'b0000000010000000: n2612 = 3'b001;
      16'b0000000001000000: n2612 = 3'b001;
      16'b0000000000100000: n2612 = n2418;
      16'b0000000000010000: n2612 = n2345;
      16'b0000000000001000: n2612 = 3'b101;
      16'b0000000000000100: n2612 = 3'b101;
      16'b0000000000000010: n2612 = 3'b101;
      16'b0000000000000001: n2612 = 3'b110;
      default: n2612 = 3'b001;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2614 = n2195;
      16'b0100000000000000: n2614 = n2591;
      16'b0010000000000000: n2614 = n2195;
      16'b0001000000000000: n2614 = n2577;
      16'b0000100000000000: n2614 = n2195;
      16'b0000010000000000: n2614 = 4'b0001;
      16'b0000001000000000: n2614 = n2539;
      16'b0000000100000000: n2614 = n2526;
      16'b0000000010000000: n2614 = n2517;
      16'b0000000001000000: n2614 = n2195;
      16'b0000000000100000: n2614 = n2473;
      16'b0000000000010000: n2614 = n2195;
      16'b0000000000001000: n2614 = n2195;
      16'b0000000000000100: n2614 = n2287;
      16'b0000000000000010: n2614 = n2195;
      16'b0000000000000001: n2614 = n2195;
      default: n2614 = n2195;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2616 = 2'b00;
      16'b0100000000000000: n2616 = 2'b00;
      16'b0010000000000000: n2616 = 2'b00;
      16'b0001000000000000: n2616 = 2'b00;
      16'b0000100000000000: n2616 = 2'b00;
      16'b0000010000000000: n2616 = 2'b00;
      16'b0000001000000000: n2616 = 2'b00;
      16'b0000000100000000: n2616 = 2'b00;
      16'b0000000010000000: n2616 = 2'b00;
      16'b0000000001000000: n2616 = 2'b00;
      16'b0000000000100000: n2616 = n2476;
      16'b0000000000010000: n2616 = n2394;
      16'b0000000000001000: n2616 = n2325;
      16'b0000000000000100: n2616 = n2293;
      16'b0000000000000010: n2616 = n2254;
      16'b0000000000000001: n2616 = n2216;
      default: n2616 = 2'b00;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2617 = n2165;
      16'b0100000000000000: n2617 = n2165;
      16'b0010000000000000: n2617 = n2165;
      16'b0001000000000000: n2617 = n2165;
      16'b0000100000000000: n2617 = n2165;
      16'b0000010000000000: n2617 = n2165;
      16'b0000001000000000: n2617 = n2165;
      16'b0000000100000000: n2617 = n2165;
      16'b0000000010000000: n2617 = n2165;
      16'b0000000001000000: n2617 = n2165;
      16'b0000000000100000: n2617 = n2165;
      16'b0000000000010000: n2617 = n2395;
      16'b0000000000001000: n2617 = n2165;
      16'b0000000000000100: n2617 = n2165;
      16'b0000000000000010: n2617 = n2257;
      16'b0000000000000001: n2617 = n2220;
      default: n2617 = n2165;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2619 = n2601;
      16'b0100000000000000: n2619 = 2'b00;
      16'b0010000000000000: n2619 = 2'b00;
      16'b0001000000000000: n2619 = 2'b00;
      16'b0000100000000000: n2619 = 2'b00;
      16'b0000010000000000: n2619 = 2'b00;
      16'b0000001000000000: n2619 = 2'b00;
      16'b0000000100000000: n2619 = 2'b00;
      16'b0000000010000000: n2619 = 2'b00;
      16'b0000000001000000: n2619 = n2502;
      16'b0000000000100000: n2619 = 2'b00;
      16'b0000000000010000: n2619 = 2'b00;
      16'b0000000000001000: n2619 = n2329;
      16'b0000000000000100: n2619 = n2296;
      16'b0000000000000010: n2619 = n2261;
      16'b0000000000000001: n2619 = n2223;
      default: n2619 = 2'b00;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2621 = 1'b0;
      16'b0100000000000000: n2621 = 1'b0;
      16'b0010000000000000: n2621 = 1'b0;
      16'b0001000000000000: n2621 = 1'b0;
      16'b0000100000000000: n2621 = 1'b0;
      16'b0000010000000000: n2621 = 1'b0;
      16'b0000001000000000: n2621 = 1'b0;
      16'b0000000100000000: n2621 = 1'b0;
      16'b0000000010000000: n2621 = 1'b0;
      16'b0000000001000000: n2621 = 1'b0;
      16'b0000000000100000: n2621 = n2479;
      16'b0000000000010000: n2621 = 1'b0;
      16'b0000000000001000: n2621 = n2333;
      16'b0000000000000100: n2621 = n2301;
      16'b0000000000000010: n2621 = 1'b0;
      16'b0000000000000001: n2621 = 1'b0;
      default: n2621 = 1'b0;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2623 = 1'b0;
      16'b0100000000000000: n2623 = 1'b0;
      16'b0010000000000000: n2623 = 1'b0;
      16'b0001000000000000: n2623 = 1'b0;
      16'b0000100000000000: n2623 = 1'b0;
      16'b0000010000000000: n2623 = 1'b0;
      16'b0000001000000000: n2623 = 1'b0;
      16'b0000000100000000: n2623 = 1'b0;
      16'b0000000010000000: n2623 = 1'b0;
      16'b0000000001000000: n2623 = 1'b0;
      16'b0000000000100000: n2623 = 1'b0;
      16'b0000000000010000: n2623 = n2398;
      16'b0000000000001000: n2623 = 1'b0;
      16'b0000000000000100: n2623 = 1'b0;
      16'b0000000000000010: n2623 = n2265;
      16'b0000000000000001: n2623 = n2228;
      default: n2623 = 1'b0;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2626 = n2168;
      16'b0100000000000000: n2626 = n2168;
      16'b0010000000000000: n2626 = n2168;
      16'b0001000000000000: n2626 = n2168;
      16'b0000100000000000: n2626 = 1'b1;
      16'b0000010000000000: n2626 = 1'b1;
      16'b0000001000000000: n2626 = n2532;
      16'b0000000100000000: n2626 = n2168;
      16'b0000000010000000: n2626 = n2168;
      16'b0000000001000000: n2626 = n2168;
      16'b0000000000100000: n2626 = n2439;
      16'b0000000000010000: n2626 = n2168;
      16'b0000000000001000: n2626 = n2168;
      16'b0000000000000100: n2626 = n2168;
      16'b0000000000000010: n2626 = n2168;
      16'b0000000000000001: n2626 = n2168;
      default: n2626 = n2168;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2628 = 1'b0;
      16'b0100000000000000: n2628 = 1'b0;
      16'b0010000000000000: n2628 = 1'b0;
      16'b0001000000000000: n2628 = 1'b0;
      16'b0000100000000000: n2628 = 1'b0;
      16'b0000010000000000: n2628 = 1'b0;
      16'b0000001000000000: n2628 = 1'b0;
      16'b0000000100000000: n2628 = 1'b0;
      16'b0000000010000000: n2628 = 1'b0;
      16'b0000000001000000: n2628 = 1'b0;
      16'b0000000000100000: n2628 = n2481;
      16'b0000000000010000: n2628 = 1'b0;
      16'b0000000000001000: n2628 = 1'b0;
      16'b0000000000000100: n2628 = n2304;
      16'b0000000000000010: n2628 = 1'b0;
      16'b0000000000000001: n2628 = 1'b0;
      default: n2628 = 1'b0;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2631 = n2171;
      16'b0100000000000000: n2631 = 1'b1;
      16'b0010000000000000: n2631 = n2171;
      16'b0001000000000000: n2631 = n2171;
      16'b0000100000000000: n2631 = n2171;
      16'b0000010000000000: n2631 = n2171;
      16'b0000001000000000: n2631 = n2171;
      16'b0000000100000000: n2631 = 1'b1;
      16'b0000000010000000: n2631 = n2171;
      16'b0000000001000000: n2631 = n2171;
      16'b0000000000100000: n2631 = n2443;
      16'b0000000000010000: n2631 = n2171;
      16'b0000000000001000: n2631 = n2171;
      16'b0000000000000100: n2631 = n2171;
      16'b0000000000000010: n2631 = n2171;
      16'b0000000000000001: n2631 = n2171;
      default: n2631 = n2171;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2633 = n2174;
      16'b0100000000000000: n2633 = n2174;
      16'b0010000000000000: n2633 = n2174;
      16'b0001000000000000: n2633 = n2174;
      16'b0000100000000000: n2633 = n2174;
      16'b0000010000000000: n2633 = n2174;
      16'b0000001000000000: n2633 = n2174;
      16'b0000000100000000: n2633 = n2174;
      16'b0000000010000000: n2633 = 1'b1;
      16'b0000000001000000: n2633 = n2174;
      16'b0000000000100000: n2633 = n2444;
      16'b0000000000010000: n2633 = n2174;
      16'b0000000000001000: n2633 = n2174;
      16'b0000000000000100: n2633 = n2174;
      16'b0000000000000010: n2633 = n2174;
      16'b0000000000000001: n2633 = n2174;
      default: n2633 = n2174;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2635 = n2177;
      16'b0100000000000000: n2635 = n2177;
      16'b0010000000000000: n2635 = 1'b1;
      16'b0001000000000000: n2635 = n2177;
      16'b0000100000000000: n2635 = n2177;
      16'b0000010000000000: n2635 = n2177;
      16'b0000001000000000: n2635 = n2177;
      16'b0000000100000000: n2635 = n2177;
      16'b0000000010000000: n2635 = n2177;
      16'b0000000001000000: n2635 = n2177;
      16'b0000000000100000: n2635 = n2177;
      16'b0000000000010000: n2635 = n2177;
      16'b0000000000001000: n2635 = n2177;
      16'b0000000000000100: n2635 = n2177;
      16'b0000000000000010: n2635 = n2177;
      16'b0000000000000001: n2635 = n2177;
      default: n2635 = n2177;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2637 = 1'b0;
      16'b0100000000000000: n2637 = 1'b0;
      16'b0010000000000000: n2637 = 1'b0;
      16'b0001000000000000: n2637 = 1'b0;
      16'b0000100000000000: n2637 = 1'b0;
      16'b0000010000000000: n2637 = 1'b0;
      16'b0000001000000000: n2637 = 1'b0;
      16'b0000000100000000: n2637 = 1'b0;
      16'b0000000010000000: n2637 = 1'b0;
      16'b0000000001000000: n2637 = 1'b0;
      16'b0000000000100000: n2637 = 1'b0;
      16'b0000000000010000: n2637 = 1'b0;
      16'b0000000000001000: n2637 = n2336;
      16'b0000000000000100: n2637 = n2307;
      16'b0000000000000010: n2637 = n2268;
      16'b0000000000000001: n2637 = n2231;
      default: n2637 = 1'b0;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2639 = 1'b0;
      16'b0100000000000000: n2639 = 1'b0;
      16'b0010000000000000: n2639 = 1'b0;
      16'b0001000000000000: n2639 = 1'b0;
      16'b0000100000000000: n2639 = 1'b0;
      16'b0000010000000000: n2639 = 1'b0;
      16'b0000001000000000: n2639 = 1'b0;
      16'b0000000100000000: n2639 = 1'b0;
      16'b0000000010000000: n2639 = 1'b0;
      16'b0000000001000000: n2639 = 1'b0;
      16'b0000000000100000: n2639 = n2483;
      16'b0000000000010000: n2639 = 1'b0;
      16'b0000000000001000: n2639 = 1'b0;
      16'b0000000000000100: n2639 = 1'b0;
      16'b0000000000000010: n2639 = 1'b0;
      16'b0000000000000001: n2639 = 1'b0;
      default: n2639 = 1'b0;
    endcase
  // T65_MCode L243
  always @*
    case (n2606)
      16'b1000000000000000: n2641 = 1'b0;
      16'b0100000000000000: n2641 = 1'b0;
      16'b0010000000000000: n2641 = 1'b0;
      16'b0001000000000000: n2641 = 1'b0;
      16'b0000100000000000: n2641 = 1'b0;
      16'b0000010000000000: n2641 = 1'b0;
      16'b0000001000000000: n2641 = 1'b0;
      16'b0000000100000000: n2641 = 1'b0;
      16'b0000000010000000: n2641 = 1'b0;
      16'b0000000001000000: n2641 = 1'b0;
      16'b0000000000100000: n2641 = 1'b0;
      16'b0000000000010000: n2641 = n2400;
      16'b0000000000001000: n2641 = 1'b0;
      16'b0000000000000100: n2641 = 1'b0;
      16'b0000000000000010: n2641 = n2272;
      16'b0000000000000001: n2641 = n2236;
      default: n2641 = 1'b0;
    endcase
  // T65_MCode L241
  assign n2643 = n2196 == 5'b00000;
  // T65_MCode L241
  assign n2645 = n2196 == 5'b01000;
  // T65_MCode L241
  assign n2646 = n2643 | n2645;
  // T65_MCode L241
  assign n2648 = n2196 == 5'b01010;
  // T65_MCode L241
  assign n2649 = n2646 | n2648;
  // T65_MCode L241
  assign n2651 = n2196 == 5'b11000;
  // T65_MCode L241
  assign n2652 = n2649 | n2651;
  // T65_MCode L241
  assign n2654 = n2196 == 5'b11010;
  // T65_MCode L241
  assign n2655 = n2652 | n2654;
  assign n2656 = ir[7:6];
  // T65_MCode L492
  assign n2658 = n2656 != 2'b10;
  // T65_MCode L494
  assign n2660 = mode == 2'b00;
  assign n2661 = ir[1];
  // T65_MCode L494
  assign n2662 = n2661 & n2660;
  // T65_MCode L494
  assign n2665 = n2662 ? 3'b111 : 3'b101;
  // T65_MCode L492
  assign n2667 = n2658 ? n2665 : 3'b101;
  // T65_MCode L492
  assign n2670 = n2658 ? 1'b1 : n2168;
  // T65_MCode L499
  assign n2672 = mcycle == 3'b001;
  // T65_MCode L503
  assign n2674 = mcycle == 3'b010;
  // T65_MCode L506
  assign n2676 = mcycle == 3'b011;
  assign n2677 = ir[7:5];
  // T65_MCode L512
  assign n2679 = n2677 == 3'b100;
  // T65_MCode L512
  assign n2682 = n2679 ? 1'b1 : 1'b0;
  // T65_MCode L510
  assign n2684 = mcycle == 3'b100;
  // T65_MCode L517
  assign n2686 = mode == 2'b00;
  assign n2687 = ir[1];
  // T65_MCode L517
  assign n2688 = n2687 & n2686;
  assign n2689 = ir[7:6];
  // T65_MCode L517
  assign n2691 = n2689 != 2'b10;
  // T65_MCode L517
  assign n2692 = n2691 & n2688;
  // T65_MCode L517
  assign n2695 = n2692 ? 2'b11 : 2'b00;
  // T65_MCode L517
  assign n2698 = n2692 ? 1'b1 : 1'b0;
  // T65_MCode L517
  assign n2701 = n2692 ? 1'b1 : 1'b0;
  // T65_MCode L516
  assign n2703 = mcycle == 3'b101;
  // T65_MCode L522
  assign n2705 = mcycle == 3'b110;
  // T65_MCode L527
  assign n2707 = mcycle == 3'b111;
  // T65_MCode L498
  assign n2708 = {n2707, n2705, n2703, n2684, n2676, n2674, n2672};
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2710 = 4'b0001;
      7'b0100000: n2710 = n2195;
      7'b0010000: n2710 = n2195;
      7'b0001000: n2710 = n2195;
      7'b0000100: n2710 = n2195;
      7'b0000010: n2710 = n2195;
      7'b0000001: n2710 = n2195;
      default: n2710 = n2195;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2717 = 2'b00;
      7'b0100000: n2717 = 2'b11;
      7'b0010000: n2717 = n2695;
      7'b0001000: n2717 = 2'b11;
      7'b0000100: n2717 = 2'b10;
      7'b0000010: n2717 = 2'b10;
      7'b0000001: n2717 = 2'b10;
      default: n2717 = 2'b00;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2720 = 2'b00;
      7'b0100000: n2720 = 2'b00;
      7'b0010000: n2720 = 2'b00;
      7'b0001000: n2720 = 2'b00;
      7'b0000100: n2720 = 2'b00;
      7'b0000010: n2720 = 2'b00;
      7'b0000001: n2720 = 2'b01;
      default: n2720 = 2'b00;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2723 = 2'b00;
      7'b0100000: n2723 = 2'b00;
      7'b0010000: n2723 = 2'b00;
      7'b0001000: n2723 = 2'b00;
      7'b0000100: n2723 = 2'b01;
      7'b0000010: n2723 = 2'b00;
      7'b0000001: n2723 = 2'b00;
      default: n2723 = 2'b00;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2726 = 1'b0;
      7'b0100000: n2726 = 1'b0;
      7'b0010000: n2726 = 1'b0;
      7'b0001000: n2726 = 1'b0;
      7'b0000100: n2726 = 1'b0;
      7'b0000010: n2726 = 1'b1;
      7'b0000001: n2726 = 1'b0;
      default: n2726 = 1'b0;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2728 = 1'b0;
      7'b0100000: n2728 = 1'b0;
      7'b0010000: n2728 = n2698;
      7'b0001000: n2728 = 1'b0;
      7'b0000100: n2728 = 1'b0;
      7'b0000010: n2728 = 1'b0;
      7'b0000001: n2728 = 1'b0;
      default: n2728 = 1'b0;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2731 = 1'b0;
      7'b0100000: n2731 = 1'b1;
      7'b0010000: n2731 = 1'b0;
      7'b0001000: n2731 = 1'b0;
      7'b0000100: n2731 = 1'b0;
      7'b0000010: n2731 = 1'b0;
      7'b0000001: n2731 = 1'b0;
      default: n2731 = 1'b0;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2734 = 1'b0;
      7'b0100000: n2734 = 1'b0;
      7'b0010000: n2734 = 1'b0;
      7'b0001000: n2734 = 1'b0;
      7'b0000100: n2734 = 1'b0;
      7'b0000010: n2734 = 1'b0;
      7'b0000001: n2734 = 1'b1;
      default: n2734 = 1'b0;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2737 = 1'b0;
      7'b0100000: n2737 = 1'b0;
      7'b0010000: n2737 = 1'b0;
      7'b0001000: n2737 = 1'b0;
      7'b0000100: n2737 = 1'b1;
      7'b0000010: n2737 = 1'b0;
      7'b0000001: n2737 = 1'b0;
      default: n2737 = 1'b0;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2740 = 1'b0;
      7'b0100000: n2740 = 1'b0;
      7'b0010000: n2740 = 1'b0;
      7'b0001000: n2740 = 1'b1;
      7'b0000100: n2740 = 1'b0;
      7'b0000010: n2740 = 1'b0;
      7'b0000001: n2740 = 1'b0;
      default: n2740 = 1'b0;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2743 = 1'b0;
      7'b0100000: n2743 = 1'b1;
      7'b0010000: n2743 = 1'b0;
      7'b0001000: n2743 = 1'b0;
      7'b0000100: n2743 = 1'b0;
      7'b0000010: n2743 = 1'b0;
      7'b0000001: n2743 = 1'b0;
      default: n2743 = 1'b0;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2746 = 1'b0;
      7'b0100000: n2746 = 1'b1;
      7'b0010000: n2746 = n2701;
      7'b0001000: n2746 = n2682;
      7'b0000100: n2746 = 1'b0;
      7'b0000010: n2746 = 1'b0;
      7'b0000001: n2746 = 1'b0;
      default: n2746 = 1'b0;
    endcase
  // T65_MCode L498
  always @*
    case (n2708)
      7'b1000000: n2749 = 1'b1;
      7'b0100000: n2749 = 1'b0;
      7'b0010000: n2749 = 1'b0;
      7'b0001000: n2749 = 1'b0;
      7'b0000100: n2749 = 1'b0;
      7'b0000010: n2749 = 1'b0;
      7'b0000001: n2749 = 1'b0;
      default: n2749 = 1'b0;
    endcase
  // T65_MCode L489
  assign n2751 = n2196 == 5'b00001;
  // T65_MCode L489
  assign n2753 = n2196 == 5'b00011;
  // T65_MCode L489
  assign n2754 = n2751 | n2753;
  assign n2755 = ir[7:5];
  // T65_MCode L536
  assign n2757 = n2755 != 3'b100;
  // T65_MCode L536
  assign n2759 = n2757 ? 1'b1 : n2168;
  // T65_MCode L540
  assign n2761 = mcycle == 3'b001;
  // T65_MCode L539
  always @*
    case (n2761)
      1'b1: n2764 = 2'b01;
      default: n2764 = 2'b00;
    endcase
  // T65_MCode L534
  assign n2766 = n2196 == 5'b01001;
  // T65_MCode L547
  assign n2768 = mode == 2'b00;
  assign n2769 = ir[7:5];
  // T65_MCode L550
  assign n2771 = n2769 == 3'b010;
  // T65_MCode L550
  assign n2773 = n2769 == 3'b011;
  // T65_MCode L550
  assign n2774 = n2771 | n2773;
  // T65_MCode L550
  assign n2776 = n2769 == 3'b000;
  // T65_MCode L550
  assign n2777 = n2774 | n2776;
  // T65_MCode L550
  assign n2779 = n2769 == 3'b001;
  // T65_MCode L550
  assign n2780 = n2777 | n2779;
  // T65_MCode L553
  assign n2782 = n2769 == 3'b100;
  // T65_MCode L556
  assign n2784 = n2769 == 3'b110;
  // T65_MCode L560
  assign n2787 = bcd_en ? 4'b0111 : 4'b0000;
  // T65_MCode L559
  assign n2789 = n2769 == 3'b101;
  // T65_MCode L549
  assign n2790 = {n2789, n2784, n2782, n2780};
  // T65_MCode L549
  always @*
    case (n2790)
      4'b1000: n2794 = n2787;
      4'b0100: n2794 = 4'b1001;
      4'b0010: n2794 = 4'b1000;
      4'b0001: n2794 = 4'b0110;
      default: n2794 = n2195;
    endcase
  // T65_MCode L549
  always @*
    case (n2790)
      4'b1000: n2799 = 1'b1;
      4'b0100: n2799 = n2168;
      4'b0010: n2799 = 1'b1;
      4'b0001: n2799 = 1'b1;
      default: n2799 = 1'b1;
    endcase
  // T65_MCode L549
  always @*
    case (n2790)
      4'b1000: n2801 = n2171;
      4'b0100: n2801 = 1'b1;
      4'b0010: n2801 = n2171;
      4'b0001: n2801 = n2171;
      default: n2801 = n2171;
    endcase
  // T65_MCode L570
  assign n2803 = mcycle == 3'b001;
  // T65_MCode L569
  always @*
    case (n2803)
      1'b1: n2806 = 2'b01;
      default: n2806 = 2'b00;
    endcase
  // T65_MCode L547
  assign n2807 = n2768 ? n2794 : n2195;
  // T65_MCode L547
  assign n2809 = n2768 ? n2806 : 2'b00;
  // T65_MCode L547
  assign n2810 = n2768 ? n2799 : n2168;
  // T65_MCode L547
  assign n2811 = n2768 ? n2801 : n2171;
  // T65_MCode L546
  assign n2813 = n2196 == 5'b01011;
  // T65_MCode L581
  assign n2815 = mcycle == 3'b000;
  // T65_MCode L583
  assign n2817 = ir == 8'b10100010;
  assign n2818 = ir[7:4];
  // T65_MCode L587
  assign n2820 = n2818 == 4'b1000;
  assign n2821 = ir[7:4];
  // T65_MCode L587
  assign n2823 = n2821 == 4'b1100;
  // T65_MCode L587
  assign n2824 = n2820 | n2823;
  assign n2825 = ir[7:4];
  // T65_MCode L587
  assign n2827 = n2825 == 4'b1110;
  // T65_MCode L587
  assign n2828 = n2824 | n2827;
  // T65_MCode L587
  assign n2831 = n2828 ? 3'b001 : 3'b000;
  // T65_MCode L587
  assign n2834 = n2828 ? 2'b01 : 2'b00;
  // T65_MCode L583
  assign n2836 = n2817 ? 3'b001 : n2831;
  // T65_MCode L583
  assign n2838 = n2817 ? 2'b01 : n2834;
  // T65_MCode L583
  assign n2840 = n2817 ? 1'b1 : n2171;
  // T65_MCode L582
  assign n2842 = mcycle == 3'b001;
  // T65_MCode L580
  assign n2843 = {n2842, n2815};
  // T65_MCode L580
  always @*
    case (n2843)
      2'b10: n2845 = n2836;
      2'b01: n2845 = 3'b001;
      default: n2845 = 3'b001;
    endcase
  // T65_MCode L580
  always @*
    case (n2843)
      2'b10: n2847 = n2838;
      2'b01: n2847 = 2'b00;
      default: n2847 = 2'b00;
    endcase
  // T65_MCode L580
  always @*
    case (n2843)
      2'b10: n2848 = n2840;
      2'b01: n2848 = n2171;
      default: n2848 = n2171;
    endcase
  // T65_MCode L578
  assign n2850 = n2196 == 5'b00010;
  // T65_MCode L578
  assign n2852 = n2196 == 5'b10010;
  // T65_MCode L578
  assign n2853 = n2850 | n2852;
  assign n2854 = ir[7:5];
  // T65_MCode L603
  assign n2856 = n2854 == 3'b001;
  // T65_MCode L603
  assign n2859 = n2856 ? 1'b1 : 1'b0;
  // T65_MCode L602
  assign n2861 = mcycle == 3'b000;
  assign n2862 = ir[7:5];
  // T65_MCode L609
  assign n2864 = n2862 == 3'b100;
  // T65_MCode L609
  assign n2867 = n2864 ? 1'b1 : 1'b0;
  // T65_MCode L606
  assign n2869 = mcycle == 3'b001;
  // T65_MCode L613
  assign n2871 = mcycle == 3'b010;
  // T65_MCode L601
  assign n2872 = {n2871, n2869, n2861};
  // T65_MCode L601
  always @*
    case (n2872)
      3'b100: n2875 = 2'b00;
      3'b010: n2875 = 2'b10;
      3'b001: n2875 = 2'b00;
      default: n2875 = 2'b00;
    endcase
  // T65_MCode L601
  always @*
    case (n2872)
      3'b100: n2878 = 2'b00;
      3'b010: n2878 = 2'b01;
      3'b001: n2878 = 2'b00;
      default: n2878 = 2'b00;
    endcase
  // T65_MCode L601
  always @*
    case (n2872)
      3'b100: n2881 = 1'b0;
      3'b010: n2881 = 1'b1;
      3'b001: n2881 = 1'b0;
      default: n2881 = 1'b0;
    endcase
  // T65_MCode L601
  always @*
    case (n2872)
      3'b100: n2883 = 1'b0;
      3'b010: n2883 = 1'b0;
      3'b001: n2883 = n2859;
      default: n2883 = 1'b0;
    endcase
  // T65_MCode L601
  always @*
    case (n2872)
      3'b100: n2885 = 1'b0;
      3'b010: n2885 = n2867;
      3'b001: n2885 = 1'b0;
      default: n2885 = 1'b0;
    endcase
  // T65_MCode L598
  assign n2887 = n2196 == 5'b00100;
  assign n2888 = ir[7:6];
  // T65_MCode L622
  assign n2890 = n2888 != 2'b10;
  assign n2891 = ir[1];
  // T65_MCode L622
  assign n2892 = n2891 & n2890;
  // T65_MCode L622
  assign n2894 = mode == 2'b00;
  assign n2895 = ir[0];
  // T65_MCode L622
  assign n2896 = ~n2895;
  // T65_MCode L622
  assign n2897 = n2894 | n2896;
  // T65_MCode L622
  assign n2898 = n2897 & n2892;
  // T65_MCode L625
  assign n2900 = mode == 2'b00;
  assign n2901 = ir[0];
  // T65_MCode L625
  assign n2902 = n2901 & n2900;
  // T65_MCode L625
  assign n2904 = n2902 ? 1'b1 : n2168;
  // T65_MCode L629
  assign n2906 = mcycle == 3'b001;
  // T65_MCode L635
  assign n2908 = mode == 2'b00;
  // T65_MCode L635
  assign n2911 = n2908 ? 1'b1 : 1'b0;
  // T65_MCode L633
  assign n2913 = mcycle == 3'b010;
  // T65_MCode L639
  assign n2915 = mcycle == 3'b011;
  // T65_MCode L645
  assign n2917 = mode == 2'b00;
  assign n2918 = ir[0];
  // T65_MCode L645
  assign n2919 = n2918 & n2917;
  // T65_MCode L645
  assign n2921 = n2919 ? 4'b0001 : n2195;
  // T65_MCode L645
  assign n2924 = n2919 ? 1'b1 : 1'b0;
  // T65_MCode L645
  assign n2927 = n2919 ? 1'b1 : 1'b0;
  // T65_MCode L644
  assign n2929 = mcycle == 3'b100;
  // T65_MCode L628
  assign n2930 = {n2929, n2915, n2913, n2906};
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2931 = n2921;
      4'b0100: n2931 = n2195;
      4'b0010: n2931 = n2195;
      4'b0001: n2931 = n2195;
      default: n2931 = n2195;
    endcase
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2936 = 2'b00;
      4'b0100: n2936 = 2'b10;
      4'b0010: n2936 = 2'b10;
      4'b0001: n2936 = 2'b10;
      default: n2936 = 2'b00;
    endcase
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2939 = 2'b00;
      4'b0100: n2939 = 2'b00;
      4'b0010: n2939 = 2'b00;
      4'b0001: n2939 = 2'b01;
      default: n2939 = 2'b00;
    endcase
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2942 = n2924;
      4'b0100: n2942 = 1'b0;
      4'b0010: n2942 = 1'b1;
      4'b0001: n2942 = 1'b0;
      default: n2942 = 1'b0;
    endcase
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2945 = 1'b0;
      4'b0100: n2945 = 1'b1;
      4'b0010: n2945 = 1'b0;
      4'b0001: n2945 = 1'b0;
      default: n2945 = 1'b0;
    endcase
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2948 = 1'b0;
      4'b0100: n2948 = 1'b0;
      4'b0010: n2948 = 1'b0;
      4'b0001: n2948 = 1'b1;
      default: n2948 = 1'b0;
    endcase
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2951 = 1'b0;
      4'b0100: n2951 = 1'b1;
      4'b0010: n2951 = 1'b0;
      4'b0001: n2951 = 1'b0;
      default: n2951 = 1'b0;
    endcase
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2954 = 1'b0;
      4'b0100: n2954 = 1'b1;
      4'b0010: n2954 = n2911;
      4'b0001: n2954 = 1'b0;
      default: n2954 = 1'b0;
    endcase
  // T65_MCode L628
  always @*
    case (n2930)
      4'b1000: n2956 = n2927;
      4'b0100: n2956 = 1'b0;
      4'b0010: n2956 = 1'b0;
      4'b0001: n2956 = 1'b0;
      default: n2956 = 1'b0;
    endcase
  assign n2957 = ir[7:6];
  // T65_MCode L654
  assign n2959 = n2957 != 2'b10;
  // T65_MCode L654
  assign n2961 = n2959 ? 1'b1 : n2168;
  // T65_MCode L658
  assign n2963 = mcycle == 3'b000;
  assign n2964 = ir[7:5];
  // T65_MCode L662
  assign n2966 = n2964 == 3'b100;
  // T65_MCode L662
  assign n2969 = n2966 ? 1'b1 : 1'b0;
  // T65_MCode L659
  assign n2971 = mcycle == 3'b001;
  // T65_MCode L666
  assign n2973 = mcycle == 3'b010;
  // T65_MCode L657
  assign n2974 = {n2973, n2971, n2963};
  // T65_MCode L657
  always @*
    case (n2974)
      3'b100: n2977 = 2'b00;
      3'b010: n2977 = 2'b10;
      3'b001: n2977 = 2'b00;
      default: n2977 = 2'b00;
    endcase
  // T65_MCode L657
  always @*
    case (n2974)
      3'b100: n2980 = 2'b00;
      3'b010: n2980 = 2'b01;
      3'b001: n2980 = 2'b00;
      default: n2980 = 2'b00;
    endcase
  // T65_MCode L657
  always @*
    case (n2974)
      3'b100: n2983 = 1'b0;
      3'b010: n2983 = 1'b1;
      3'b001: n2983 = 1'b0;
      default: n2983 = 1'b0;
    endcase
  // T65_MCode L657
  always @*
    case (n2974)
      3'b100: n2985 = 1'b0;
      3'b010: n2985 = n2969;
      3'b001: n2985 = 1'b0;
      default: n2985 = 1'b0;
    endcase
  // T65_MCode L622
  assign n2988 = n2898 ? 3'b100 : 3'b010;
  // T65_MCode L622
  assign n2989 = n2898 ? n2931 : n2195;
  // T65_MCode L622
  assign n2990 = n2898 ? n2936 : n2977;
  // T65_MCode L622
  assign n2991 = n2898 ? n2939 : n2980;
  // T65_MCode L622
  assign n2992 = n2898 ? n2904 : n2961;
  // T65_MCode L622
  assign n2994 = n2898 ? n2942 : 1'b0;
  // T65_MCode L622
  assign n2996 = n2898 ? n2945 : 1'b0;
  // T65_MCode L622
  assign n2997 = n2898 ? n2948 : n2983;
  // T65_MCode L622
  assign n2999 = n2898 ? n2951 : 1'b0;
  // T65_MCode L622
  assign n3000 = n2898 ? n2954 : n2985;
  // T65_MCode L622
  assign n3002 = n2898 ? n2956 : 1'b0;
  // T65_MCode L620
  assign n3004 = n2196 == 5'b00101;
  // T65_MCode L620
  assign n3006 = n2196 == 5'b00110;
  // T65_MCode L620
  assign n3007 = n3004 | n3006;
  // T65_MCode L620
  assign n3009 = n2196 == 5'b00111;
  // T65_MCode L620
  assign n3010 = n3007 | n3009;
  assign n3011 = ir[7:6];
  // T65_MCode L674
  assign n3013 = n3011 == 2'b01;
  assign n3014 = ir[4:0];
  // T65_MCode L674
  assign n3016 = n3014 == 5'b01100;
  // T65_MCode L674
  assign n3017 = n3016 & n3013;
  assign n3018 = ir[5];
  // T65_MCode L675
  assign n3019 = ~n3018;
  // T65_MCode L678
  assign n3021 = mcycle == 3'b001;
  // T65_MCode L681
  assign n3023 = mcycle == 3'b010;
  // T65_MCode L677
  assign n3024 = {n3023, n3021};
  // T65_MCode L677
  always @*
    case (n3024)
      2'b10: n3028 = 2'b10;
      2'b01: n3028 = 2'b01;
      default: n3028 = 2'b00;
    endcase
  // T65_MCode L677
  always @*
    case (n3024)
      2'b10: n3031 = 1'b0;
      2'b01: n3031 = 1'b1;
      default: n3031 = 1'b0;
    endcase
  // T65_MCode L688
  assign n3033 = mcycle == 3'b001;
  // T65_MCode L694
  assign n3035 = mode != 2'b00;
  // T65_MCode L694
  assign n3038 = n3035 ? 2'b10 : 2'b00;
  // T65_MCode L697
  assign n3040 = mode == 2'b00;
  // T65_MCode L697
  assign n3043 = n3040 ? 2'b11 : 2'b00;
  // T65_MCode L692
  assign n3045 = mcycle == 3'b010;
  // T65_MCode L702
  assign n3047 = mode == 2'b00;
  // T65_MCode L702
  assign n3050 = n3047 ? 2'b11 : 2'b00;
  // T65_MCode L702
  assign n3053 = n3047 ? 2'b00 : 2'b01;
  // T65_MCode L702
  assign n3056 = n3047 ? 2'b01 : 2'b00;
  // T65_MCode L700
  assign n3058 = mcycle == 3'b011;
  // T65_MCode L708
  assign n3060 = mcycle == 3'b100;
  // T65_MCode L687
  assign n3061 = {n3060, n3058, n3045, n3033};
  // T65_MCode L687
  always @*
    case (n3061)
      4'b1000: n3063 = 2'b00;
      4'b0100: n3063 = n3050;
      4'b0010: n3063 = n3043;
      4'b0001: n3063 = 2'b00;
      default: n3063 = 2'b00;
    endcase
  // T65_MCode L687
  always @*
    case (n3061)
      4'b1000: n3067 = 2'b10;
      4'b0100: n3067 = n3053;
      4'b0010: n3067 = n3038;
      4'b0001: n3067 = 2'b01;
      default: n3067 = 2'b00;
    endcase
  // T65_MCode L687
  always @*
    case (n3061)
      4'b1000: n3069 = 2'b00;
      4'b0100: n3069 = n3056;
      4'b0010: n3069 = 2'b00;
      4'b0001: n3069 = 2'b00;
      default: n3069 = 2'b00;
    endcase
  // T65_MCode L687
  always @*
    case (n3061)
      4'b1000: n3073 = 1'b0;
      4'b0100: n3073 = 1'b1;
      4'b0010: n3073 = 1'b0;
      4'b0001: n3073 = 1'b1;
      default: n3073 = 1'b0;
    endcase
  // T65_MCode L687
  always @*
    case (n3061)
      4'b1000: n3076 = 1'b0;
      4'b0100: n3076 = 1'b0;
      4'b0010: n3076 = 1'b0;
      4'b0001: n3076 = 1'b1;
      default: n3076 = 1'b0;
    endcase
  // T65_MCode L687
  always @*
    case (n3061)
      4'b1000: n3079 = 1'b0;
      4'b0100: n3079 = 1'b0;
      4'b0010: n3079 = 1'b1;
      4'b0001: n3079 = 1'b0;
      default: n3079 = 1'b0;
    endcase
  // T65_MCode L675
  assign n3082 = n3019 ? 3'b010 : 3'b100;
  // T65_MCode L675
  assign n3084 = n3019 ? 2'b00 : n3063;
  // T65_MCode L675
  assign n3085 = n3019 ? n3028 : n3067;
  // T65_MCode L675
  assign n3087 = n3019 ? 2'b00 : n3069;
  // T65_MCode L675
  assign n3088 = n3019 ? n3031 : n3073;
  // T65_MCode L675
  assign n3090 = n3019 ? 1'b0 : n3076;
  // T65_MCode L675
  assign n3092 = n3019 ? 1'b0 : n3079;
  assign n3093 = ir[7:5];
  // T65_MCode L717
  assign n3095 = n3093 == 3'b001;
  // T65_MCode L717
  assign n3098 = n3095 ? 1'b1 : 1'b0;
  // T65_MCode L716
  assign n3100 = mcycle == 3'b000;
  // T65_MCode L720
  assign n3102 = mcycle == 3'b001;
  assign n3103 = ir[7:5];
  // T65_MCode L726
  assign n3105 = n3103 == 3'b100;
  // T65_MCode L726
  assign n3108 = n3105 ? 1'b1 : 1'b0;
  // T65_MCode L723
  assign n3110 = mcycle == 3'b010;
  // T65_MCode L730
  assign n3112 = mcycle == 3'b011;
  // T65_MCode L715
  assign n3113 = {n3112, n3110, n3102, n3100};
  // T65_MCode L715
  always @*
    case (n3113)
      4'b1000: n3116 = 2'b00;
      4'b0100: n3116 = 2'b11;
      4'b0010: n3116 = 2'b00;
      4'b0001: n3116 = 2'b00;
      default: n3116 = 2'b00;
    endcase
  // T65_MCode L715
  always @*
    case (n3113)
      4'b1000: n3120 = 2'b00;
      4'b0100: n3120 = 2'b01;
      4'b0010: n3120 = 2'b01;
      4'b0001: n3120 = 2'b00;
      default: n3120 = 2'b00;
    endcase
  // T65_MCode L715
  always @*
    case (n3113)
      4'b1000: n3123 = 1'b0;
      4'b0100: n3123 = 1'b0;
      4'b0010: n3123 = 1'b1;
      4'b0001: n3123 = 1'b0;
      default: n3123 = 1'b0;
    endcase
  // T65_MCode L715
  always @*
    case (n3113)
      4'b1000: n3126 = 1'b0;
      4'b0100: n3126 = 1'b1;
      4'b0010: n3126 = 1'b0;
      4'b0001: n3126 = 1'b0;
      default: n3126 = 1'b0;
    endcase
  // T65_MCode L715
  always @*
    case (n3113)
      4'b1000: n3128 = 1'b0;
      4'b0100: n3128 = 1'b0;
      4'b0010: n3128 = 1'b0;
      4'b0001: n3128 = n3098;
      default: n3128 = 1'b0;
    endcase
  // T65_MCode L715
  always @*
    case (n3113)
      4'b1000: n3130 = 1'b0;
      4'b0100: n3130 = n3108;
      4'b0010: n3130 = 1'b0;
      4'b0001: n3130 = 1'b0;
      default: n3130 = 1'b0;
    endcase
  // T65_MCode L674
  assign n3132 = n3017 ? n3082 : 3'b011;
  // T65_MCode L674
  assign n3133 = n3017 ? n3084 : n3116;
  // T65_MCode L674
  assign n3134 = n3017 ? n3085 : n3120;
  // T65_MCode L674
  assign n3136 = n3017 ? n3087 : 2'b00;
  // T65_MCode L674
  assign n3138 = n3017 ? n3088 : 1'b0;
  // T65_MCode L674
  assign n3139 = n3017 ? n3090 : n3123;
  // T65_MCode L674
  assign n3140 = n3017 ? n3092 : n3126;
  // T65_MCode L674
  assign n3142 = n3017 ? 1'b0 : n3128;
  // T65_MCode L674
  assign n3144 = n3017 ? 1'b0 : n3130;
  // T65_MCode L672
  assign n3146 = n2196 == 5'b01100;
  assign n3147 = ir[7:6];
  // T65_MCode L740
  assign n3149 = n3147 != 2'b10;
  assign n3150 = ir[1];
  // T65_MCode L740
  assign n3151 = n3150 & n3149;
  // T65_MCode L740
  assign n3153 = mode == 2'b00;
  assign n3154 = ir[0];
  // T65_MCode L740
  assign n3155 = ~n3154;
  // T65_MCode L740
  assign n3156 = n3153 | n3155;
  // T65_MCode L740
  assign n3157 = n3156 & n3151;
  // T65_MCode L743
  assign n3159 = mode == 2'b00;
  assign n3160 = ir[0];
  // T65_MCode L743
  assign n3161 = n3160 & n3159;
  // T65_MCode L743
  assign n3163 = n3161 ? 1'b1 : n2168;
  // T65_MCode L747
  assign n3165 = mcycle == 3'b001;
  // T65_MCode L750
  assign n3167 = mcycle == 3'b010;
  // T65_MCode L756
  assign n3169 = mode == 2'b00;
  // T65_MCode L756
  assign n3172 = n3169 ? 1'b1 : 1'b0;
  // T65_MCode L754
  assign n3174 = mcycle == 3'b011;
  // T65_MCode L760
  assign n3176 = mcycle == 3'b100;
  // T65_MCode L766
  assign n3178 = mode == 2'b00;
  assign n3179 = ir[0];
  // T65_MCode L766
  assign n3180 = n3179 & n3178;
  // T65_MCode L766
  assign n3182 = n3180 ? 4'b0001 : n2195;
  // T65_MCode L766
  assign n3185 = n3180 ? 1'b1 : 1'b0;
  // T65_MCode L765
  assign n3187 = mcycle == 3'b101;
  // T65_MCode L746
  assign n3188 = {n3187, n3176, n3174, n3167, n3165};
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3189 = n3182;
      5'b01000: n3189 = n2195;
      5'b00100: n3189 = n2195;
      5'b00010: n3189 = n2195;
      5'b00001: n3189 = n2195;
      default: n3189 = n2195;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3194 = 2'b00;
      5'b01000: n3194 = 2'b11;
      5'b00100: n3194 = 2'b11;
      5'b00010: n3194 = 2'b11;
      5'b00001: n3194 = 2'b00;
      default: n3194 = 2'b00;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3198 = 2'b00;
      5'b01000: n3198 = 2'b00;
      5'b00100: n3198 = 2'b00;
      5'b00010: n3198 = 2'b01;
      5'b00001: n3198 = 2'b01;
      default: n3198 = 2'b00;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3201 = 1'b0;
      5'b01000: n3201 = 1'b0;
      5'b00100: n3201 = 1'b1;
      5'b00010: n3201 = 1'b0;
      5'b00001: n3201 = 1'b0;
      default: n3201 = 1'b0;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3204 = 1'b0;
      5'b01000: n3204 = 1'b1;
      5'b00100: n3204 = 1'b0;
      5'b00010: n3204 = 1'b0;
      5'b00001: n3204 = 1'b0;
      default: n3204 = 1'b0;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3207 = 1'b0;
      5'b01000: n3207 = 1'b0;
      5'b00100: n3207 = 1'b0;
      5'b00010: n3207 = 1'b0;
      5'b00001: n3207 = 1'b1;
      default: n3207 = 1'b0;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3210 = 1'b0;
      5'b01000: n3210 = 1'b0;
      5'b00100: n3210 = 1'b0;
      5'b00010: n3210 = 1'b1;
      5'b00001: n3210 = 1'b0;
      default: n3210 = 1'b0;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3213 = 1'b0;
      5'b01000: n3213 = 1'b1;
      5'b00100: n3213 = 1'b0;
      5'b00010: n3213 = 1'b0;
      5'b00001: n3213 = 1'b0;
      default: n3213 = 1'b0;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3216 = 1'b0;
      5'b01000: n3216 = 1'b1;
      5'b00100: n3216 = n3172;
      5'b00010: n3216 = 1'b0;
      5'b00001: n3216 = 1'b0;
      default: n3216 = 1'b0;
    endcase
  // T65_MCode L746
  always @*
    case (n3188)
      5'b10000: n3218 = n3185;
      5'b01000: n3218 = 1'b0;
      5'b00100: n3218 = 1'b0;
      5'b00010: n3218 = 1'b0;
      5'b00001: n3218 = 1'b0;
      default: n3218 = 1'b0;
    endcase
  assign n3219 = ir[7:6];
  // T65_MCode L774
  assign n3221 = n3219 != 2'b10;
  // T65_MCode L774
  assign n3223 = n3221 ? 1'b1 : n2168;
  // T65_MCode L778
  assign n3225 = mcycle == 3'b000;
  // T65_MCode L779
  assign n3227 = mcycle == 3'b001;
  assign n3228 = ir[7:5];
  // T65_MCode L785
  assign n3230 = n3228 == 3'b100;
  // T65_MCode L785
  assign n3233 = n3230 ? 1'b1 : 1'b0;
  // T65_MCode L782
  assign n3235 = mcycle == 3'b010;
  // T65_MCode L789
  assign n3237 = mcycle == 3'b011;
  // T65_MCode L777
  assign n3238 = {n3237, n3235, n3227, n3225};
  // T65_MCode L777
  always @*
    case (n3238)
      4'b1000: n3241 = 2'b00;
      4'b0100: n3241 = 2'b11;
      4'b0010: n3241 = 2'b00;
      4'b0001: n3241 = 2'b00;
      default: n3241 = 2'b00;
    endcase
  // T65_MCode L777
  always @*
    case (n3238)
      4'b1000: n3245 = 2'b00;
      4'b0100: n3245 = 2'b01;
      4'b0010: n3245 = 2'b01;
      4'b0001: n3245 = 2'b00;
      default: n3245 = 2'b00;
    endcase
  // T65_MCode L777
  always @*
    case (n3238)
      4'b1000: n3248 = 1'b0;
      4'b0100: n3248 = 1'b0;
      4'b0010: n3248 = 1'b1;
      4'b0001: n3248 = 1'b0;
      default: n3248 = 1'b0;
    endcase
  // T65_MCode L777
  always @*
    case (n3238)
      4'b1000: n3251 = 1'b0;
      4'b0100: n3251 = 1'b1;
      4'b0010: n3251 = 1'b0;
      4'b0001: n3251 = 1'b0;
      default: n3251 = 1'b0;
    endcase
  // T65_MCode L777
  always @*
    case (n3238)
      4'b1000: n3253 = 1'b0;
      4'b0100: n3253 = n3233;
      4'b0010: n3253 = 1'b0;
      4'b0001: n3253 = 1'b0;
      default: n3253 = 1'b0;
    endcase
  // T65_MCode L740
  assign n3256 = n3157 ? 3'b101 : 3'b011;
  // T65_MCode L740
  assign n3257 = n3157 ? n3189 : n2195;
  // T65_MCode L740
  assign n3258 = n3157 ? n3194 : n3241;
  // T65_MCode L740
  assign n3259 = n3157 ? n3198 : n3245;
  // T65_MCode L740
  assign n3260 = n3157 ? n3163 : n3223;
  // T65_MCode L740
  assign n3262 = n3157 ? n3201 : 1'b0;
  // T65_MCode L740
  assign n3264 = n3157 ? n3204 : 1'b0;
  // T65_MCode L740
  assign n3265 = n3157 ? n3207 : n3248;
  // T65_MCode L740
  assign n3266 = n3157 ? n3210 : n3251;
  // T65_MCode L740
  assign n3268 = n3157 ? n3213 : 1'b0;
  // T65_MCode L740
  assign n3269 = n3157 ? n3216 : n3253;
  // T65_MCode L740
  assign n3271 = n3157 ? n3218 : 1'b0;
  // T65_MCode L738
  assign n3273 = n2196 == 5'b01101;
  // T65_MCode L738
  assign n3275 = n2196 == 5'b01110;
  // T65_MCode L738
  assign n3276 = n3273 | n3275;
  // T65_MCode L738
  assign n3278 = n2196 == 5'b01111;
  // T65_MCode L738
  assign n3279 = n3276 | n3278;
  // T65_MCode L801
  assign n3282 = branch ? 3'b011 : 3'b001;
  // T65_MCode L815
  assign n3284 = mcycle == 3'b001;
  // T65_MCode L826
  assign n3286 = mcycle == 3'b010;
  // T65_MCode L835
  assign n3288 = mcycle == 3'b011;
  // T65_MCode L810
  assign n3289 = {n3288, n3286, n3284};
  // T65_MCode L810
  always @*
    case (n3289)
      3'b100: n3293 = 2'b00;
      3'b010: n3293 = 2'b11;
      3'b001: n3293 = 2'b01;
      default: n3293 = 2'b00;
    endcase
  // T65_MCode L810
  always @*
    case (n3289)
      3'b100: n3296 = 1'b0;
      3'b010: n3296 = 1'b1;
      3'b001: n3296 = 1'b0;
      default: n3296 = 1'b0;
    endcase
  // T65_MCode L810
  always @*
    case (n3289)
      3'b100: n3299 = 1'b0;
      3'b010: n3299 = 1'b0;
      3'b001: n3299 = 1'b1;
      default: n3299 = 1'b0;
    endcase
  // T65_MCode L795
  assign n3301 = n2196 == 5'b10000;
  assign n3302 = ir[7:6];
  // T65_MCode L843
  assign n3304 = n3302 != 2'b10;
  // T65_MCode L845
  assign n3306 = mode == 2'b00;
  assign n3307 = ir[1];
  // T65_MCode L845
  assign n3308 = n3307 & n3306;
  // T65_MCode L845
  assign n3311 = n3308 ? 3'b111 : 3'b101;
  // T65_MCode L843
  assign n3313 = n3304 ? n3311 : 3'b101;
  // T65_MCode L843
  assign n3316 = n3304 ? 1'b1 : n2168;
  // T65_MCode L850
  assign n3318 = mcycle == 3'b001;
  // T65_MCode L854
  assign n3320 = mcycle == 3'b010;
  // T65_MCode L858
  assign n3322 = mcycle == 3'b011;
  assign n3323 = ir[7:5];
  // T65_MCode L865
  assign n3325 = n3323 == 3'b100;
  assign n3326 = ir[3:0];
  // T65_MCode L867
  assign n3328 = n3326 == 4'b0011;
  // T65_MCode L867
  assign n3331 = n3328 ? 2'b10 : 2'b00;
  assign n3332 = ir[1];
  // T65_MCode L870
  assign n3333 = ~n3332;
  // T65_MCode L870
  assign n3335 = ir == 8'b10110011;
  // T65_MCode L870
  assign n3336 = n3333 | n3335;
  // T65_MCode L870
  assign n3339 = n3336 ? 1'b1 : 1'b0;
  // T65_MCode L865
  assign n3341 = n3325 ? n3331 : 2'b00;
  // T65_MCode L865
  assign n3343 = n3325 ? 1'b0 : n3339;
  // T65_MCode L865
  assign n3346 = n3325 ? 1'b1 : 1'b0;
  // T65_MCode L863
  assign n3348 = mcycle == 3'b100;
  // T65_MCode L875
  assign n3350 = mode == 2'b00;
  assign n3351 = ir[1];
  // T65_MCode L875
  assign n3352 = n3351 & n3350;
  assign n3353 = ir[7:6];
  // T65_MCode L875
  assign n3355 = n3353 != 2'b10;
  // T65_MCode L875
  assign n3356 = n3355 & n3352;
  // T65_MCode L875
  assign n3359 = n3356 ? 2'b11 : 2'b00;
  // T65_MCode L875
  assign n3362 = n3356 ? 1'b1 : 1'b0;
  // T65_MCode L875
  assign n3365 = n3356 ? 1'b1 : 1'b0;
  // T65_MCode L874
  assign n3367 = mcycle == 3'b101;
  // T65_MCode L880
  assign n3369 = mcycle == 3'b110;
  // T65_MCode L885
  assign n3371 = mcycle == 3'b111;
  // T65_MCode L849
  assign n3372 = {n3371, n3369, n3367, n3348, n3322, n3320, n3318};
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3375 = 4'b0001;
      7'b0100000: n3375 = n2195;
      7'b0010000: n3375 = n2195;
      7'b0001000: n3375 = n2195;
      7'b0000100: n3375 = 4'b0011;
      7'b0000010: n3375 = n2195;
      7'b0000001: n3375 = n2195;
      default: n3375 = n2195;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3382 = 2'b00;
      7'b0100000: n3382 = 2'b11;
      7'b0010000: n3382 = n3359;
      7'b0001000: n3382 = 2'b11;
      7'b0000100: n3382 = 2'b11;
      7'b0000010: n3382 = 2'b10;
      7'b0000001: n3382 = 2'b10;
      default: n3382 = 2'b00;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3385 = 2'b00;
      7'b0100000: n3385 = 2'b00;
      7'b0010000: n3385 = 2'b00;
      7'b0001000: n3385 = 2'b00;
      7'b0000100: n3385 = 2'b00;
      7'b0000010: n3385 = 2'b00;
      7'b0000001: n3385 = 2'b01;
      default: n3385 = 2'b00;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3390 = 2'b00;
      7'b0100000: n3390 = 2'b00;
      7'b0010000: n3390 = 2'b00;
      7'b0001000: n3390 = 2'b11;
      7'b0000100: n3390 = 2'b10;
      7'b0000010: n3390 = 2'b01;
      7'b0000001: n3390 = 2'b00;
      default: n3390 = 2'b00;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3392 = 2'b00;
      7'b0100000: n3392 = 2'b00;
      7'b0010000: n3392 = 2'b00;
      7'b0001000: n3392 = n3341;
      7'b0000100: n3392 = 2'b00;
      7'b0000010: n3392 = 2'b00;
      7'b0000001: n3392 = 2'b00;
      default: n3392 = 2'b00;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3394 = 1'b0;
      7'b0100000: n3394 = 1'b0;
      7'b0010000: n3394 = 1'b0;
      7'b0001000: n3394 = n3343;
      7'b0000100: n3394 = 1'b0;
      7'b0000010: n3394 = 1'b0;
      7'b0000001: n3394 = 1'b0;
      default: n3394 = 1'b0;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3396 = 1'b0;
      7'b0100000: n3396 = 1'b0;
      7'b0010000: n3396 = n3362;
      7'b0001000: n3396 = 1'b0;
      7'b0000100: n3396 = 1'b0;
      7'b0000010: n3396 = 1'b0;
      7'b0000001: n3396 = 1'b0;
      default: n3396 = 1'b0;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3399 = 1'b0;
      7'b0100000: n3399 = 1'b1;
      7'b0010000: n3399 = 1'b0;
      7'b0001000: n3399 = 1'b0;
      7'b0000100: n3399 = 1'b0;
      7'b0000010: n3399 = 1'b0;
      7'b0000001: n3399 = 1'b0;
      default: n3399 = 1'b0;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3402 = 1'b0;
      7'b0100000: n3402 = 1'b0;
      7'b0010000: n3402 = 1'b0;
      7'b0001000: n3402 = 1'b0;
      7'b0000100: n3402 = 1'b0;
      7'b0000010: n3402 = 1'b0;
      7'b0000001: n3402 = 1'b1;
      default: n3402 = 1'b0;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3405 = 1'b0;
      7'b0100000: n3405 = 1'b0;
      7'b0010000: n3405 = 1'b0;
      7'b0001000: n3405 = 1'b0;
      7'b0000100: n3405 = 1'b0;
      7'b0000010: n3405 = 1'b1;
      7'b0000001: n3405 = 1'b0;
      default: n3405 = 1'b0;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3408 = 1'b0;
      7'b0100000: n3408 = 1'b0;
      7'b0010000: n3408 = 1'b0;
      7'b0001000: n3408 = 1'b0;
      7'b0000100: n3408 = 1'b1;
      7'b0000010: n3408 = 1'b0;
      7'b0000001: n3408 = 1'b0;
      default: n3408 = 1'b0;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3411 = 1'b0;
      7'b0100000: n3411 = 1'b1;
      7'b0010000: n3411 = 1'b0;
      7'b0001000: n3411 = 1'b0;
      7'b0000100: n3411 = 1'b0;
      7'b0000010: n3411 = 1'b0;
      7'b0000001: n3411 = 1'b0;
      default: n3411 = 1'b0;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3414 = 1'b0;
      7'b0100000: n3414 = 1'b1;
      7'b0010000: n3414 = n3365;
      7'b0001000: n3414 = n3346;
      7'b0000100: n3414 = 1'b0;
      7'b0000010: n3414 = 1'b0;
      7'b0000001: n3414 = 1'b0;
      default: n3414 = 1'b0;
    endcase
  // T65_MCode L849
  always @*
    case (n3372)
      7'b1000000: n3417 = 1'b1;
      7'b0100000: n3417 = 1'b0;
      7'b0010000: n3417 = 1'b0;
      7'b0001000: n3417 = 1'b0;
      7'b0000100: n3417 = 1'b0;
      7'b0000010: n3417 = 1'b0;
      7'b0000001: n3417 = 1'b0;
      default: n3417 = 1'b0;
    endcase
  // T65_MCode L841
  assign n3419 = n2196 == 5'b10001;
  // T65_MCode L841
  assign n3421 = n2196 == 5'b10011;
  // T65_MCode L841
  assign n3422 = n3419 | n3421;
  assign n3423 = ir[7:6];
  // T65_MCode L897
  assign n3425 = n3423 != 2'b10;
  assign n3426 = ir[1];
  // T65_MCode L897
  assign n3427 = n3426 & n3425;
  // T65_MCode L897
  assign n3429 = mode == 2'b00;
  assign n3430 = ir[0];
  // T65_MCode L897
  assign n3431 = ~n3430;
  // T65_MCode L897
  assign n3432 = n3429 | n3431;
  // T65_MCode L897
  assign n3433 = n3432 & n3427;
  // T65_MCode L899
  assign n3435 = mode == 2'b00;
  assign n3436 = ir[0];
  // T65_MCode L899
  assign n3437 = n3436 & n3435;
  // T65_MCode L899
  assign n3439 = n3437 ? 1'b1 : n2168;
  // T65_MCode L904
  assign n3441 = mcycle == 3'b001;
  // T65_MCode L908
  assign n3443 = mcycle == 3'b010;
  // T65_MCode L913
  assign n3445 = mode == 2'b00;
  // T65_MCode L913
  assign n3448 = n3445 ? 1'b1 : 1'b0;
  // T65_MCode L911
  assign n3450 = mcycle == 3'b011;
  // T65_MCode L922
  assign n3452 = mode == 2'b00;
  assign n3453 = ir[0];
  // T65_MCode L922
  assign n3454 = n3453 & n3452;
  // T65_MCode L922
  assign n3457 = n3454 ? 1'b1 : 1'b0;
  // T65_MCode L917
  assign n3459 = mcycle == 3'b100;
  // T65_MCode L926
  assign n3461 = mode == 2'b00;
  assign n3462 = ir[0];
  // T65_MCode L926
  assign n3463 = n3462 & n3461;
  // T65_MCode L926
  assign n3465 = n3463 ? 4'b0001 : n2195;
  // T65_MCode L926
  assign n3468 = n3463 ? 1'b1 : 1'b0;
  // T65_MCode L925
  assign n3470 = mcycle == 3'b101;
  // T65_MCode L903
  assign n3471 = {n3470, n3459, n3450, n3443, n3441};
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3472 = n3465;
      5'b01000: n3472 = n2195;
      5'b00100: n3472 = n2195;
      5'b00010: n3472 = n2195;
      5'b00001: n3472 = n2195;
      default: n3472 = n2195;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3478 = 2'b00;
      5'b01000: n3478 = 2'b10;
      5'b00100: n3478 = 2'b10;
      5'b00010: n3478 = 2'b10;
      5'b00001: n3478 = 2'b10;
      default: n3478 = 2'b00;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3481 = 2'b00;
      5'b01000: n3481 = 2'b00;
      5'b00100: n3481 = 2'b00;
      5'b00010: n3481 = 2'b00;
      5'b00001: n3481 = 2'b01;
      default: n3481 = 2'b00;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3484 = 1'b0;
      5'b01000: n3484 = 1'b0;
      5'b00100: n3484 = 1'b0;
      5'b00010: n3484 = 1'b1;
      5'b00001: n3484 = 1'b0;
      default: n3484 = 1'b0;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3487 = 1'b0;
      5'b01000: n3487 = n3457;
      5'b00100: n3487 = 1'b1;
      5'b00010: n3487 = 1'b0;
      5'b00001: n3487 = 1'b0;
      default: n3487 = 1'b0;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3490 = 1'b0;
      5'b01000: n3490 = 1'b1;
      5'b00100: n3490 = 1'b0;
      5'b00010: n3490 = 1'b0;
      5'b00001: n3490 = 1'b0;
      default: n3490 = 1'b0;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3493 = 1'b0;
      5'b01000: n3493 = 1'b0;
      5'b00100: n3493 = 1'b0;
      5'b00010: n3493 = 1'b0;
      5'b00001: n3493 = 1'b1;
      default: n3493 = 1'b0;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3496 = 1'b0;
      5'b01000: n3496 = 1'b1;
      5'b00100: n3496 = 1'b0;
      5'b00010: n3496 = 1'b0;
      5'b00001: n3496 = 1'b0;
      default: n3496 = 1'b0;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3499 = 1'b0;
      5'b01000: n3499 = 1'b1;
      5'b00100: n3499 = n3448;
      5'b00010: n3499 = 1'b0;
      5'b00001: n3499 = 1'b0;
      default: n3499 = 1'b0;
    endcase
  // T65_MCode L903
  always @*
    case (n3471)
      5'b10000: n3501 = n3468;
      5'b01000: n3501 = 1'b0;
      5'b00100: n3501 = 1'b0;
      5'b00010: n3501 = 1'b0;
      5'b00001: n3501 = 1'b0;
      default: n3501 = 1'b0;
    endcase
  assign n3502 = ir[7:6];
  // T65_MCode L934
  assign n3504 = n3502 != 2'b10;
  assign n3505 = ir[0];
  // T65_MCode L934
  assign n3506 = n3505 & n3504;
  // T65_MCode L934
  assign n3508 = n3506 ? 1'b1 : n2168;
  // T65_MCode L938
  assign n3510 = mcycle == 3'b000;
  // T65_MCode L939
  assign n3512 = mcycle == 3'b001;
  assign n3513 = ir[3:1];
  // T65_MCode L946
  assign n3515 = n3513 == 3'b011;
  // T65_MCode L946
  assign n3518 = n3515 ? 1'b1 : 1'b0;
  assign n3519 = ir[7:5];
  // T65_MCode L949
  assign n3521 = n3519 == 3'b100;
  // T65_MCode L949
  assign n3524 = n3521 ? 1'b1 : 1'b0;
  // T65_MCode L943
  assign n3526 = mcycle == 3'b010;
  // T65_MCode L953
  assign n3528 = mcycle == 3'b011;
  // T65_MCode L937
  assign n3529 = {n3528, n3526, n3512, n3510};
  // T65_MCode L937
  always @*
    case (n3529)
      4'b1000: n3533 = 2'b00;
      4'b0100: n3533 = 2'b10;
      4'b0010: n3533 = 2'b10;
      4'b0001: n3533 = 2'b00;
      default: n3533 = 2'b00;
    endcase
  // T65_MCode L937
  always @*
    case (n3529)
      4'b1000: n3536 = 2'b00;
      4'b0100: n3536 = 2'b00;
      4'b0010: n3536 = 2'b01;
      4'b0001: n3536 = 2'b00;
      default: n3536 = 2'b00;
    endcase
  // T65_MCode L937
  always @*
    case (n3529)
      4'b1000: n3539 = 1'b0;
      4'b0100: n3539 = 1'b1;
      4'b0010: n3539 = 1'b0;
      4'b0001: n3539 = 1'b0;
      default: n3539 = 1'b0;
    endcase
  // T65_MCode L937
  always @*
    case (n3529)
      4'b1000: n3541 = 1'b0;
      4'b0100: n3541 = n3518;
      4'b0010: n3541 = 1'b0;
      4'b0001: n3541 = 1'b0;
      default: n3541 = 1'b0;
    endcase
  // T65_MCode L937
  always @*
    case (n3529)
      4'b1000: n3544 = 1'b0;
      4'b0100: n3544 = 1'b0;
      4'b0010: n3544 = 1'b1;
      4'b0001: n3544 = 1'b0;
      default: n3544 = 1'b0;
    endcase
  // T65_MCode L937
  always @*
    case (n3529)
      4'b1000: n3546 = 1'b0;
      4'b0100: n3546 = n3524;
      4'b0010: n3546 = 1'b0;
      4'b0001: n3546 = 1'b0;
      default: n3546 = 1'b0;
    endcase
  // T65_MCode L897
  assign n3549 = n3433 ? 3'b101 : 3'b011;
  // T65_MCode L897
  assign n3550 = n3433 ? n3472 : n2195;
  // T65_MCode L897
  assign n3551 = n3433 ? n3478 : n3533;
  // T65_MCode L897
  assign n3552 = n3433 ? n3481 : n3536;
  // T65_MCode L897
  assign n3553 = n3433 ? n3484 : n3539;
  // T65_MCode L897
  assign n3555 = n3433 ? 1'b0 : n3541;
  // T65_MCode L897
  assign n3556 = n3433 ? n3439 : n3508;
  // T65_MCode L897
  assign n3558 = n3433 ? n3487 : 1'b0;
  // T65_MCode L897
  assign n3560 = n3433 ? n3490 : 1'b0;
  // T65_MCode L897
  assign n3561 = n3433 ? n3493 : n3544;
  // T65_MCode L897
  assign n3563 = n3433 ? n3496 : 1'b0;
  // T65_MCode L897
  assign n3564 = n3433 ? n3499 : n3546;
  // T65_MCode L897
  assign n3566 = n3433 ? n3501 : 1'b0;
  // T65_MCode L895
  assign n3568 = n2196 == 5'b10100;
  // T65_MCode L895
  assign n3570 = n2196 == 5'b10101;
  // T65_MCode L895
  assign n3571 = n3568 | n3570;
  // T65_MCode L895
  assign n3573 = n2196 == 5'b10110;
  // T65_MCode L895
  assign n3574 = n3571 | n3573;
  // T65_MCode L895
  assign n3576 = n2196 == 5'b10111;
  // T65_MCode L895
  assign n3577 = n3574 | n3576;
  assign n3578 = ir[7:6];
  // T65_MCode L963
  assign n3580 = n3578 != 2'b10;
  // T65_MCode L965
  assign n3582 = mode == 2'b00;
  assign n3583 = ir[1];
  // T65_MCode L965
  assign n3584 = n3583 & n3582;
  // T65_MCode L965
  assign n3587 = n3584 ? 3'b110 : 3'b100;
  // T65_MCode L963
  assign n3589 = n3580 ? n3587 : 3'b100;
  // T65_MCode L963
  assign n3592 = n3580 ? 1'b1 : n2168;
  // T65_MCode L970
  assign n3594 = mcycle == 3'b001;
  // T65_MCode L973
  assign n3596 = mcycle == 3'b010;
  assign n3597 = ir[7:5];
  // T65_MCode L981
  assign n3599 = n3597 == 3'b100;
  assign n3600 = ir[3:0];
  // T65_MCode L983
  assign n3602 = n3600 == 4'b1011;
  // T65_MCode L983
  assign n3605 = n3602 ? 2'b01 : 2'b00;
  assign n3606 = ir[1];
  // T65_MCode L986
  assign n3607 = ~n3606;
  // T65_MCode L986
  assign n3609 = ir == 8'b10111011;
  // T65_MCode L986
  assign n3610 = n3607 | n3609;
  // T65_MCode L986
  assign n3613 = n3610 ? 1'b1 : 1'b0;
  // T65_MCode L981
  assign n3615 = n3599 ? n3605 : 2'b00;
  // T65_MCode L981
  assign n3617 = n3599 ? 1'b0 : n3613;
  // T65_MCode L981
  assign n3620 = n3599 ? 1'b1 : 1'b0;
  // T65_MCode L979
  assign n3622 = mcycle == 3'b011;
  // T65_MCode L991
  assign n3624 = mode == 2'b00;
  assign n3625 = ir[1];
  // T65_MCode L991
  assign n3626 = n3625 & n3624;
  assign n3627 = ir[7:6];
  // T65_MCode L991
  assign n3629 = n3627 != 2'b10;
  // T65_MCode L991
  assign n3630 = n3629 & n3626;
  // T65_MCode L991
  assign n3633 = n3630 ? 2'b11 : 2'b00;
  // T65_MCode L991
  assign n3636 = n3630 ? 1'b1 : 1'b0;
  // T65_MCode L991
  assign n3639 = n3630 ? 1'b1 : 1'b0;
  // T65_MCode L990
  assign n3641 = mcycle == 3'b100;
  // T65_MCode L996
  assign n3643 = mcycle == 3'b101;
  // T65_MCode L1001
  assign n3645 = mcycle == 3'b110;
  // T65_MCode L969
  assign n3646 = {n3645, n3643, n3641, n3622, n3596, n3594};
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3649 = 4'b0001;
      6'b010000: n3649 = n2195;
      6'b001000: n3649 = n2195;
      6'b000100: n3649 = n2195;
      6'b000010: n3649 = 4'b0011;
      6'b000001: n3649 = n2195;
      default: n3649 = n2195;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3654 = 2'b00;
      6'b010000: n3654 = 2'b11;
      6'b001000: n3654 = n3633;
      6'b000100: n3654 = 2'b11;
      6'b000010: n3654 = 2'b11;
      6'b000001: n3654 = 2'b00;
      default: n3654 = 2'b00;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3658 = 2'b00;
      6'b010000: n3658 = 2'b00;
      6'b001000: n3658 = 2'b00;
      6'b000100: n3658 = 2'b00;
      6'b000010: n3658 = 2'b01;
      6'b000001: n3658 = 2'b01;
      default: n3658 = 2'b00;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3662 = 2'b00;
      6'b010000: n3662 = 2'b00;
      6'b001000: n3662 = 2'b00;
      6'b000100: n3662 = 2'b11;
      6'b000010: n3662 = 2'b10;
      6'b000001: n3662 = 2'b00;
      default: n3662 = 2'b00;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3664 = 2'b00;
      6'b010000: n3664 = 2'b00;
      6'b001000: n3664 = 2'b00;
      6'b000100: n3664 = n3615;
      6'b000010: n3664 = 2'b00;
      6'b000001: n3664 = 2'b00;
      default: n3664 = 2'b00;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3666 = 1'b0;
      6'b010000: n3666 = 1'b0;
      6'b001000: n3666 = 1'b0;
      6'b000100: n3666 = n3617;
      6'b000010: n3666 = 1'b0;
      6'b000001: n3666 = 1'b0;
      default: n3666 = 1'b0;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3668 = 1'b0;
      6'b010000: n3668 = 1'b0;
      6'b001000: n3668 = n3636;
      6'b000100: n3668 = 1'b0;
      6'b000010: n3668 = 1'b0;
      6'b000001: n3668 = 1'b0;
      default: n3668 = 1'b0;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3671 = 1'b0;
      6'b010000: n3671 = 1'b1;
      6'b001000: n3671 = 1'b0;
      6'b000100: n3671 = 1'b0;
      6'b000010: n3671 = 1'b0;
      6'b000001: n3671 = 1'b0;
      default: n3671 = 1'b0;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3674 = 1'b0;
      6'b010000: n3674 = 1'b0;
      6'b001000: n3674 = 1'b0;
      6'b000100: n3674 = 1'b0;
      6'b000010: n3674 = 1'b0;
      6'b000001: n3674 = 1'b1;
      default: n3674 = 1'b0;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3677 = 1'b0;
      6'b010000: n3677 = 1'b0;
      6'b001000: n3677 = 1'b0;
      6'b000100: n3677 = 1'b0;
      6'b000010: n3677 = 1'b1;
      6'b000001: n3677 = 1'b0;
      default: n3677 = 1'b0;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3680 = 1'b0;
      6'b010000: n3680 = 1'b1;
      6'b001000: n3680 = 1'b0;
      6'b000100: n3680 = 1'b0;
      6'b000010: n3680 = 1'b0;
      6'b000001: n3680 = 1'b0;
      default: n3680 = 1'b0;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3683 = 1'b0;
      6'b010000: n3683 = 1'b1;
      6'b001000: n3683 = n3639;
      6'b000100: n3683 = n3620;
      6'b000010: n3683 = 1'b0;
      6'b000001: n3683 = 1'b0;
      default: n3683 = 1'b0;
    endcase
  // T65_MCode L969
  always @*
    case (n3646)
      6'b100000: n3686 = 1'b1;
      6'b010000: n3686 = 1'b0;
      6'b001000: n3686 = 1'b0;
      6'b000100: n3686 = 1'b0;
      6'b000010: n3686 = 1'b0;
      6'b000001: n3686 = 1'b0;
      default: n3686 = 1'b0;
    endcase
  // T65_MCode L960
  assign n3688 = n2196 == 5'b11001;
  // T65_MCode L960
  assign n3690 = n2196 == 5'b11011;
  // T65_MCode L960
  assign n3691 = n3688 | n3690;
  assign n3692 = ir[7:6];
  // T65_MCode L1013
  assign n3694 = n3692 != 2'b10;
  assign n3695 = ir[1];
  // T65_MCode L1013
  assign n3696 = n3695 & n3694;
  // T65_MCode L1013
  assign n3698 = mode == 2'b00;
  assign n3699 = ir[0];
  // T65_MCode L1013
  assign n3700 = ~n3699;
  // T65_MCode L1013
  assign n3701 = n3698 | n3700;
  // T65_MCode L1013
  assign n3702 = n3701 & n3696;
  // T65_MCode L1016
  assign n3704 = mode == 2'b00;
  assign n3705 = ir[0];
  // T65_MCode L1016
  assign n3706 = n3705 & n3704;
  // T65_MCode L1016
  assign n3708 = n3706 ? 1'b1 : n2168;
  // T65_MCode L1020
  assign n3710 = mcycle == 3'b001;
  // T65_MCode L1023
  assign n3712 = mcycle == 3'b010;
  // T65_MCode L1029
  assign n3714 = mcycle == 3'b011;
  // T65_MCode L1034
  assign n3716 = mode == 2'b00;
  // T65_MCode L1034
  assign n3719 = n3716 ? 1'b1 : 1'b0;
  // T65_MCode L1032
  assign n3721 = mcycle == 3'b100;
  // T65_MCode L1038
  assign n3723 = mcycle == 3'b101;
  // T65_MCode L1044
  assign n3725 = mode == 2'b00;
  assign n3726 = ir[0];
  // T65_MCode L1044
  assign n3727 = n3726 & n3725;
  // T65_MCode L1044
  assign n3729 = n3727 ? 4'b0001 : n2195;
  // T65_MCode L1044
  assign n3732 = n3727 ? 1'b1 : 1'b0;
  // T65_MCode L1043
  assign n3734 = mcycle == 3'b110;
  // T65_MCode L1019
  assign n3735 = {n3734, n3723, n3721, n3714, n3712, n3710};
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3737 = n3729;
      6'b010000: n3737 = n2195;
      6'b001000: n3737 = n2195;
      6'b000100: n3737 = n2195;
      6'b000010: n3737 = 4'b0010;
      6'b000001: n3737 = n2195;
      default: n3737 = n2195;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3743 = 2'b00;
      6'b010000: n3743 = 2'b11;
      6'b001000: n3743 = 2'b11;
      6'b000100: n3743 = 2'b11;
      6'b000010: n3743 = 2'b11;
      6'b000001: n3743 = 2'b00;
      default: n3743 = 2'b00;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3747 = 2'b00;
      6'b010000: n3747 = 2'b00;
      6'b001000: n3747 = 2'b00;
      6'b000100: n3747 = 2'b00;
      6'b000010: n3747 = 2'b01;
      6'b000001: n3747 = 2'b01;
      default: n3747 = 2'b00;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3751 = 2'b00;
      6'b010000: n3751 = 2'b00;
      6'b001000: n3751 = 2'b00;
      6'b000100: n3751 = 2'b11;
      6'b000010: n3751 = 2'b10;
      6'b000001: n3751 = 2'b00;
      default: n3751 = 2'b00;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3754 = 1'b0;
      6'b010000: n3754 = 1'b0;
      6'b001000: n3754 = 1'b1;
      6'b000100: n3754 = 1'b0;
      6'b000010: n3754 = 1'b0;
      6'b000001: n3754 = 1'b0;
      default: n3754 = 1'b0;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3757 = 1'b0;
      6'b010000: n3757 = 1'b1;
      6'b001000: n3757 = 1'b0;
      6'b000100: n3757 = 1'b0;
      6'b000010: n3757 = 1'b0;
      6'b000001: n3757 = 1'b0;
      default: n3757 = 1'b0;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3760 = 1'b0;
      6'b010000: n3760 = 1'b0;
      6'b001000: n3760 = 1'b0;
      6'b000100: n3760 = 1'b0;
      6'b000010: n3760 = 1'b0;
      6'b000001: n3760 = 1'b1;
      default: n3760 = 1'b0;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3763 = 1'b0;
      6'b010000: n3763 = 1'b0;
      6'b001000: n3763 = 1'b0;
      6'b000100: n3763 = 1'b0;
      6'b000010: n3763 = 1'b1;
      6'b000001: n3763 = 1'b0;
      default: n3763 = 1'b0;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3766 = 1'b0;
      6'b010000: n3766 = 1'b1;
      6'b001000: n3766 = 1'b0;
      6'b000100: n3766 = 1'b0;
      6'b000010: n3766 = 1'b0;
      6'b000001: n3766 = 1'b0;
      default: n3766 = 1'b0;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3769 = 1'b0;
      6'b010000: n3769 = 1'b1;
      6'b001000: n3769 = n3719;
      6'b000100: n3769 = 1'b0;
      6'b000010: n3769 = 1'b0;
      6'b000001: n3769 = 1'b0;
      default: n3769 = 1'b0;
    endcase
  // T65_MCode L1019
  always @*
    case (n3735)
      6'b100000: n3771 = n3732;
      6'b010000: n3771 = 1'b0;
      6'b001000: n3771 = 1'b0;
      6'b000100: n3771 = 1'b0;
      6'b000010: n3771 = 1'b0;
      6'b000001: n3771 = 1'b0;
      default: n3771 = 1'b0;
    endcase
  assign n3772 = ir[7:6];
  // T65_MCode L1052
  assign n3774 = n3772 != 2'b10;
  // T65_MCode L1053
  assign n3776 = mode != 2'b00;
  assign n3777 = ir[4];
  // T65_MCode L1053
  assign n3778 = ~n3777;
  // T65_MCode L1053
  assign n3779 = n3776 | n3778;
  assign n3780 = ir[1:0];
  // T65_MCode L1053
  assign n3782 = n3780 != 2'b00;
  // T65_MCode L1053
  assign n3783 = n3779 | n3782;
  // T65_MCode L1052
  assign n3785 = n3786 ? 1'b1 : n2168;
  // T65_MCode L1052
  assign n3786 = n3783 & n3774;
  // T65_MCode L1058
  assign n3788 = mcycle == 3'b000;
  // T65_MCode L1059
  assign n3790 = mcycle == 3'b001;
  assign n3791 = ir[7:6];
  // T65_MCode L1065
  assign n3793 = n3791 == 2'b10;
  assign n3794 = ir[4:1];
  // T65_MCode L1065
  assign n3796 = n3794 == 4'b1111;
  // T65_MCode L1065
  assign n3797 = n3796 & n3793;
  // T65_MCode L1065
  assign n3800 = n3797 ? 4'b0011 : 4'b0010;
  // T65_MCode L1062
  assign n3802 = mcycle == 3'b010;
  assign n3803 = ir[7:5];
  // T65_MCode L1075
  assign n3805 = n3803 == 3'b100;
  assign n3806 = ir[1:0];
  // T65_MCode L1078
  assign n3808 = n3806 == 2'b00;
  // T65_MCode L1078
  assign n3810 = n3806 == 2'b10;
  // T65_MCode L1078
  assign n3811 = n3808 | n3810;
  // T65_MCode L1079
  assign n3813 = n3806 == 2'b11;
  // T65_MCode L1077
  assign n3814 = {n3813, n3811};
  // T65_MCode L1077
  always @*
    case (n3814)
      2'b10: n3818 = 2'b10;
      2'b01: n3818 = 2'b01;
      default: n3818 = 2'b00;
    endcase
  // T65_MCode L1075
  assign n3820 = n3805 ? n3818 : 2'b00;
  // T65_MCode L1075
  assign n3823 = n3805 ? 1'b0 : 1'b1;
  // T65_MCode L1075
  assign n3826 = n3805 ? 1'b1 : 1'b0;
  // T65_MCode L1073
  assign n3828 = mcycle == 3'b011;
  // T65_MCode L1086
  assign n3830 = mcycle == 3'b100;
  // T65_MCode L1057
  assign n3831 = {n3830, n3828, n3802, n3790, n3788};
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3832 = n2195;
      5'b01000: n3832 = n2195;
      5'b00100: n3832 = n3800;
      5'b00010: n3832 = n2195;
      5'b00001: n3832 = n2195;
      default: n3832 = n2195;
    endcase
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3836 = 2'b00;
      5'b01000: n3836 = 2'b11;
      5'b00100: n3836 = 2'b11;
      5'b00010: n3836 = 2'b00;
      5'b00001: n3836 = 2'b00;
      default: n3836 = 2'b00;
    endcase
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3840 = 2'b00;
      5'b01000: n3840 = 2'b00;
      5'b00100: n3840 = 2'b01;
      5'b00010: n3840 = 2'b01;
      5'b00001: n3840 = 2'b00;
      default: n3840 = 2'b00;
    endcase
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3844 = 2'b00;
      5'b01000: n3844 = 2'b11;
      5'b00100: n3844 = 2'b10;
      5'b00010: n3844 = 2'b00;
      5'b00001: n3844 = 2'b00;
      default: n3844 = 2'b00;
    endcase
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3846 = 2'b00;
      5'b01000: n3846 = n3820;
      5'b00100: n3846 = 2'b00;
      5'b00010: n3846 = 2'b00;
      5'b00001: n3846 = 2'b00;
      default: n3846 = 2'b00;
    endcase
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3848 = 1'b0;
      5'b01000: n3848 = n3823;
      5'b00100: n3848 = 1'b0;
      5'b00010: n3848 = 1'b0;
      5'b00001: n3848 = 1'b0;
      default: n3848 = 1'b0;
    endcase
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3851 = 1'b0;
      5'b01000: n3851 = 1'b0;
      5'b00100: n3851 = 1'b0;
      5'b00010: n3851 = 1'b1;
      5'b00001: n3851 = 1'b0;
      default: n3851 = 1'b0;
    endcase
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3854 = 1'b0;
      5'b01000: n3854 = 1'b0;
      5'b00100: n3854 = 1'b1;
      5'b00010: n3854 = 1'b0;
      5'b00001: n3854 = 1'b0;
      default: n3854 = 1'b0;
    endcase
  // T65_MCode L1057
  always @*
    case (n3831)
      5'b10000: n3856 = 1'b0;
      5'b01000: n3856 = n3826;
      5'b00100: n3856 = 1'b0;
      5'b00010: n3856 = 1'b0;
      5'b00001: n3856 = 1'b0;
      default: n3856 = 1'b0;
    endcase
  // T65_MCode L1013
  assign n3859 = n3702 ? 3'b110 : 3'b100;
  // T65_MCode L1013
  assign n3860 = n3702 ? n3737 : n3832;
  // T65_MCode L1013
  assign n3861 = n3702 ? n3743 : n3836;
  // T65_MCode L1013
  assign n3862 = n3702 ? n3747 : n3840;
  // T65_MCode L1013
  assign n3863 = n3702 ? n3751 : n3844;
  // T65_MCode L1013
  assign n3865 = n3702 ? 2'b00 : n3846;
  // T65_MCode L1013
  assign n3867 = n3702 ? 1'b0 : n3848;
  // T65_MCode L1013
  assign n3868 = n3702 ? n3708 : n3785;
  // T65_MCode L1013
  assign n3870 = n3702 ? n3754 : 1'b0;
  // T65_MCode L1013
  assign n3872 = n3702 ? n3757 : 1'b0;
  // T65_MCode L1013
  assign n3873 = n3702 ? n3760 : n3851;
  // T65_MCode L1013
  assign n3874 = n3702 ? n3763 : n3854;
  // T65_MCode L1013
  assign n3876 = n3702 ? n3766 : 1'b0;
  // T65_MCode L1013
  assign n3877 = n3702 ? n3769 : n3856;
  // T65_MCode L1013
  assign n3879 = n3702 ? n3771 : 1'b0;
  // T65_MCode L1011
  assign n3881 = n2196 == 5'b11100;
  // T65_MCode L1011
  assign n3883 = n2196 == 5'b11101;
  // T65_MCode L1011
  assign n3884 = n3881 | n3883;
  // T65_MCode L1011
  assign n3886 = n2196 == 5'b11110;
  // T65_MCode L1011
  assign n3887 = n3884 | n3886;
  // T65_MCode L1011
  assign n3889 = n2196 == 5'b11111;
  // T65_MCode L1011
  assign n3890 = n3887 | n3889;
  // T65_MCode L235
  assign n3891 = {n3890, n3691, n3577, n3422, n3301, n3279, n3146, n3010, n2887, n2853, n2813, n2766, n2754, n2655};
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3894 = n3859;
      14'b01000000000000: n3894 = n3589;
      14'b00100000000000: n3894 = n3549;
      14'b00010000000000: n3894 = n3313;
      14'b00001000000000: n3894 = n3282;
      14'b00000100000000: n3894 = n3256;
      14'b00000010000000: n3894 = n3132;
      14'b00000001000000: n3894 = n2988;
      14'b00000000100000: n3894 = 3'b010;
      14'b00000000010000: n3894 = n2845;
      14'b00000000001000: n3894 = 3'b001;
      14'b00000000000100: n3894 = 3'b001;
      14'b00000000000010: n3894 = n2667;
      14'b00000000000001: n3894 = n2612;
      default: n3894 = 3'b001;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3896 = n3860;
      14'b01000000000000: n3896 = n3649;
      14'b00100000000000: n3896 = n3550;
      14'b00010000000000: n3896 = n3375;
      14'b00001000000000: n3896 = n2195;
      14'b00000100000000: n3896 = n3257;
      14'b00000010000000: n3896 = n2195;
      14'b00000001000000: n3896 = n2989;
      14'b00000000100000: n3896 = n2195;
      14'b00000000010000: n3896 = n2195;
      14'b00000000001000: n3896 = n2807;
      14'b00000000000100: n3896 = n2195;
      14'b00000000000010: n3896 = n2710;
      14'b00000000000001: n3896 = n2614;
      default: n3896 = n2195;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3898 = n3861;
      14'b01000000000000: n3898 = n3654;
      14'b00100000000000: n3898 = n3551;
      14'b00010000000000: n3898 = n3382;
      14'b00001000000000: n3898 = 2'b00;
      14'b00000100000000: n3898 = n3258;
      14'b00000010000000: n3898 = n3133;
      14'b00000001000000: n3898 = n2990;
      14'b00000000100000: n3898 = n2875;
      14'b00000000010000: n3898 = 2'b00;
      14'b00000000001000: n3898 = 2'b00;
      14'b00000000000100: n3898 = 2'b00;
      14'b00000000000010: n3898 = n2717;
      14'b00000000000001: n3898 = n2616;
      default: n3898 = 2'b00;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3900 = n2165;
      14'b01000000000000: n3900 = n2165;
      14'b00100000000000: n3900 = n2165;
      14'b00010000000000: n3900 = n2165;
      14'b00001000000000: n3900 = n2165;
      14'b00000100000000: n3900 = n2165;
      14'b00000010000000: n3900 = n2165;
      14'b00000001000000: n3900 = n2165;
      14'b00000000100000: n3900 = n2165;
      14'b00000000010000: n3900 = n2165;
      14'b00000000001000: n3900 = n2165;
      14'b00000000000100: n3900 = n2165;
      14'b00000000000010: n3900 = n2165;
      14'b00000000000001: n3900 = n2617;
      default: n3900 = n2165;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3902 = n3862;
      14'b01000000000000: n3902 = n3658;
      14'b00100000000000: n3902 = n3552;
      14'b00010000000000: n3902 = n3385;
      14'b00001000000000: n3902 = n3293;
      14'b00000100000000: n3902 = n3259;
      14'b00000010000000: n3902 = n3134;
      14'b00000001000000: n3902 = n2991;
      14'b00000000100000: n3902 = n2878;
      14'b00000000010000: n3902 = n2847;
      14'b00000000001000: n3902 = n2809;
      14'b00000000000100: n3902 = n2764;
      14'b00000000000010: n3902 = n2720;
      14'b00000000000001: n3902 = n2619;
      default: n3902 = 2'b00;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3905 = n3863;
      14'b01000000000000: n3905 = n3662;
      14'b00100000000000: n3905 = 2'b00;
      14'b00010000000000: n3905 = n3390;
      14'b00001000000000: n3905 = 2'b00;
      14'b00000100000000: n3905 = 2'b00;
      14'b00000010000000: n3905 = n3136;
      14'b00000001000000: n3905 = 2'b00;
      14'b00000000100000: n3905 = 2'b00;
      14'b00000000010000: n3905 = 2'b00;
      14'b00000000001000: n3905 = 2'b00;
      14'b00000000000100: n3905 = 2'b00;
      14'b00000000000010: n3905 = n2723;
      14'b00000000000001: n3905 = 2'b00;
      default: n3905 = 2'b00;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3908 = n3865;
      14'b01000000000000: n3908 = n3664;
      14'b00100000000000: n3908 = 2'b00;
      14'b00010000000000: n3908 = n3392;
      14'b00001000000000: n3908 = 2'b00;
      14'b00000100000000: n3908 = 2'b00;
      14'b00000010000000: n3908 = 2'b00;
      14'b00000001000000: n3908 = 2'b00;
      14'b00000000100000: n3908 = 2'b00;
      14'b00000000010000: n3908 = 2'b00;
      14'b00000000001000: n3908 = 2'b00;
      14'b00000000000100: n3908 = 2'b00;
      14'b00000000000010: n3908 = 2'b00;
      14'b00000000000001: n3908 = 2'b00;
      default: n3908 = 2'b00;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3911 = n3867;
      14'b01000000000000: n3911 = n3666;
      14'b00100000000000: n3911 = 1'b0;
      14'b00010000000000: n3911 = n3394;
      14'b00001000000000: n3911 = 1'b0;
      14'b00000100000000: n3911 = 1'b0;
      14'b00000010000000: n3911 = 1'b0;
      14'b00000001000000: n3911 = 1'b0;
      14'b00000000100000: n3911 = 1'b0;
      14'b00000000010000: n3911 = 1'b0;
      14'b00000000001000: n3911 = 1'b0;
      14'b00000000000100: n3911 = 1'b0;
      14'b00000000000010: n3911 = 1'b0;
      14'b00000000000001: n3911 = 1'b0;
      default: n3911 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3914 = 1'b0;
      14'b01000000000000: n3914 = 1'b0;
      14'b00100000000000: n3914 = n3553;
      14'b00010000000000: n3914 = 1'b0;
      14'b00001000000000: n3914 = 1'b0;
      14'b00000100000000: n3914 = 1'b0;
      14'b00000010000000: n3914 = 1'b0;
      14'b00000001000000: n3914 = 1'b0;
      14'b00000000100000: n3914 = 1'b0;
      14'b00000000010000: n3914 = 1'b0;
      14'b00000000001000: n3914 = 1'b0;
      14'b00000000000100: n3914 = 1'b0;
      14'b00000000000010: n3914 = n2726;
      14'b00000000000001: n3914 = 1'b0;
      default: n3914 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3917 = 1'b0;
      14'b01000000000000: n3917 = 1'b0;
      14'b00100000000000: n3917 = n3555;
      14'b00010000000000: n3917 = 1'b0;
      14'b00001000000000: n3917 = 1'b0;
      14'b00000100000000: n3917 = 1'b0;
      14'b00000010000000: n3917 = 1'b0;
      14'b00000001000000: n3917 = 1'b0;
      14'b00000000100000: n3917 = 1'b0;
      14'b00000000010000: n3917 = 1'b0;
      14'b00000000001000: n3917 = 1'b0;
      14'b00000000000100: n3917 = 1'b0;
      14'b00000000000010: n3917 = 1'b0;
      14'b00000000000001: n3917 = 1'b0;
      default: n3917 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3920 = 1'b0;
      14'b01000000000000: n3920 = 1'b0;
      14'b00100000000000: n3920 = 1'b0;
      14'b00010000000000: n3920 = 1'b0;
      14'b00001000000000: n3920 = n3296;
      14'b00000100000000: n3920 = 1'b0;
      14'b00000010000000: n3920 = 1'b0;
      14'b00000001000000: n3920 = 1'b0;
      14'b00000000100000: n3920 = 1'b0;
      14'b00000000010000: n3920 = 1'b0;
      14'b00000000001000: n3920 = 1'b0;
      14'b00000000000100: n3920 = 1'b0;
      14'b00000000000010: n3920 = 1'b0;
      14'b00000000000001: n3920 = 1'b0;
      default: n3920 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3923 = 1'b0;
      14'b01000000000000: n3923 = 1'b0;
      14'b00100000000000: n3923 = 1'b0;
      14'b00010000000000: n3923 = 1'b0;
      14'b00001000000000: n3923 = 1'b0;
      14'b00000100000000: n3923 = 1'b0;
      14'b00000010000000: n3923 = 1'b0;
      14'b00000001000000: n3923 = 1'b0;
      14'b00000000100000: n3923 = 1'b0;
      14'b00000000010000: n3923 = 1'b0;
      14'b00000000001000: n3923 = 1'b0;
      14'b00000000000100: n3923 = 1'b0;
      14'b00000000000010: n3923 = 1'b0;
      14'b00000000000001: n3923 = n2621;
      default: n3923 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3926 = 1'b0;
      14'b01000000000000: n3926 = 1'b0;
      14'b00100000000000: n3926 = 1'b0;
      14'b00010000000000: n3926 = 1'b0;
      14'b00001000000000: n3926 = 1'b0;
      14'b00000100000000: n3926 = 1'b0;
      14'b00000010000000: n3926 = 1'b0;
      14'b00000001000000: n3926 = 1'b0;
      14'b00000000100000: n3926 = 1'b0;
      14'b00000000010000: n3926 = 1'b0;
      14'b00000000001000: n3926 = 1'b0;
      14'b00000000000100: n3926 = 1'b0;
      14'b00000000000010: n3926 = 1'b0;
      14'b00000000000001: n3926 = n2623;
      default: n3926 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3928 = n3868;
      14'b01000000000000: n3928 = n3592;
      14'b00100000000000: n3928 = n3556;
      14'b00010000000000: n3928 = n3316;
      14'b00001000000000: n3928 = n2168;
      14'b00000100000000: n3928 = n3260;
      14'b00000010000000: n3928 = n2168;
      14'b00000001000000: n3928 = n2992;
      14'b00000000100000: n3928 = n2168;
      14'b00000000010000: n3928 = n2168;
      14'b00000000001000: n3928 = n2810;
      14'b00000000000100: n3928 = n2759;
      14'b00000000000010: n3928 = n2670;
      14'b00000000000001: n3928 = n2626;
      default: n3928 = n2168;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3930 = 1'b0;
      14'b01000000000000: n3930 = 1'b0;
      14'b00100000000000: n3930 = 1'b0;
      14'b00010000000000: n3930 = 1'b0;
      14'b00001000000000: n3930 = 1'b0;
      14'b00000100000000: n3930 = 1'b0;
      14'b00000010000000: n3930 = 1'b0;
      14'b00000001000000: n3930 = 1'b0;
      14'b00000000100000: n3930 = 1'b0;
      14'b00000000010000: n3930 = 1'b0;
      14'b00000000001000: n3930 = 1'b0;
      14'b00000000000100: n3930 = 1'b0;
      14'b00000000000010: n3930 = 1'b0;
      14'b00000000000001: n3930 = n2628;
      default: n3930 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3932 = n2171;
      14'b01000000000000: n3932 = n2171;
      14'b00100000000000: n3932 = n2171;
      14'b00010000000000: n3932 = n2171;
      14'b00001000000000: n3932 = n2171;
      14'b00000100000000: n3932 = n2171;
      14'b00000010000000: n3932 = n2171;
      14'b00000001000000: n3932 = n2171;
      14'b00000000100000: n3932 = n2171;
      14'b00000000010000: n3932 = n2848;
      14'b00000000001000: n3932 = n2811;
      14'b00000000000100: n3932 = n2171;
      14'b00000000000010: n3932 = n2171;
      14'b00000000000001: n3932 = n2631;
      default: n3932 = n2171;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3933 = n2174;
      14'b01000000000000: n3933 = n2174;
      14'b00100000000000: n3933 = n2174;
      14'b00010000000000: n3933 = n2174;
      14'b00001000000000: n3933 = n2174;
      14'b00000100000000: n3933 = n2174;
      14'b00000010000000: n3933 = n2174;
      14'b00000001000000: n3933 = n2174;
      14'b00000000100000: n3933 = n2174;
      14'b00000000010000: n3933 = n2174;
      14'b00000000001000: n3933 = n2174;
      14'b00000000000100: n3933 = n2174;
      14'b00000000000010: n3933 = n2174;
      14'b00000000000001: n3933 = n2633;
      default: n3933 = n2174;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3934 = n2177;
      14'b01000000000000: n3934 = n2177;
      14'b00100000000000: n3934 = n2177;
      14'b00010000000000: n3934 = n2177;
      14'b00001000000000: n3934 = n2177;
      14'b00000100000000: n3934 = n2177;
      14'b00000010000000: n3934 = n2177;
      14'b00000001000000: n3934 = n2177;
      14'b00000000100000: n3934 = n2177;
      14'b00000000010000: n3934 = n2177;
      14'b00000000001000: n3934 = n2177;
      14'b00000000000100: n3934 = n2177;
      14'b00000000000010: n3934 = n2177;
      14'b00000000000001: n3934 = n2635;
      default: n3934 = n2177;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3936 = n3870;
      14'b01000000000000: n3936 = n3668;
      14'b00100000000000: n3936 = n3558;
      14'b00010000000000: n3936 = n3396;
      14'b00001000000000: n3936 = n3299;
      14'b00000100000000: n3936 = n3262;
      14'b00000010000000: n3936 = n3138;
      14'b00000001000000: n3936 = n2994;
      14'b00000000100000: n3936 = 1'b0;
      14'b00000000010000: n3936 = 1'b0;
      14'b00000000001000: n3936 = 1'b0;
      14'b00000000000100: n3936 = 1'b0;
      14'b00000000000010: n3936 = n2728;
      14'b00000000000001: n3936 = n2637;
      default: n3936 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3939 = n3872;
      14'b01000000000000: n3939 = n3671;
      14'b00100000000000: n3939 = n3560;
      14'b00010000000000: n3939 = n3399;
      14'b00001000000000: n3939 = 1'b0;
      14'b00000100000000: n3939 = n3264;
      14'b00000010000000: n3939 = 1'b0;
      14'b00000001000000: n3939 = n2996;
      14'b00000000100000: n3939 = 1'b0;
      14'b00000000010000: n3939 = 1'b0;
      14'b00000000001000: n3939 = 1'b0;
      14'b00000000000100: n3939 = 1'b0;
      14'b00000000000010: n3939 = n2731;
      14'b00000000000001: n3939 = 1'b0;
      default: n3939 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3942 = 1'b0;
      14'b01000000000000: n3942 = 1'b0;
      14'b00100000000000: n3942 = n3561;
      14'b00010000000000: n3942 = n3402;
      14'b00001000000000: n3942 = 1'b0;
      14'b00000100000000: n3942 = 1'b0;
      14'b00000010000000: n3942 = 1'b0;
      14'b00000001000000: n3942 = n2997;
      14'b00000000100000: n3942 = n2881;
      14'b00000000010000: n3942 = 1'b0;
      14'b00000000001000: n3942 = 1'b0;
      14'b00000000000100: n3942 = 1'b0;
      14'b00000000000010: n3942 = n2734;
      14'b00000000000001: n3942 = 1'b0;
      default: n3942 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3945 = n3873;
      14'b01000000000000: n3945 = n3674;
      14'b00100000000000: n3945 = 1'b0;
      14'b00010000000000: n3945 = n3405;
      14'b00001000000000: n3945 = 1'b0;
      14'b00000100000000: n3945 = n3265;
      14'b00000010000000: n3945 = n3139;
      14'b00000001000000: n3945 = 1'b0;
      14'b00000000100000: n3945 = 1'b0;
      14'b00000000010000: n3945 = 1'b0;
      14'b00000000001000: n3945 = 1'b0;
      14'b00000000000100: n3945 = 1'b0;
      14'b00000000000010: n3945 = n2737;
      14'b00000000000001: n3945 = 1'b0;
      default: n3945 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3948 = n3874;
      14'b01000000000000: n3948 = n3677;
      14'b00100000000000: n3948 = 1'b0;
      14'b00010000000000: n3948 = n3408;
      14'b00001000000000: n3948 = 1'b0;
      14'b00000100000000: n3948 = n3266;
      14'b00000010000000: n3948 = n3140;
      14'b00000001000000: n3948 = 1'b0;
      14'b00000000100000: n3948 = 1'b0;
      14'b00000000010000: n3948 = 1'b0;
      14'b00000000001000: n3948 = 1'b0;
      14'b00000000000100: n3948 = 1'b0;
      14'b00000000000010: n3948 = n2740;
      14'b00000000000001: n3948 = 1'b0;
      default: n3948 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3951 = n3876;
      14'b01000000000000: n3951 = n3680;
      14'b00100000000000: n3951 = n3563;
      14'b00010000000000: n3951 = n3411;
      14'b00001000000000: n3951 = 1'b0;
      14'b00000100000000: n3951 = n3268;
      14'b00000010000000: n3951 = n3142;
      14'b00000001000000: n3951 = n2999;
      14'b00000000100000: n3951 = n2883;
      14'b00000000010000: n3951 = 1'b0;
      14'b00000000001000: n3951 = 1'b0;
      14'b00000000000100: n3951 = 1'b0;
      14'b00000000000010: n3951 = n2743;
      14'b00000000000001: n3951 = n2639;
      default: n3951 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3954 = n3877;
      14'b01000000000000: n3954 = n3683;
      14'b00100000000000: n3954 = n3564;
      14'b00010000000000: n3954 = n3414;
      14'b00001000000000: n3954 = 1'b0;
      14'b00000100000000: n3954 = n3269;
      14'b00000010000000: n3954 = n3144;
      14'b00000001000000: n3954 = n3000;
      14'b00000000100000: n3954 = n2885;
      14'b00000000010000: n3954 = 1'b0;
      14'b00000000001000: n3954 = 1'b0;
      14'b00000000000100: n3954 = 1'b0;
      14'b00000000000010: n3954 = n2746;
      14'b00000000000001: n3954 = n2641;
      default: n3954 = 1'b0;
    endcase
  // T65_MCode L235
  always @*
    case (n3891)
      14'b10000000000000: n3957 = n3879;
      14'b01000000000000: n3957 = n3686;
      14'b00100000000000: n3957 = n3566;
      14'b00010000000000: n3957 = n3417;
      14'b00001000000000: n3957 = 1'b0;
      14'b00000100000000: n3957 = n3271;
      14'b00000010000000: n3957 = 1'b0;
      14'b00000001000000: n3957 = n3002;
      14'b00000000100000: n3957 = 1'b0;
      14'b00000000010000: n3957 = 1'b0;
      14'b00000000001000: n3957 = 1'b0;
      14'b00000000000100: n3957 = 1'b0;
      14'b00000000000010: n3957 = n2749;
      14'b00000000000001: n3957 = 1'b0;
      default: n3957 = 1'b0;
    endcase
  assign n3962 = ir[1:0];
  assign n3963 = ir[4:2];
  assign n3964 = ir[7:5];
  // T65_MCode L1106
  assign n3966 = n3964 == 3'b110;
  // T65_MCode L1106
  assign n3968 = n3964 == 3'b111;
  // T65_MCode L1106
  assign n3969 = n3966 | n3968;
  // T65_MCode L1108
  assign n3971 = n3964 == 3'b101;
  // T65_MCode L1110
  assign n3973 = n3964 == 3'b001;
  // T65_MCode L1105
  assign n3974 = {n3973, n3971, n3969};
  // T65_MCode L1105
  always @*
    case (n3974)
      3'b100: n3979 = 5'b01100;
      3'b010: n3979 = 5'b00101;
      3'b001: n3979 = 5'b00110;
      default: n3979 = 5'b00100;
    endcase
  // T65_MCode L1104
  assign n3981 = n3963 == 3'b000;
  // T65_MCode L1104
  assign n3983 = n3963 == 3'b001;
  // T65_MCode L1104
  assign n3984 = n3981 | n3983;
  // T65_MCode L1104
  assign n3986 = n3963 == 3'b011;
  // T65_MCode L1104
  assign n3987 = n3984 | n3986;
  assign n3988 = ir[7:5];
  // T65_MCode L1119
  assign n3990 = n3988 == 3'b111;
  // T65_MCode L1119
  assign n3992 = n3988 == 3'b110;
  // T65_MCode L1119
  assign n3993 = n3990 | n3992;
  // T65_MCode L1121
  assign n3995 = n3988 == 3'b100;
  // T65_MCode L1118
  assign n3996 = {n3995, n3993};
  // T65_MCode L1118
  always @*
    case (n3996)
      2'b10: n4000 = 5'b01101;
      2'b01: n4000 = 5'b01110;
      default: n4000 = 5'b00101;
    endcase
  // T65_MCode L1117
  assign n4002 = n3963 == 3'b010;
  assign n4003 = ir[7:5];
  // T65_MCode L1130
  assign n4005 = n4003 == 3'b100;
  // T65_MCode L1129
  always @*
    case (n4005)
      1'b1: n4008 = 5'b00101;
      default: n4008 = 5'b00100;
    endcase
  // T65_MCode L1128
  assign n4010 = n3963 == 3'b110;
  assign n4011 = ir[7:5];
  // T65_MCode L1141
  assign n4013 = n4011 == 3'b101;
  // T65_MCode L1140
  always @*
    case (n4013)
      1'b1: n4016 = 5'b00101;
      default: n4016 = 5'b00100;
    endcase
  // T65_MCode L1100
  assign n4017 = {n4010, n4002, n3987};
  // T65_MCode L1100
  always @*
    case (n4017)
      3'b100: n4018 = n4008;
      3'b010: n4018 = n4000;
      3'b001: n4018 = n3979;
      default: n4018 = n4016;
    endcase
  // T65_MCode L1099
  assign n4020 = n3962 == 2'b00;
  assign n4021 = ir[7:5];
  // T65_MCode L1149
  assign n4022 = {28'b0, n4021};  // uext
  // T65_MCode L1150
  assign n4024 = n4022 == 31'b0000000000000000000000000000000;
  // T65_MCode L1152
  assign n4026 = n4022 == 31'b0000000000000000000000000000001;
  // T65_MCode L1154
  assign n4028 = n4022 == 31'b0000000000000000000000000000010;
  // T65_MCode L1156
  assign n4030 = n4022 == 31'b0000000000000000000000000000011;
  // T65_MCode L1158
  assign n4032 = n4022 == 31'b0000000000000000000000000000100;
  // T65_MCode L1160
  assign n4034 = n4022 == 31'b0000000000000000000000000000101;
  // T65_MCode L1162
  assign n4036 = n4022 == 31'b0000000000000000000000000000110;
  // T65_MCode L1149
  assign n4037 = {n4036, n4034, n4032, n4030, n4028, n4026, n4024};
  // T65_MCode L1149
  always @*
    case (n4037)
      7'b1000000: n4046 = 5'b00110;
      7'b0100000: n4046 = 5'b00101;
      7'b0010000: n4046 = 5'b00100;
      7'b0001000: n4046 = 5'b00011;
      7'b0000100: n4046 = 5'b00010;
      7'b0000010: n4046 = 5'b00001;
      7'b0000001: n4046 = 5'b00000;
      default: n4046 = 5'b00111;
    endcase
  // T65_MCode L1148
  assign n4048 = n3962 == 2'b01;
  assign n4049 = ir[7:5];
  // T65_MCode L1169
  assign n4050 = {28'b0, n4049};  // uext
  assign n4051 = ir[4:2];
  // T65_MCode L1172
  assign n4053 = n4051 == 3'b110;
  // T65_MCode L1172
  assign n4055 = mode != 2'b00;
  // T65_MCode L1172
  assign n4056 = n4055 & n4053;
  // T65_MCode L1172
  assign n4059 = n4056 ? 5'b01110 : 5'b01000;
  // T65_MCode L1170
  assign n4062 = n4050 == 31'b0000000000000000000000000000000;
  assign n4063 = ir[4:2];
  // T65_MCode L1177
  assign n4065 = n4063 == 3'b110;
  // T65_MCode L1177
  assign n4067 = mode != 2'b00;
  // T65_MCode L1177
  assign n4068 = n4067 & n4065;
  // T65_MCode L1177
  assign n4071 = n4068 ? 5'b01101 : 5'b01001;
  // T65_MCode L1175
  assign n4074 = n4050 == 31'b0000000000000000000000000000001;
  // T65_MCode L1180
  assign n4076 = n4050 == 31'b0000000000000000000000000000010;
  // T65_MCode L1182
  assign n4078 = n4050 == 31'b0000000000000000000000000000011;
  assign n4079 = ir[4:2];
  // T65_MCode L1186
  assign n4081 = n4079 == 3'b010;
  // T65_MCode L1186
  assign n4084 = n4081 ? 5'b00101 : 5'b00100;
  // T65_MCode L1184
  assign n4087 = n4050 == 31'b0000000000000000000000000000100;
  // T65_MCode L1191
  assign n4089 = n4050 == 31'b0000000000000000000000000000101;
  // T65_MCode L1193
  assign n4091 = n4050 == 31'b0000000000000000000000000000110;
  // T65_MCode L1169
  assign n4092 = {n4091, n4089, n4087, n4078, n4076, n4074, n4062};
  // T65_MCode L1169
  always @*
    case (n4092)
      7'b1000000: n4098 = 5'b01101;
      7'b0100000: n4098 = 5'b00101;
      7'b0010000: n4098 = n4084;
      7'b0001000: n4098 = 5'b01011;
      7'b0000100: n4098 = 5'b01010;
      7'b0000010: n4098 = n4071;
      7'b0000001: n4098 = n4059;
      default: n4098 = 5'b01110;
    endcase
  // T65_MCode L1168
  assign n4100 = n3962 == 2'b10;
  assign n4101 = ir[7:5];
  // T65_MCode L1200
  assign n4102 = {28'b0, n4101};  // uext
  // T65_MCode L1203
  assign n4104 = ir == 8'b10111011;
  // T65_MCode L1203
  assign n4107 = n4104 ? 5'b00001 : 5'b00101;
  // T65_MCode L1202
  assign n4109 = n4102 == 31'b0000000000000000000000000000101;
  // T65_MCode L1217
  assign n4111 = ir == 8'b01101011;
  // T65_MCode L1219
  assign n4113 = ir == 8'b10001011;
  // T65_MCode L1221
  assign n4115 = ir == 8'b00001011;
  // T65_MCode L1221
  assign n4117 = ir == 8'b00101011;
  // T65_MCode L1221
  assign n4118 = n4115 | n4117;
  // T65_MCode L1223
  assign n4120 = ir == 8'b11101011;
  assign n4121 = ir[7:5];
  // T65_MCode L1226
  assign n4122 = {28'b0, n4121};  // uext
  // T65_MCode L1227
  assign n4124 = n4122 == 31'b0000000000000000000000000000000;
  // T65_MCode L1229
  assign n4126 = n4122 == 31'b0000000000000000000000000000001;
  // T65_MCode L1231
  assign n4128 = n4122 == 31'b0000000000000000000000000000010;
  // T65_MCode L1233
  assign n4130 = n4122 == 31'b0000000000000000000000000000011;
  // T65_MCode L1235
  assign n4132 = n4122 == 31'b0000000000000000000000000000100;
  // T65_MCode L1237
  assign n4134 = n4122 == 31'b0000000000000000000000000000101;
  // T65_MCode L1239
  assign n4136 = n4122 == 31'b0000000000000000000000000000110;
  // T65_MCode L1226
  assign n4137 = {n4136, n4134, n4132, n4130, n4128, n4126, n4124};
  // T65_MCode L1226
  always @*
    case (n4137)
      7'b1000000: n4146 = 5'b00110;
      7'b0100000: n4146 = 5'b00101;
      7'b0010000: n4146 = 5'b00100;
      7'b0001000: n4146 = 5'b00011;
      7'b0000100: n4146 = 5'b00010;
      7'b0000010: n4146 = 5'b00001;
      7'b0000001: n4146 = 5'b00000;
      default: n4146 = 5'b00111;
    endcase
  assign n4147 = ir[7:5];
  // T65_MCode L1245
  assign n4148 = {28'b0, n4147};  // uext
  // T65_MCode L1246
  assign n4150 = n4148 == 31'b0000000000000000000000000000000;
  // T65_MCode L1248
  assign n4152 = n4148 == 31'b0000000000000000000000000000001;
  // T65_MCode L1250
  assign n4154 = n4148 == 31'b0000000000000000000000000000010;
  // T65_MCode L1252
  assign n4156 = n4148 == 31'b0000000000000000000000000000011;
  // T65_MCode L1254
  assign n4158 = n4148 == 31'b0000000000000000000000000000100;
  // T65_MCode L1256
  assign n4160 = n4148 == 31'b0000000000000000000000000000101;
  assign n4161 = ir[4:2];
  // T65_MCode L1260
  assign n4163 = n4161 == 3'b010;
  // T65_MCode L1260
  assign n4166 = n4163 ? 5'b10001 : 5'b01101;
  // T65_MCode L1258
  assign n4169 = n4148 == 31'b0000000000000000000000000000110;
  // T65_MCode L1245
  assign n4170 = {n4169, n4160, n4158, n4156, n4154, n4152, n4150};
  // T65_MCode L1245
  always @*
    case (n4170)
      7'b1000000: n4178 = n4166;
      7'b0100000: n4178 = 5'b00101;
      7'b0010000: n4178 = 5'b01100;
      7'b0001000: n4178 = 5'b01011;
      7'b0000100: n4178 = 5'b01010;
      7'b0000010: n4178 = 5'b01001;
      7'b0000001: n4178 = 5'b01000;
      default: n4178 = 5'b01110;
    endcase
  // T65_MCode L1225
  assign n4179 = alumore ? n4146 : n4178;
  // T65_MCode L1223
  assign n4181 = n4120 ? 5'b00111 : n4179;
  // T65_MCode L1221
  assign n4183 = n4118 ? 5'b10000 : n4181;
  // T65_MCode L1219
  assign n4185 = n4113 ? 5'b10010 : n4183;
  // T65_MCode L1217
  assign n4187 = n4111 ? 5'b01111 : n4185;
  // T65_MCode L1200
  always @*
    case (n4109)
      1'b1: n4188 = n4107;
      default: n4188 = n4187;
    endcase
  // T65_MCode L1098
  assign n4189 = {n4100, n4048, n4020};
  // T65_MCode L1098
  always @*
    case (n4189)
      3'b100: n4190 = n4098;
      3'b010: n4190 = n4046;
      3'b001: n4190 = n4018;
      default: n4190 = n4188;
    endcase
endmodule
