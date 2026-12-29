// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_ws_serial
  (input  ws_step,
   input  clk,
   input  ce,
   input  reset,
   input  serial_rx,
   output serial_tx,
   output active,
   output irq_serialsend,
   output irq_serialreceive,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rden,
   input  regbus_word,
   output [7:0] regbus_dout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire control_enable;
  wire control_highspeed;
  wire uart_test;
  wire [8:0] baud_reload;
  wire [8:0] baud_half_reload;
  wire [2:0] tx_state;
  wire [7:0] tx_shift;
  wire [2:0] tx_bit_index;
  wire [8:0] tx_baud_counter;
  wire tx_busy;
  wire tx_line;
  wire [1:0] rx_state;
  wire [7:0] rx_shift;
  wire [7:0] rx_data;
  wire [2:0] rx_bit_index;
  wire [8:0] rx_baud_counter;
  wire rx_full;
  wire rx_overrun;
  wire rx_meta;
  wire rx_sync;
  wire [63:0] ss_uart;
  wire [63:0] ss_uart_back;
  wire [8:0] n3022;
  wire [8:0] n3024;
  wire [8:0] n3027;
  wire [8:0] n3029;
  wire n3031;
  wire n3032;
  wire n3033;
  wire n3037;
  wire n3039;
  wire n3041;
  wire n3042;
  wire [2:0] n3043;
  wire [1:0] n3044;
  wire [2:0] n3046;
  wire [1:0] n3048;
  wire [2:0] n3049;
  wire [2:0] n3050;
  wire [2:0] n3051;
  wire [2:0] n3053;
  wire [1:0] n3054;
  wire [1:0] n3055;
  wire [7:0] n3056;
  wire [2:0] n3057;
  wire [2:0] n3059;
  wire n3060;
  wire n3061;
  wire [3:0] n3062;
  wire [3:0] n3064;
  wire n3075;
  wire n3076;
  wire n3077;
  wire n3078;
  wire n3079;
  wire n3080;
  wire [2:0] n3081;
  wire [2:0] n3082;
  wire [8:0] n3083;
  wire [7:0] n3084;
  wire [1:0] n3085;
  wire [2:0] n3086;
  wire [8:0] n3087;
  wire [7:0] n3088;
  wire [7:0] n3089;
  wire n3090;
  wire n3091;
  wire n3092;
  wire n3094;
  wire n3095;
  wire n3096;
  wire n3097;
  wire n3098;
  wire n3101;
  wire n3102;
  wire n3103;
  wire n3104;
  wire n3105;
  wire n3106;
  wire n3108;
  wire n3109;
  wire n3110;
  wire n3111;
  wire n3113;
  wire n3114;
  wire n3116;
  wire n3118;
  wire n3119;
  wire n3120;
  wire n3121;
  wire [2:0] n3123;
  wire [7:0] n3124;
  wire n3126;
  wire n3127;
  wire [2:0] n3130;
  wire n3132;
  wire n3134;
  wire [30:0] n3135;
  wire n3137;
  wire n3138;
  wire n3139;
  wire [8:0] n3141;
  wire [2:0] n3143;
  wire [2:0] n3145;
  wire [8:0] n3146;
  wire n3147;
  wire n3149;
  wire [30:0] n3150;
  wire n3152;
  wire [30:0] n3153;
  wire n3155;
  wire [2:0] n3157;
  wire [30:0] n3158;
  wire [31:0] n3159;
  wire [31:0] n3161;
  wire [2:0] n3162;
  wire n3165;
  wire [2:0] n3168;
  wire n3170;
  wire [8:0] n3172;
  wire n3173;
  wire [2:0] n3174;
  wire [2:0] n3175;
  wire [8:0] n3176;
  wire n3177;
  wire n3179;
  wire [30:0] n3180;
  wire n3182;
  wire [8:0] n3184;
  wire [2:0] n3186;
  wire [8:0] n3187;
  wire n3189;
  wire n3191;
  wire n3193;
  wire [4:0] n3194;
  reg [2:0] n3197;
  reg [2:0] n3198;
  reg [8:0] n3199;
  reg n3201;
  reg n3205;
  wire [2:0] n3206;
  wire [2:0] n3207;
  wire [8:0] n3208;
  wire n3209;
  wire n3211;
  wire n3212;
  wire [1:0] n3214;
  wire [8:0] n3215;
  wire n3217;
  wire [30:0] n3218;
  wire n3220;
  wire [1:0] n3223;
  wire [8:0] n3226;
  wire [8:0] n3228;
  wire [1:0] n3229;
  wire n3230;
  wire [2:0] n3231;
  wire [8:0] n3232;
  wire n3234;
  wire [30:0] n3235;
  wire n3237;
  wire n3240;
  wire [30:0] n3242;
  wire n3244;
  wire [2:0] n3246;
  wire [2:0] n3249;
  wire [8:0] n3251;
  wire n3252;
  wire [1:0] n3253;
  wire [7:0] n3254;
  wire [2:0] n3255;
  wire [8:0] n3256;
  wire n3258;
  wire [30:0] n3259;
  wire n3261;
  wire n3262;
  wire [7:0] n3263;
  wire n3265;
  wire n3270;
  wire [8:0] n3273;
  wire [1:0] n3275;
  wire n3276;
  wire [7:0] n3277;
  wire [8:0] n3278;
  wire n3279;
  wire n3280;
  wire n3281;
  wire n3282;
  wire n3284;
  wire [3:0] n3285;
  reg [1:0] n3287;
  reg [7:0] n3288;
  reg [7:0] n3289;
  reg [2:0] n3290;
  reg [8:0] n3291;
  reg n3292;
  reg n3293;
  wire [1:0] n3295;
  wire [7:0] n3296;
  wire [7:0] n3297;
  wire [2:0] n3298;
  wire [8:0] n3300;
  wire n3301;
  wire n3302;
  wire [2:0] n3303;
  wire [2:0] n3304;
  wire [8:0] n3305;
  wire n3306;
  wire n3307;
  wire [1:0] n3308;
  wire [7:0] n3309;
  wire [7:0] n3310;
  wire [2:0] n3311;
  wire [8:0] n3312;
  wire n3313;
  wire n3314;
  wire n3315;
  wire n3316;
  wire n3317;
  wire [2:0] n3318;
  wire [7:0] n3319;
  wire [2:0] n3320;
  wire [8:0] n3321;
  wire n3322;
  wire n3323;
  wire [1:0] n3324;
  wire [7:0] n3325;
  wire [7:0] n3326;
  wire [2:0] n3327;
  wire [8:0] n3328;
  wire n3329;
  wire n3330;
  wire n3331;
  wire n3332;
  wire [63:0] n3388;
  wire [7:0] n3389;
  wire n3390;
  reg n3391;
  wire n3392;
  reg n3393;
  wire n3394;
  reg n3395;
  wire [2:0] n3396;
  reg [2:0] n3397;
  wire [7:0] n3398;
  reg [7:0] n3399;
  wire [2:0] n3400;
  reg [2:0] n3401;
  wire [8:0] n3402;
  reg [8:0] n3403;
  wire n3404;
  reg n3405;
  wire n3406;
  reg n3407;
  wire [1:0] n3408;
  reg [1:0] n3409;
  wire [7:0] n3410;
  reg [7:0] n3411;
  wire [7:0] n3412;
  reg [7:0] n3413;
  wire [2:0] n3414;
  reg [2:0] n3415;
  wire [8:0] n3416;
  reg [8:0] n3417;
  wire n3418;
  reg n3419;
  wire n3420;
  reg n3421;
  wire n3422;
  reg n3423;
  wire n3424;
  reg n3425;
  wire n3426;
  wire n3427;
  wire n3428;
  wire n3429;
  wire n3430;
  wire n3431;
  wire n3432;
  wire n3433;
  wire n3434;
  wire n3435;
  wire n3436;
  wire n3437;
  wire n3438;
  wire n3439;
  wire n3440;
  wire n3441;
  wire n3442;
  wire n3443;
  wire n3444;
  wire n3445;
  wire n3446;
  wire n3447;
  wire n3448;
  wire n3449;
  wire n3450;
  wire n3451;
  wire n3452;
  wire n3453;
  wire n3454;
  wire n3455;
  wire n3456;
  wire n3457;
  wire n3458;
  wire n3459;
  wire n3460;
  wire [7:0] n3461;
  assign serial_tx = tx_line;
  assign active = control_enable;
  assign irq_serialsend = n3032;
  assign irq_serialreceive = n3033;
  assign regbus_dout = n3389;
  assign control_enable = n3391;
  assign control_highspeed = n3393;
  assign uart_test = n3395;
  assign baud_reload = n3022;
  assign baud_half_reload = n3027;
  assign tx_state = n3397;
  assign tx_shift = n3399;
  assign tx_bit_index = n3401;
  assign tx_baud_counter = n3403;
  assign tx_busy = n3405;
  assign tx_line = n3407;
  assign rx_state = n3409;
  assign rx_shift = n3411;
  assign rx_data = n3413;
  assign rx_bit_index = n3415;
  assign rx_baud_counter = n3417;
  assign rx_full = n3419;
  assign rx_overrun = n3421;
  assign rx_meta = n3423;
  assign rx_sync = n3425;
  assign ss_uart_back = n3388;
  assign n3022 = uart_test ? 9'b000001111 : n3024;
  assign n3024 = control_highspeed ? 9'b001001111 : 9'b100111111;
  assign n3027 = uart_test ? 9'b000000111 : n3029;
  assign n3029 = control_highspeed ? 9'b000100111 : 9'b010011111;
  assign n3031 = ~tx_busy;
  assign n3032 = control_enable & n3031;
  assign n3033 = control_enable & rx_full;
  assign n3037 = regbus_adr == 8'b10100011;
  assign n3039 = regbus_adr == 8'b10110001;
  assign n3041 = regbus_adr == 8'b10110011;
  assign n3042 = ~tx_busy;
  assign n3043 = {n3042, rx_overrun, rx_full};
  assign n3044 = {control_enable, control_highspeed};
  assign n3046 = n3041 ? n3043 : 3'b000;
  assign n3048 = n3041 ? n3044 : 2'b00;
  assign n3049 = rx_data[2:0];
  assign n3050 = n3039 ? n3049 : n3046;
  assign n3051 = rx_data[5:3];
  assign n3053 = n3039 ? n3051 : 3'b000;
  assign n3054 = rx_data[7:6];
  assign n3055 = n3039 ? n3054 : n3048;
  assign n3056 = {n3055, n3053, n3050};
  assign n3057 = n3056[2:0];
  assign n3059 = n3037 ? 3'b000 : n3057;
  assign n3060 = n3056[3];
  assign n3061 = n3037 ? uart_test : n3060;
  assign n3062 = n3056[7:4];
  assign n3064 = n3037 ? 4'b0000 : n3062;
  wsu_ereg_ss_15 iss_uart (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_uart_back),
    .bus_dout(ssbus_dout),
    .dout(ss_uart));
  assign n3075 = ss_uart[0];
  assign n3076 = ss_uart[1];
  assign n3077 = ss_uart[2];
  assign n3078 = ss_uart[3];
  assign n3079 = ss_uart[4];
  assign n3080 = ss_uart[5];
  assign n3081 = ss_uart[8:6];
  assign n3082 = ss_uart[11:9];
  assign n3083 = ss_uart[20:12];
  assign n3084 = ss_uart[28:21];
  assign n3085 = ss_uart[30:29];
  assign n3086 = ss_uart[33:31];
  assign n3087 = ss_uart[42:34];
  assign n3088 = ss_uart[50:43];
  assign n3089 = ss_uart[58:51];
  assign n3090 = ss_uart[59];
  assign n3091 = ss_uart[60];
  assign n3092 = ss_uart[61];
  assign n3094 = regbus_adr == 8'b10110011;
  assign n3095 = n3094 & regbus_wren;
  assign n3096 = regbus_din[7];
  assign n3097 = regbus_din[6];
  assign n3098 = regbus_din[5];
  assign n3101 = n3095 ? n3096 : control_enable;
  assign n3102 = n3095 ? n3097 : control_highspeed;
  assign n3103 = n3098 & n3095;
  assign n3104 = n3103 ? 1'b0 : rx_overrun;
  assign n3105 = ~regbus_word;
  assign n3106 = n3105 & regbus_wren;
  assign n3108 = regbus_adr == 8'b10100011;
  assign n3109 = n3108 & n3106;
  assign n3110 = regbus_din[3];
  assign n3111 = n3109 ? n3110 : uart_test;
  assign n3113 = regbus_adr == 8'b10110001;
  assign n3114 = n3113 & regbus_rden;
  assign n3116 = n3114 ? 1'b0 : rx_full;
  assign n3118 = regbus_adr == 8'b10110001;
  assign n3119 = n3118 & regbus_wren;
  assign n3120 = ~tx_busy;
  assign n3121 = n3120 & n3119;
  assign n3123 = n3121 ? 3'b001 : tx_state;
  assign n3124 = n3121 ? regbus_din : tx_shift;
  assign n3126 = n3121 ? 1'b1 : tx_busy;
  assign n3127 = ~control_enable;
  assign n3130 = tx_busy ? 3'b001 : 3'b000;
  assign n3132 = tx_state == 3'b000;
  assign n3134 = tx_state == 3'b001;
  assign n3135 = {22'b0, tx_baud_counter};  // uext
  assign n3137 = n3135 == 31'b0000000000000000000000000000000;
  assign n3138 = tx_shift[0];
  assign n3139 = ~n3138;
  assign n3141 = tx_baud_counter - 9'b000000001;
  assign n3143 = n3137 ? 3'b011 : n3123;
  assign n3145 = n3137 ? 3'b000 : tx_bit_index;
  assign n3146 = n3137 ? baud_reload : n3141;
  assign n3147 = n3137 ? n3139 : tx_line;
  assign n3149 = tx_state == 3'b010;
  assign n3150 = {22'b0, tx_baud_counter};  // uext
  assign n3152 = n3150 == 31'b0000000000000000000000000000000;
  assign n3153 = {28'b0, tx_bit_index};  // uext
  assign n3155 = n3153 == 31'b0000000000000000000000000000111;
  assign n3157 = tx_bit_index + 3'b001;
  assign n3158 = {28'b0, tx_bit_index};  // uext
  assign n3159 = {1'b0, n3158};  // uext
  assign n3161 = n3159 + 32'b00000000000000000000000000000001;
  assign n3162 = n3161[2:0];  // trunc
  assign n3165 = ~n3426;
  assign n3168 = n3155 ? tx_bit_index : n3157;
  assign n3170 = n3155 ? 1'b0 : n3165;
  assign n3172 = tx_baud_counter - 9'b000000001;
  assign n3173 = n3155 & n3152;
  assign n3174 = n3173 ? 3'b100 : n3123;
  assign n3175 = n3152 ? n3168 : tx_bit_index;
  assign n3176 = n3152 ? baud_reload : n3172;
  assign n3177 = n3152 ? n3170 : tx_line;
  assign n3179 = tx_state == 3'b011;
  assign n3180 = {22'b0, tx_baud_counter};  // uext
  assign n3182 = n3180 == 31'b0000000000000000000000000000000;
  assign n3184 = tx_baud_counter - 9'b000000001;
  assign n3186 = n3182 ? 3'b000 : n3123;
  assign n3187 = n3182 ? tx_baud_counter : n3184;
  assign n3189 = n3182 ? 1'b0 : n3126;
  assign n3191 = n3182 ? 1'b0 : tx_line;
  assign n3193 = tx_state == 3'b100;
  assign n3194 = {n3193, n3179, n3149, n3134, n3132};
  always @*
    case (n3194)
      5'b10000: n3197 = n3186;
      5'b01000: n3197 = n3174;
      5'b00100: n3197 = n3143;
      5'b00010: n3197 = 3'b010;
      5'b00001: n3197 = n3123;
      default: n3197 = 3'b000;
    endcase
  always @*
    case (n3194)
      5'b10000: n3198 = tx_bit_index;
      5'b01000: n3198 = n3175;
      5'b00100: n3198 = n3145;
      5'b00010: n3198 = tx_bit_index;
      5'b00001: n3198 = tx_bit_index;
      default: n3198 = tx_bit_index;
    endcase
  always @*
    case (n3194)
      5'b10000: n3199 = n3187;
      5'b01000: n3199 = n3176;
      5'b00100: n3199 = n3146;
      5'b00010: n3199 = baud_reload;
      5'b00001: n3199 = tx_baud_counter;
      default: n3199 = tx_baud_counter;
    endcase
  always @*
    case (n3194)
      5'b10000: n3201 = n3189;
      5'b01000: n3201 = n3126;
      5'b00100: n3201 = n3126;
      5'b00010: n3201 = n3126;
      5'b00001: n3201 = n3126;
      default: n3201 = 1'b0;
    endcase
  always @*
    case (n3194)
      5'b10000: n3205 = n3191;
      5'b01000: n3205 = n3177;
      5'b00100: n3205 = n3147;
      5'b00010: n3205 = 1'b1;
      5'b00001: n3205 = 1'b0;
      default: n3205 = 1'b0;
    endcase
  assign n3206 = n3127 ? n3130 : n3197;
  assign n3207 = n3127 ? tx_bit_index : n3198;
  assign n3208 = n3127 ? tx_baud_counter : n3199;
  assign n3209 = n3127 ? n3126 : n3201;
  assign n3211 = n3127 ? 1'b0 : n3205;
  assign n3212 = ~control_enable;
  assign n3214 = rx_sync ? 2'b01 : rx_state;
  assign n3215 = rx_sync ? baud_half_reload : rx_baud_counter;
  assign n3217 = rx_state == 2'b00;
  assign n3218 = {22'b0, rx_baud_counter};  // uext
  assign n3220 = n3218 == 31'b0000000000000000000000000000000;
  assign n3223 = rx_sync ? 2'b10 : 2'b00;
  assign n3226 = rx_sync ? baud_reload : rx_baud_counter;
  assign n3228 = rx_baud_counter - 9'b000000001;
  assign n3229 = n3220 ? n3223 : rx_state;
  assign n3230 = rx_sync & n3220;
  assign n3231 = n3230 ? 3'b000 : rx_bit_index;
  assign n3232 = n3220 ? n3226 : n3228;
  assign n3234 = rx_state == 2'b01;
  assign n3235 = {22'b0, rx_baud_counter};  // uext
  assign n3237 = n3235 == 31'b0000000000000000000000000000000;
  assign n3240 = ~rx_sync;
  assign n3242 = {28'b0, rx_bit_index};  // uext
  assign n3244 = n3242 == 31'b0000000000000000000000000000111;
  assign n3246 = rx_bit_index + 3'b001;
  assign n3249 = n3244 ? rx_bit_index : n3246;
  assign n3251 = rx_baud_counter - 9'b000000001;
  assign n3252 = n3244 & n3237;
  assign n3253 = n3252 ? 2'b11 : rx_state;
  assign n3254 = n3237 ? n3461 : rx_shift;
  assign n3255 = n3237 ? n3249 : rx_bit_index;
  assign n3256 = n3237 ? baud_reload : n3251;
  assign n3258 = rx_state == 2'b10;
  assign n3259 = {22'b0, rx_baud_counter};  // uext
  assign n3261 = n3259 == 31'b0000000000000000000000000000000;
  assign n3262 = ~rx_sync;
  assign n3263 = rx_full ? rx_data : rx_shift;
  assign n3265 = rx_full ? n3116 : 1'b1;
  assign n3270 = rx_full & n3262;
  assign n3273 = rx_baud_counter - 9'b000000001;
  assign n3275 = n3261 ? 2'b00 : rx_state;
  assign n3276 = n3262 & n3261;
  assign n3277 = n3276 ? n3263 : rx_data;
  assign n3278 = n3261 ? rx_baud_counter : n3273;
  assign n3279 = n3262 & n3261;
  assign n3280 = n3279 ? n3265 : n3116;
  assign n3281 = n3270 & n3261;
  assign n3282 = n3281 ? 1'b1 : n3104;
  assign n3284 = rx_state == 2'b11;
  assign n3285 = {n3284, n3258, n3234, n3217};
  always @*
    case (n3285)
      4'b1000: n3287 = n3275;
      4'b0100: n3287 = n3253;
      4'b0010: n3287 = n3229;
      4'b0001: n3287 = n3214;
      default: n3287 = 2'b00;
    endcase
  always @*
    case (n3285)
      4'b1000: n3288 = rx_shift;
      4'b0100: n3288 = n3254;
      4'b0010: n3288 = rx_shift;
      4'b0001: n3288 = rx_shift;
      default: n3288 = rx_shift;
    endcase
  always @*
    case (n3285)
      4'b1000: n3289 = n3277;
      4'b0100: n3289 = rx_data;
      4'b0010: n3289 = rx_data;
      4'b0001: n3289 = rx_data;
      default: n3289 = rx_data;
    endcase
  always @*
    case (n3285)
      4'b1000: n3290 = rx_bit_index;
      4'b0100: n3290 = n3255;
      4'b0010: n3290 = n3231;
      4'b0001: n3290 = rx_bit_index;
      default: n3290 = rx_bit_index;
    endcase
  always @*
    case (n3285)
      4'b1000: n3291 = n3278;
      4'b0100: n3291 = n3256;
      4'b0010: n3291 = n3232;
      4'b0001: n3291 = n3215;
      default: n3291 = rx_baud_counter;
    endcase
  always @*
    case (n3285)
      4'b1000: n3292 = n3280;
      4'b0100: n3292 = n3116;
      4'b0010: n3292 = n3116;
      4'b0001: n3292 = n3116;
      default: n3292 = n3116;
    endcase
  always @*
    case (n3285)
      4'b1000: n3293 = n3282;
      4'b0100: n3293 = n3104;
      4'b0010: n3293 = n3104;
      4'b0001: n3293 = n3104;
      default: n3293 = n3104;
    endcase
  assign n3295 = n3212 ? 2'b00 : n3287;
  assign n3296 = n3212 ? rx_shift : n3288;
  assign n3297 = n3212 ? rx_data : n3289;
  assign n3298 = n3212 ? rx_bit_index : n3290;
  assign n3300 = n3212 ? 9'b000000000 : n3291;
  assign n3301 = n3212 ? n3116 : n3292;
  assign n3302 = n3212 ? n3104 : n3293;
  assign n3303 = ce ? n3206 : n3123;
  assign n3304 = ce ? n3207 : tx_bit_index;
  assign n3305 = ce ? n3208 : tx_baud_counter;
  assign n3306 = ce ? n3209 : n3126;
  assign n3307 = ce ? n3211 : tx_line;
  assign n3308 = ce ? n3295 : rx_state;
  assign n3309 = ce ? n3296 : rx_shift;
  assign n3310 = ce ? n3297 : rx_data;
  assign n3311 = ce ? n3298 : rx_bit_index;
  assign n3312 = ce ? n3300 : rx_baud_counter;
  assign n3313 = ce ? n3301 : n3116;
  assign n3314 = ce ? n3302 : n3104;
  assign n3315 = reset ? n3075 : n3101;
  assign n3316 = reset ? n3076 : n3102;
  assign n3317 = reset ? n3092 : n3111;
  assign n3318 = reset ? n3081 : n3303;
  assign n3319 = reset ? n3084 : n3124;
  assign n3320 = reset ? n3082 : n3304;
  assign n3321 = reset ? n3083 : n3305;
  assign n3322 = reset ? n3079 : n3306;
  assign n3323 = reset ? n3080 : n3307;
  assign n3324 = reset ? n3085 : n3308;
  assign n3325 = reset ? n3088 : n3309;
  assign n3326 = reset ? n3089 : n3310;
  assign n3327 = reset ? n3086 : n3311;
  assign n3328 = reset ? n3087 : n3312;
  assign n3329 = reset ? n3077 : n3313;
  assign n3330 = reset ? n3078 : n3314;
  assign n3331 = reset ? n3090 : serial_rx;
  assign n3332 = reset ? n3091 : rx_meta;
  assign n3388 = {2'b00, uart_test, rx_sync, rx_meta, rx_data, rx_shift, rx_baud_counter, rx_bit_index, rx_state, tx_shift, tx_baud_counter, tx_bit_index, tx_state, tx_line, tx_busy, rx_overrun, rx_full, control_highspeed, control_enable};
  assign n3389 = {n3064, n3061, n3059};
  assign n3390 = ws_step ? n3315 : control_enable;
  always @(posedge clk)
    n3391 <= n3390;
  initial
    n3391 = 1'b0;
  assign n3392 = ws_step ? n3316 : control_highspeed;
  always @(posedge clk)
    n3393 <= n3392;
  initial
    n3393 = 1'b0;
  assign n3394 = ws_step ? n3317 : uart_test;
  always @(posedge clk)
    n3395 <= n3394;
  initial
    n3395 = 1'b0;
  assign n3396 = ws_step ? n3318 : tx_state;
  always @(posedge clk)
    n3397 <= n3396;
  initial
    n3397 = 3'b000;
  assign n3398 = ws_step ? n3319 : tx_shift;
  always @(posedge clk)
    n3399 <= n3398;
  initial
    n3399 = 8'b00000000;
  assign n3400 = ws_step ? n3320 : tx_bit_index;
  always @(posedge clk)
    n3401 <= n3400;
  initial
    n3401 = 3'b000;
  assign n3402 = ws_step ? n3321 : tx_baud_counter;
  always @(posedge clk)
    n3403 <= n3402;
  initial
    n3403 = 9'b000000000;
  assign n3404 = ws_step ? n3322 : tx_busy;
  always @(posedge clk)
    n3405 <= n3404;
  initial
    n3405 = 1'b0;
  assign n3406 = ws_step ? n3323 : tx_line;
  always @(posedge clk)
    n3407 <= n3406;
  initial
    n3407 = 1'b0;
  assign n3408 = ws_step ? n3324 : rx_state;
  always @(posedge clk)
    n3409 <= n3408;
  initial
    n3409 = 2'b00;
  assign n3410 = ws_step ? n3325 : rx_shift;
  always @(posedge clk)
    n3411 <= n3410;
  initial
    n3411 = 8'b00000000;
  assign n3412 = ws_step ? n3326 : rx_data;
  always @(posedge clk)
    n3413 <= n3412;
  initial
    n3413 = 8'b00000000;
  assign n3414 = ws_step ? n3327 : rx_bit_index;
  always @(posedge clk)
    n3415 <= n3414;
  initial
    n3415 = 3'b000;
  assign n3416 = ws_step ? n3328 : rx_baud_counter;
  always @(posedge clk)
    n3417 <= n3416;
  initial
    n3417 = 9'b000000000;
  assign n3418 = ws_step ? n3329 : rx_full;
  always @(posedge clk)
    n3419 <= n3418;
  initial
    n3419 = 1'b0;
  assign n3420 = ws_step ? n3330 : rx_overrun;
  always @(posedge clk)
    n3421 <= n3420;
  initial
    n3421 = 1'b0;
  assign n3422 = ws_step ? n3331 : rx_meta;
  always @(posedge clk)
    n3423 <= n3422;
  initial
    n3423 = 1'b0;
  assign n3424 = ws_step ? n3332 : rx_sync;
  always @(posedge clk)
    n3425 <= n3424;
  initial
    n3425 = 1'b0;
  assign n3426 = tx_shift[n3162 * 1 +: 1]; //(Bmux)
  assign n3427 = rx_bit_index[2];
  assign n3428 = ~n3427;
  assign n3429 = rx_bit_index[1];
  assign n3430 = ~n3429;
  assign n3431 = n3428 & n3430;
  assign n3432 = n3428 & n3429;
  assign n3433 = n3427 & n3430;
  assign n3434 = n3427 & n3429;
  assign n3435 = rx_bit_index[0];
  assign n3436 = ~n3435;
  assign n3437 = n3431 & n3436;
  assign n3438 = n3431 & n3435;
  assign n3439 = n3432 & n3436;
  assign n3440 = n3432 & n3435;
  assign n3441 = n3433 & n3436;
  assign n3442 = n3433 & n3435;
  assign n3443 = n3434 & n3436;
  assign n3444 = n3434 & n3435;
  assign n3445 = rx_shift[0];
  assign n3446 = n3437 ? n3240 : n3445;
  assign n3447 = rx_shift[1];
  assign n3448 = n3438 ? n3240 : n3447;
  assign n3449 = rx_shift[2];
  assign n3450 = n3439 ? n3240 : n3449;
  assign n3451 = rx_shift[3];
  assign n3452 = n3440 ? n3240 : n3451;
  assign n3453 = rx_shift[4];
  assign n3454 = n3441 ? n3240 : n3453;
  assign n3455 = rx_shift[5];
  assign n3456 = n3442 ? n3240 : n3455;
  assign n3457 = rx_shift[6];
  assign n3458 = n3443 ? n3240 : n3457;
  assign n3459 = rx_shift[7];
  assign n3460 = n3444 ? n3240 : n3459;
  assign n3461 = {n3460, n3458, n3456, n3454, n3452, n3450, n3448, n3446};
endmodule
