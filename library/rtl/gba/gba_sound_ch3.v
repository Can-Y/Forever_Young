`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_sound_ch3_Barch
  (input  clk100,
   input  reset,
   input  gb_on,
   input  ch_on_ss,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  new_cycles_valid,
   output [15:0] sound_out,
   output sound_on);
  wire [101:0] esc_n37336_o ;
  wire [31:0] n37337;
  wire [31:0] n37338;
  wire [27:0] n37339;
  wire n37340;
  wire n37341;
  wire n37342;
  wire [1:0] n37343;
  wire [3:0] n37344;
  wire n37345;
  wire reg_sound3cnt_l_wave_ram_dimension;
  wire reg_sound3cnt_l_wave_ram_bank_number;
  wire reg_sound3cnt_l_sound_channel_3_off;
  wire [7:0] reg_sound3cnt_h_sound_length;
  wire [1:0] reg_sound3cnt_h_sound_volume;
  wire reg_sound3cnt_h_force_volume;
  wire [10:0] reg_sound3cnt_x_sample_rate;
  wire reg_sound3cnt_x_length_flag;
  wire reg_sound3cnt_x_initial;
  wire [31:0] reg_wave_ram;
  wire [31:0] reg_wave_ram2;
  wire [31:0] reg_wave_ram3;
  wire [31:0] reg_wave_ram4;
  wire sound3cnt_l_wave_ram_bank_number_written;
  wire sound3cnt_l_sound_channel_3_off_written;
  wire sound3cnt_h_sound_length_written;
  wire sound3cnt_h_sound_volume_written;
  wire sound3cnt_x_sample_rate_written;
  wire waveram_written;
  wire waveram_written2;
  wire waveram_written3;
  wire waveram_written4;
  wire [255:0] waveram;
  wire bank_access;
  wire bank_play;
  wire choutput_on;
  wire [4:0] wavetable_ptr;
  wire [4:0] wave_vol;
  wire [8:0] length_left;
  wire [1:0] volume_shift;
  wire [4:0] wave_vol_shifted;
  wire [11:0] freq_divider;
  wire [11:0] freq_check;
  wire length_on;
  wire ch_on;
  wire [11:0] freq_cnt;
  wire [7:0] soundcycles_freq;
  wire [16:0] soundcycles_length;
  wire esc_ireg_sound3cnt_l_wave_ram_dimension_dout ;
  wire esc_ireg_sound3cnt_l_wave_ram_dimension_written ;
  wire [3:0] esc_ireg_sound3cnt_l_wave_ram_dimension_bena ;
  wire [101:0] n37377;
  wire esc_ireg_sound3cnt_l_wave_ram_bank_number_dout ;
  wire [3:0] esc_ireg_sound3cnt_l_wave_ram_bank_number_bena ;
  wire [101:0] n37380;
  wire esc_ireg_sound3cnt_l_sound_channel_3_off_dout ;
  wire [3:0] esc_ireg_sound3cnt_l_sound_channel_3_off_bena ;
  wire [101:0] n37384;
  wire [7:0] esc_ireg_sound3cnt_h_sound_length_dout ;
  wire [3:0] esc_ireg_sound3cnt_h_sound_length_bena ;
  wire [101:0] n37388;
  localparam [7:0] n37390 = 8'b00000000;
  wire [1:0] esc_ireg_sound3cnt_h_sound_volume_dout ;
  wire [3:0] esc_ireg_sound3cnt_h_sound_volume_bena ;
  wire [101:0] n37393;
  wire esc_ireg_sound3cnt_h_force_volume_dout ;
  wire esc_ireg_sound3cnt_h_force_volume_written ;
  wire [3:0] esc_ireg_sound3cnt_h_force_volume_bena ;
  wire [101:0] n37397;
  wire [10:0] esc_ireg_sound3cnt_x_sample_rate_dout ;
  wire [3:0] esc_ireg_sound3cnt_x_sample_rate_bena ;
  wire [101:0] n37400;
  localparam [10:0] n37402 = 11'b00000000000;
  wire esc_ireg_sound3cnt_x_length_flag_dout ;
  wire esc_ireg_sound3cnt_x_length_flag_written ;
  wire [3:0] esc_ireg_sound3cnt_x_length_flag_bena ;
  wire [101:0] n37405;
  wire esc_ireg_sound3cnt_x_initial_dout ;
  wire esc_ireg_sound3cnt_x_initial_written ;
  wire [3:0] esc_ireg_sound3cnt_x_initial_bena ;
  wire [101:0] n37408;
  localparam n37410 = 1'b0;
  wire [15:0] esc_ireg_sound3cnt_xhighzero_dout ;
  wire esc_ireg_sound3cnt_xhighzero_written ;
  wire [3:0] esc_ireg_sound3cnt_xhighzero_bena ;
  wire [101:0] n37412;
  localparam [15:0] n37414 = 16'b0000000000000000;
  wire [31:0] esc_ireg_wave_ram_dout ;
  wire [3:0] esc_ireg_wave_ram_bena ;
  wire [101:0] n37415;
  wire [31:0] esc_ireg_wave_ram2_dout ;
  wire [3:0] esc_ireg_wave_ram2_bena ;
  wire [101:0] n37419;
  wire [31:0] esc_ireg_wave_ram3_dout ;
  wire [3:0] esc_ireg_wave_ram3_bena ;
  wire [101:0] n37423;
  wire [31:0] esc_ireg_wave_ram4_dout ;
  wire [3:0] esc_ireg_wave_ram4_bena ;
  wire [101:0] n37427;
  wire [31:0] n37431;
  wire [31:0] n37433;
  wire n37434;
  wire n37439;
  wire [3:0] n37441;
  wire n37444;
  wire [3:0] n37446;
  wire n37449;
  wire [3:0] n37451;
  wire n37454;
  wire [3:0] n37456;
  wire n37459;
  wire [3:0] n37461;
  wire n37464;
  wire [3:0] n37466;
  wire n37469;
  wire [3:0] n37471;
  wire n37474;
  wire [3:0] n37476;
  wire n37480;
  wire [3:0] n37482;
  wire n37485;
  wire [3:0] n37487;
  wire n37490;
  wire [3:0] n37492;
  wire n37495;
  wire [3:0] n37497;
  wire n37500;
  wire [3:0] n37502;
  wire n37505;
  wire [3:0] n37507;
  wire n37510;
  wire [3:0] n37512;
  wire n37515;
  wire [3:0] n37517;
  wire n37521;
  wire [3:0] n37523;
  wire n37526;
  wire [3:0] n37528;
  wire n37531;
  wire [3:0] n37533;
  wire n37536;
  wire [3:0] n37538;
  wire n37541;
  wire [3:0] n37543;
  wire n37546;
  wire [3:0] n37548;
  wire n37551;
  wire [3:0] n37553;
  wire n37556;
  wire [3:0] n37558;
  wire n37562;
  wire [3:0] n37564;
  wire n37567;
  wire [3:0] n37569;
  wire n37572;
  wire [3:0] n37574;
  wire n37577;
  wire [3:0] n37579;
  wire n37582;
  wire [3:0] n37584;
  wire n37587;
  wire [3:0] n37589;
  wire n37592;
  wire [3:0] n37594;
  wire n37597;
  wire [3:0] n37599;
  wire n37602;
  wire n37603;
  wire [8:0] n37605;
  wire [8:0] n37606;
  wire [8:0] n37607;
  wire [1:0] n37609;
  wire [11:0] n37611;
  wire n37613;
  wire n37614;
  wire [4:0] n37616;
  wire n37617;
  wire [11:0] n37619;
  wire n37620;
  wire [11:0] n37621;
  wire n37622;
  wire n37623;
  wire n37624;
  wire n37626;
  wire [7:0] n37628;
  wire [16:0] n37630;
  wire [7:0] n37631;
  wire [16:0] n37632;
  wire n37633;
  wire n37635;
  wire n37636;
  wire [11:0] n37638;
  wire [7:0] n37640;
  wire [11:0] n37641;
  wire [7:0] n37642;
  wire [11:0] n37644;
  wire n37645;
  wire [11:0] n37646;
  wire [4:0] n37648;
  wire n37650;
  wire n37652;
  wire n37653;
  wire n37654;
  wire n37655;
  wire [31:0] n37656;
  wire [31:0] n37658;
  wire n37659;
  wire n37660;
  wire n37661;
  wire [4:0] n37662;
  wire [11:0] n37663;
  wire n37664;
  wire n37666;
  wire n37667;
  wire [16:0] n37669;
  wire n37671;
  wire n37672;
  wire [8:0] n37674;
  wire n37676;
  wire n37678;
  wire [8:0] n37679;
  wire n37680;
  wire n37681;
  wire n37682;
  wire [16:0] n37683;
  wire n37685;
  wire [4:0] n37689;
  wire [30:0] n37693;
  wire [31:0] n37694;
  wire [31:0] n37696;
  wire [31:0] n37698;
  wire [4:0] n37699;
  wire n37701;
  wire [31:0] n37702;
  wire [31:0] n37704;
  wire [31:0] n37706;
  wire [4:0] n37707;
  wire n37709;
  wire n37711;
  wire [31:0] n37712;
  wire [31:0] n37714;
  wire [4:0] n37715;
  wire n37717;
  wire [31:0] n37718;
  wire [31:0] n37720;
  wire [4:0] n37721;
  wire n37723;
  wire [3:0] n37724;
  reg [4:0] n37726;
  wire [4:0] n37727;
  wire [15:0] n37729;
  wire [15:0] n37731;
  wire n37734;
  wire [15:0] n37736;
  wire n37738;
  wire n37739;
  wire n37740;
  wire [4:0] n37741;
  wire n37742;
  wire [4:0] n37743;
  wire [11:0] n37744;
  wire n37745;
  wire [11:0] n37746;
  wire [7:0] n37747;
  wire [16:0] n37748;
  wire [15:0] n37750;
  wire n37751;
  wire n37752;
  wire n37753;
  wire [4:0] n37754;
  wire [4:0] n37755;
  wire [8:0] n37756;
  wire [1:0] n37757;
  wire [4:0] n37758;
  wire [11:0] n37759;
  wire [11:0] n37760;
  wire n37761;
  wire n37762;
  wire [11:0] n37763;
  wire [7:0] n37764;
  wire [16:0] n37765;
  wire [15:0] n37767;
  wire n37769;
  wire n37771;
  wire n37773;
  wire [4:0] n37775;
  wire [4:0] n37777;
  wire [8:0] n37779;
  wire [1:0] n37781;
  wire [4:0] n37783;
  wire [11:0] n37785;
  wire [11:0] n37787;
  wire n37789;
  wire n37791;
  wire [11:0] n37793;
  wire [7:0] n37795;
  wire [16:0] n37797;
  wire [101:0] n37816;
  wire [101:0] n37817;
  wire [101:0] n37818;
  wire [101:0] n37819;
  wire [101:0] n37820;
  wire [101:0] n37821;
  wire [101:0] n37822;
  wire [101:0] n37823;
  wire [101:0] n37824;
  wire [101:0] n37825;
  wire [101:0] n37826;
  wire [101:0] n37827;
  wire [101:0] n37828;
  reg [15:0] n37829;
  reg n37830;
  reg [255:0] n37863;
  reg n37864;
  reg n37865;
  reg [4:0] n37866;
  reg [4:0] n37867;
  reg [8:0] n37868;
  reg [1:0] n37869;
  reg [4:0] n37870;
  reg [11:0] n37871;
  reg [11:0] n37872;
  reg n37873;
  reg n37874;
  reg [11:0] n37875;
  reg [7:0] n37876;
  reg [16:0] n37877;
  wire [5:0] n37878;
  wire [3:0] n37879;
  wire n37880;
  wire n37881;
  wire [3:0] n37882;
  wire n37883;
  wire [3:0] n37884;
  wire [123:0] n37885;
  wire [3:0] n37886;
  wire n37887;
  wire [3:0] n37888;
  wire [123:0] n37889;
  wire [255:0] n37890;
  wire n37891;
  wire n37892;
  wire [3:0] n37893;
  wire [3:0] n37894;
  wire n37895;
  wire [3:0] n37896;
  wire [123:0] n37897;
  wire [3:0] n37898;
  wire n37899;
  wire [3:0] n37900;
  wire [119:0] n37901;
  wire [255:0] n37902;
  wire n37903;
  wire n37904;
  wire [7:0] n37905;
  wire [3:0] n37906;
  wire n37907;
  wire [3:0] n37908;
  wire [123:0] n37909;
  wire [3:0] n37910;
  wire n37911;
  wire [3:0] n37912;
  wire [115:0] n37913;
  wire [255:0] n37914;
  wire n37915;
  wire n37916;
  wire [11:0] n37917;
  wire [3:0] n37918;
  wire n37919;
  wire [3:0] n37920;
  wire [123:0] n37921;
  wire [3:0] n37922;
  wire n37923;
  wire [3:0] n37924;
  wire [111:0] n37925;
  wire [255:0] n37926;
  wire n37927;
  wire n37928;
  wire [15:0] n37929;
  wire [3:0] n37930;
  wire n37931;
  wire [3:0] n37932;
  wire [123:0] n37933;
  wire [3:0] n37934;
  wire n37935;
  wire [3:0] n37936;
  wire [107:0] n37937;
  wire [255:0] n37938;
  wire n37939;
  wire n37940;
  wire [19:0] n37941;
  wire [3:0] n37942;
  wire n37943;
  wire [3:0] n37944;
  wire [123:0] n37945;
  wire [3:0] n37946;
  wire n37947;
  wire [3:0] n37948;
  wire [103:0] n37949;
  wire [255:0] n37950;
  wire n37951;
  wire n37952;
  wire [23:0] n37953;
  wire [3:0] n37954;
  wire n37955;
  wire [3:0] n37956;
  wire [123:0] n37957;
  wire [3:0] n37958;
  wire n37959;
  wire [3:0] n37960;
  wire [99:0] n37961;
  wire [255:0] n37962;
  wire n37963;
  wire n37964;
  wire [27:0] n37965;
  wire [3:0] n37966;
  wire n37967;
  wire [3:0] n37968;
  wire [123:0] n37969;
  wire [3:0] n37970;
  wire n37971;
  wire [3:0] n37972;
  wire [95:0] n37973;
  wire [255:0] n37974;
  wire n37975;
  wire n37976;
  wire [31:0] n37977;
  wire [3:0] n37978;
  wire n37979;
  wire [3:0] n37980;
  wire [123:0] n37981;
  wire [3:0] n37982;
  wire n37983;
  wire [3:0] n37984;
  wire [91:0] n37985;
  wire [255:0] n37986;
  wire n37987;
  wire n37988;
  wire [35:0] n37989;
  wire [3:0] n37990;
  wire n37991;
  wire [3:0] n37992;
  wire [123:0] n37993;
  wire [3:0] n37994;
  wire n37995;
  wire [3:0] n37996;
  wire [87:0] n37997;
  wire [255:0] n37998;
  wire n37999;
  wire n38000;
  wire [39:0] n38001;
  wire [3:0] n38002;
  wire n38003;
  wire [3:0] n38004;
  wire [123:0] n38005;
  wire [3:0] n38006;
  wire n38007;
  wire [3:0] n38008;
  wire [83:0] n38009;
  wire [255:0] n38010;
  wire n38011;
  wire n38012;
  wire [43:0] n38013;
  wire [3:0] n38014;
  wire n38015;
  wire [3:0] n38016;
  wire [123:0] n38017;
  wire [3:0] n38018;
  wire n38019;
  wire [3:0] n38020;
  wire [79:0] n38021;
  wire [255:0] n38022;
  wire n38023;
  wire n38024;
  wire [47:0] n38025;
  wire [3:0] n38026;
  wire n38027;
  wire [3:0] n38028;
  wire [123:0] n38029;
  wire [3:0] n38030;
  wire n38031;
  wire [3:0] n38032;
  wire [75:0] n38033;
  wire [255:0] n38034;
  wire n38035;
  wire n38036;
  wire [51:0] n38037;
  wire [3:0] n38038;
  wire n38039;
  wire [3:0] n38040;
  wire [123:0] n38041;
  wire [3:0] n38042;
  wire n38043;
  wire [3:0] n38044;
  wire [71:0] n38045;
  wire [255:0] n38046;
  wire n38047;
  wire n38048;
  wire [55:0] n38049;
  wire [3:0] n38050;
  wire n38051;
  wire [3:0] n38052;
  wire [123:0] n38053;
  wire [3:0] n38054;
  wire n38055;
  wire [3:0] n38056;
  wire [67:0] n38057;
  wire [255:0] n38058;
  wire n38059;
  wire n38060;
  wire [59:0] n38061;
  wire [3:0] n38062;
  wire n38063;
  wire [3:0] n38064;
  wire [123:0] n38065;
  wire [3:0] n38066;
  wire n38067;
  wire [3:0] n38068;
  wire [63:0] n38069;
  wire [255:0] n38070;
  wire n38071;
  wire n38072;
  wire [63:0] n38073;
  wire [3:0] n38074;
  wire n38075;
  wire [3:0] n38076;
  wire [123:0] n38077;
  wire [3:0] n38078;
  wire n38079;
  wire [3:0] n38080;
  wire [59:0] n38081;
  wire [255:0] n38082;
  wire n38083;
  wire n38084;
  wire [67:0] n38085;
  wire [3:0] n38086;
  wire n38087;
  wire [3:0] n38088;
  wire [123:0] n38089;
  wire [3:0] n38090;
  wire n38091;
  wire [3:0] n38092;
  wire [55:0] n38093;
  wire [255:0] n38094;
  wire n38095;
  wire n38096;
  wire [71:0] n38097;
  wire [3:0] n38098;
  wire n38099;
  wire [3:0] n38100;
  wire [123:0] n38101;
  wire [3:0] n38102;
  wire n38103;
  wire [3:0] n38104;
  wire [51:0] n38105;
  wire [255:0] n38106;
  wire n38107;
  wire n38108;
  wire [75:0] n38109;
  wire [3:0] n38110;
  wire n38111;
  wire [3:0] n38112;
  wire [123:0] n38113;
  wire [3:0] n38114;
  wire n38115;
  wire [3:0] n38116;
  wire [47:0] n38117;
  wire [255:0] n38118;
  wire n38119;
  wire n38120;
  wire [79:0] n38121;
  wire [3:0] n38122;
  wire n38123;
  wire [3:0] n38124;
  wire [123:0] n38125;
  wire [3:0] n38126;
  wire n38127;
  wire [3:0] n38128;
  wire [43:0] n38129;
  wire [255:0] n38130;
  wire n38131;
  wire n38132;
  wire [83:0] n38133;
  wire [3:0] n38134;
  wire n38135;
  wire [3:0] n38136;
  wire [123:0] n38137;
  wire [3:0] n38138;
  wire n38139;
  wire [3:0] n38140;
  wire [39:0] n38141;
  wire [255:0] n38142;
  wire n38143;
  wire n38144;
  wire [87:0] n38145;
  wire [3:0] n38146;
  wire n38147;
  wire [3:0] n38148;
  wire [123:0] n38149;
  wire [3:0] n38150;
  wire n38151;
  wire [3:0] n38152;
  wire [35:0] n38153;
  wire [255:0] n38154;
  wire n38155;
  wire n38156;
  wire [91:0] n38157;
  wire [3:0] n38158;
  wire n38159;
  wire [3:0] n38160;
  wire [123:0] n38161;
  wire [3:0] n38162;
  wire n38163;
  wire [3:0] n38164;
  wire [31:0] n38165;
  wire [255:0] n38166;
  wire n38167;
  wire n38168;
  wire [95:0] n38169;
  wire [3:0] n38170;
  wire n38171;
  wire [3:0] n38172;
  wire [123:0] n38173;
  wire [3:0] n38174;
  wire n38175;
  wire [3:0] n38176;
  wire [27:0] n38177;
  wire [255:0] n38178;
  wire n38179;
  wire n38180;
  wire [99:0] n38181;
  wire [3:0] n38182;
  wire n38183;
  wire [3:0] n38184;
  wire [123:0] n38185;
  wire [3:0] n38186;
  wire n38187;
  wire [3:0] n38188;
  wire [23:0] n38189;
  wire [255:0] n38190;
  wire n38191;
  wire n38192;
  wire [103:0] n38193;
  wire [3:0] n38194;
  wire n38195;
  wire [3:0] n38196;
  wire [123:0] n38197;
  wire [3:0] n38198;
  wire n38199;
  wire [3:0] n38200;
  wire [19:0] n38201;
  wire [255:0] n38202;
  wire n38203;
  wire n38204;
  wire [107:0] n38205;
  wire [3:0] n38206;
  wire n38207;
  wire [3:0] n38208;
  wire [123:0] n38209;
  wire [3:0] n38210;
  wire n38211;
  wire [3:0] n38212;
  wire [15:0] n38213;
  wire [255:0] n38214;
  wire n38215;
  wire n38216;
  wire [111:0] n38217;
  wire [3:0] n38218;
  wire n38219;
  wire [3:0] n38220;
  wire [123:0] n38221;
  wire [3:0] n38222;
  wire n38223;
  wire [3:0] n38224;
  wire [11:0] n38225;
  wire [255:0] n38226;
  wire n38227;
  wire n38228;
  wire [115:0] n38229;
  wire [3:0] n38230;
  wire n38231;
  wire [3:0] n38232;
  wire [123:0] n38233;
  wire [3:0] n38234;
  wire n38235;
  wire [3:0] n38236;
  wire [7:0] n38237;
  wire [255:0] n38238;
  wire n38239;
  wire n38240;
  wire [119:0] n38241;
  wire [3:0] n38242;
  wire n38243;
  wire [3:0] n38244;
  wire [123:0] n38245;
  wire [3:0] n38246;
  wire n38247;
  wire [3:0] n38248;
  wire [3:0] n38249;
  wire [255:0] n38250;
  wire n38251;
  wire n38252;
  wire [123:0] n38253;
  wire [3:0] n38254;
  wire n38255;
  wire [3:0] n38256;
  wire [123:0] n38257;
  wire [3:0] n38258;
  wire n38259;
  wire [3:0] n38260;
  wire [255:0] n38261;
  assign sound_out = n37829; //(module output)
  assign sound_on = n37830; //(module output)
  assign tx_gb_bus = n37828; // (inout - port)
  assign esc_n37336_o  = rx_gb_bus; // (inout - read)
  assign reg_sound3cnt_l_wave_ram_dimension = esc_ireg_sound3cnt_l_wave_ram_dimension_dout;
  assign reg_sound3cnt_l_wave_ram_bank_number = esc_ireg_sound3cnt_l_wave_ram_bank_number_dout;
  assign reg_sound3cnt_l_sound_channel_3_off = esc_ireg_sound3cnt_l_sound_channel_3_off_dout;
  assign reg_sound3cnt_h_sound_length = esc_ireg_sound3cnt_h_sound_length_dout;
  assign reg_sound3cnt_h_sound_volume = esc_ireg_sound3cnt_h_sound_volume_dout;
  assign reg_sound3cnt_h_force_volume = esc_ireg_sound3cnt_h_force_volume_dout;
  assign reg_sound3cnt_x_sample_rate = esc_ireg_sound3cnt_x_sample_rate_dout;
  assign reg_sound3cnt_x_length_flag = esc_ireg_sound3cnt_x_length_flag_dout;
  assign reg_sound3cnt_x_initial = esc_ireg_sound3cnt_x_initial_dout;
  assign reg_wave_ram = esc_ireg_wave_ram_dout;
  assign reg_wave_ram2 = esc_ireg_wave_ram2_dout;
  assign reg_wave_ram3 = esc_ireg_wave_ram3_dout;
  assign reg_wave_ram4 = esc_ireg_wave_ram4_dout;
  assign waveram = n37863;
  assign bank_access = n37434; // (signal)
  assign bank_play = n37864;
  assign choutput_on = n37865;
  assign wavetable_ptr = n37866;
  assign wave_vol = n37867; // (signal)
  assign length_left = n37868;
  assign volume_shift = n37869;
  assign wave_vol_shifted = n37870;
  assign freq_divider = n37871;
  assign freq_check = n37872;
  assign length_on = n37873;
  assign ch_on = n37874;
  assign freq_cnt = n37875;
  assign soundcycles_freq = n37876;
  assign soundcycles_length = n37877;
  eprocreg_gba_Barch_0_3638c1d2207835a6b9d0bab0e39d457813aba8f3 ireg_sound3cnt_l_wave_ram_dimension (
    .clk(clk100),
    .din(reg_sound3cnt_l_wave_ram_dimension),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37377),
    .dout(esc_ireg_sound3cnt_l_wave_ram_dimension_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_a60a93334f92ab14338a9dfe64dc5b73496d4f35 ireg_sound3cnt_l_wave_ram_bank_number (
    .clk(clk100),
    .din(reg_sound3cnt_l_wave_ram_bank_number),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37380),
    .dout(esc_ireg_sound3cnt_l_wave_ram_bank_number_dout ),
    .written(sound3cnt_l_wave_ram_bank_number_written),
    .bena());
  eprocreg_gba_Barch_0_11b90a7fb5b205fa523b3dd9e294f669a07ea0f3 ireg_sound3cnt_l_sound_channel_3_off (
    .clk(clk100),
    .din(reg_sound3cnt_l_sound_channel_3_off),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37384),
    .dout(esc_ireg_sound3cnt_l_sound_channel_3_off_dout ),
    .written(sound3cnt_l_sound_channel_3_off_written),
    .bena());
  eprocreg_gba_Barch_0_42c15387015de9ca28e6dfbe425e3348a237b5b6 ireg_sound3cnt_h_sound_length (
    .clk(clk100),
    .din(8'b00000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37388),
    .dout(esc_ireg_sound3cnt_h_sound_length_dout ),
    .written(sound3cnt_h_sound_length_written),
    .bena());
  eprocreg_gba_Barch_0_2ec6d762ca746861aaa9b4942107e54ba5250ab9 ireg_sound3cnt_h_sound_volume (
    .clk(clk100),
    .din(reg_sound3cnt_h_sound_volume),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37393),
    .dout(esc_ireg_sound3cnt_h_sound_volume_dout ),
    .written(sound3cnt_h_sound_volume_written),
    .bena());
  eprocreg_gba_Barch_0_d297e1a6c3430f6b854a9ca4c0f8210506b804e7 ireg_sound3cnt_h_force_volume (
    .clk(clk100),
    .din(reg_sound3cnt_h_force_volume),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37397),
    .dout(esc_ireg_sound3cnt_h_force_volume_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_7df128ba3b3c75b8e0615c230488b2436dd5d3b0 ireg_sound3cnt_x_sample_rate (
    .clk(clk100),
    .din(11'b00000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37400),
    .dout(esc_ireg_sound3cnt_x_sample_rate_dout ),
    .written(sound3cnt_x_sample_rate_written),
    .bena());
  eprocreg_gba_Barch_0_50fc5112754f66fc066cc9cc1766d81c1e0de641 ireg_sound3cnt_x_length_flag (
    .clk(clk100),
    .din(reg_sound3cnt_x_length_flag),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37405),
    .dout(esc_ireg_sound3cnt_x_length_flag_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b3a824d24ddfddfa25e720adc193fae62e320337 ireg_sound3cnt_x_initial (
    .clk(clk100),
    .din(1'b0),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37408),
    .dout(esc_ireg_sound3cnt_x_initial_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_ead1ca99e4aa20268870525b5de4f395b18eb938 ireg_sound3cnt_xhighzero (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37412),
    .dout(),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_2558775887585d22a7963046b10d9fc05b1c9f9e ireg_wave_ram (
    .clk(clk100),
    .din(reg_wave_ram),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37415),
    .dout(esc_ireg_wave_ram_dout ),
    .written(waveram_written),
    .bena());
  eprocreg_gba_Barch_0_dd4169025dc889e2d9c1b981ae4a59d7c59faf97 ireg_wave_ram2 (
    .clk(clk100),
    .din(reg_wave_ram2),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37419),
    .dout(esc_ireg_wave_ram2_dout ),
    .written(waveram_written2),
    .bena());
  eprocreg_gba_Barch_0_ae2d298dd09e6ec2704884ca6f5efbed62d56902 ireg_wave_ram3 (
    .clk(clk100),
    .din(reg_wave_ram3),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37423),
    .dout(esc_ireg_wave_ram3_dout ),
    .written(waveram_written3),
    .bena());
  eprocreg_gba_Barch_0_25ba214da1b2e81c5660a83cce085aef684c4f48 ireg_wave_ram4 (
    .clk(clk100),
    .din(reg_wave_ram4),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n37427),
    .dout(esc_ireg_wave_ram4_dout ),
    .written(waveram_written4),
    .bena());
  assign n37431 = {31'b0, bank_play};  // uext
  assign n37433 = 32'b00000000000000000000000000000001 - n37431;
  assign n37434 = n37433[0];  // trunc
  assign n37439 = 1'b1 - bank_access;
  assign n37441 = reg_wave_ram[7:4]; // extract
  assign n37444 = 1'b1 - bank_access;
  assign n37446 = reg_wave_ram[3:0]; // extract
  assign n37449 = 1'b1 - bank_access;
  assign n37451 = reg_wave_ram[15:12]; // extract
  assign n37454 = 1'b1 - bank_access;
  assign n37456 = reg_wave_ram[11:8]; // extract
  assign n37459 = 1'b1 - bank_access;
  assign n37461 = reg_wave_ram[23:20]; // extract
  assign n37464 = 1'b1 - bank_access;
  assign n37466 = reg_wave_ram[19:16]; // extract
  assign n37469 = 1'b1 - bank_access;
  assign n37471 = reg_wave_ram[31:28]; // extract
  assign n37474 = 1'b1 - bank_access;
  assign n37476 = reg_wave_ram[27:24]; // extract
  assign n37480 = 1'b1 - bank_access;
  assign n37482 = reg_wave_ram2[7:4]; // extract
  assign n37485 = 1'b1 - bank_access;
  assign n37487 = reg_wave_ram2[3:0]; // extract
  assign n37490 = 1'b1 - bank_access;
  assign n37492 = reg_wave_ram2[15:12]; // extract
  assign n37495 = 1'b1 - bank_access;
  assign n37497 = reg_wave_ram2[11:8]; // extract
  assign n37500 = 1'b1 - bank_access;
  assign n37502 = reg_wave_ram2[23:20]; // extract
  assign n37505 = 1'b1 - bank_access;
  assign n37507 = reg_wave_ram2[19:16]; // extract
  assign n37510 = 1'b1 - bank_access;
  assign n37512 = reg_wave_ram2[31:28]; // extract
  assign n37515 = 1'b1 - bank_access;
  assign n37517 = reg_wave_ram2[27:24]; // extract
  assign n37521 = 1'b1 - bank_access;
  assign n37523 = reg_wave_ram3[7:4]; // extract
  assign n37526 = 1'b1 - bank_access;
  assign n37528 = reg_wave_ram3[3:0]; // extract
  assign n37531 = 1'b1 - bank_access;
  assign n37533 = reg_wave_ram3[15:12]; // extract
  assign n37536 = 1'b1 - bank_access;
  assign n37538 = reg_wave_ram3[11:8]; // extract
  assign n37541 = 1'b1 - bank_access;
  assign n37543 = reg_wave_ram3[23:20]; // extract
  assign n37546 = 1'b1 - bank_access;
  assign n37548 = reg_wave_ram3[19:16]; // extract
  assign n37551 = 1'b1 - bank_access;
  assign n37553 = reg_wave_ram3[31:28]; // extract
  assign n37556 = 1'b1 - bank_access;
  assign n37558 = reg_wave_ram3[27:24]; // extract
  assign n37562 = 1'b1 - bank_access;
  assign n37564 = reg_wave_ram4[7:4]; // extract
  assign n37567 = 1'b1 - bank_access;
  assign n37569 = reg_wave_ram4[3:0]; // extract
  assign n37572 = 1'b1 - bank_access;
  assign n37574 = reg_wave_ram4[15:12]; // extract
  assign n37577 = 1'b1 - bank_access;
  assign n37579 = reg_wave_ram4[11:8]; // extract
  assign n37582 = 1'b1 - bank_access;
  assign n37584 = reg_wave_ram4[23:20]; // extract
  assign n37587 = 1'b1 - bank_access;
  assign n37589 = reg_wave_ram4[19:16]; // extract
  assign n37592 = 1'b1 - bank_access;
  assign n37594 = reg_wave_ram4[31:28]; // extract
  assign n37597 = 1'b1 - bank_access;
  assign n37599 = reg_wave_ram4[27:24]; // extract
  assign n37602 = ~gb_on;
  assign n37603 = sound3cnt_l_sound_channel_3_off_written ? reg_sound3cnt_l_sound_channel_3_off : choutput_on;
  assign n37605 = {1'b0, reg_sound3cnt_h_sound_length};  // uext
  assign n37606 = 9'b100000000 - n37605;
  assign n37607 = sound3cnt_h_sound_length_written ? n37606 : length_left;
  assign n37609 = sound3cnt_h_sound_volume_written ? reg_sound3cnt_h_sound_volume : volume_shift;
  assign n37611 = {1'b0, reg_sound3cnt_x_sample_rate};
  assign n37613 = reg_sound3cnt_x_initial == 1'b1;
  assign n37614 = ~loading_savestate;
  assign n37616 = n37620 ? 5'b00000 : wavetable_ptr;
  assign n37617 = n37623 ? n37614 : ch_on;
  assign n37619 = n37624 ? 12'b000000000000 : freq_cnt;
  assign n37620 = n37613 & sound3cnt_x_sample_rate_written;
  assign n37621 = sound3cnt_x_sample_rate_written ? n37611 : freq_divider;
  assign n37622 = sound3cnt_x_sample_rate_written ? reg_sound3cnt_x_length_flag : length_on;
  assign n37623 = n37613 & sound3cnt_x_sample_rate_written;
  assign n37624 = n37613 & sound3cnt_x_sample_rate_written;
  assign n37626 = sound3cnt_l_wave_ram_bank_number_written ? reg_sound3cnt_l_wave_ram_bank_number : bank_play;
  assign n37628 = soundcycles_freq + 8'b00000001;
  assign n37630 = soundcycles_length + 17'b00000000000000001;
  assign n37631 = new_cycles_valid ? n37628 : soundcycles_freq;
  assign n37632 = new_cycles_valid ? n37630 : soundcycles_length;
  assign n37633 = ~new_cycles_valid;
  assign n37635 = $unsigned(soundcycles_freq) >= $unsigned(8'b00000010);
  assign n37636 = n37635 & n37633;
  assign n37638 = freq_cnt + 12'b000000000001;
  assign n37640 = soundcycles_freq - 8'b00000010;
  assign n37641 = n37636 ? n37638 : n37619;
  assign n37642 = n37636 ? n37640 : n37631;
  assign n37644 = 12'b100000000000 - freq_divider;
  assign n37645 = $unsigned(freq_cnt) >= $unsigned(freq_check);
  assign n37646 = freq_cnt - freq_check;
  assign n37648 = wavetable_ptr + 5'b00001;
  assign n37650 = wavetable_ptr == 5'b11111;
  assign n37652 = reg_sound3cnt_l_wave_ram_dimension == 1'b1;
  assign n37653 = n37652 & n37650;
  assign n37654 = ~sound3cnt_l_wave_ram_bank_number_written;
  assign n37655 = n37654 & n37653;
  assign n37656 = {31'b0, bank_play};  // uext
  assign n37658 = 32'b00000000000000000000000000000001 - n37656;
  assign n37659 = n37658[0];  // trunc
  assign n37660 = n37739 ? n37659 : n37626;
  assign n37661 = n37655 & n37645;
  assign n37662 = n37740 ? n37648 : n37616;
  assign n37663 = n37645 ? n37646 : n37641;
  assign n37664 = ~new_cycles_valid;
  assign n37666 = $unsigned(soundcycles_length) >= $unsigned(17'b00100000000000000);
  assign n37667 = n37666 & n37664;
  assign n37669 = soundcycles_length - 17'b00100000000000000;
  assign n37671 = $unsigned(length_left) > $unsigned(9'b000000000);
  assign n37672 = length_on & n37671;
  assign n37674 = length_left - 9'b000000001;
  assign n37676 = length_left == 9'b000000001;
  assign n37678 = n37745 ? 1'b0 : n37617;
  assign n37679 = n37742 ? n37674 : n37607;
  assign n37680 = n37676 & n37672;
  assign n37681 = n37672 & n37667;
  assign n37682 = n37680 & n37667;
  assign n37683 = n37667 ? n37669 : n37632;
  assign n37685 = 1'b1 - bank_play;
  assign n37689 = 5'b11111 - wavetable_ptr;
  assign n37693 = {27'b0, n37879};  // uext
  assign n37694 = {1'b0, n37693};  // uext
  assign n37696 = n37694 - 32'b00000000000000000000000000001000;
  assign n37698 = $signed(n37696) * $signed(32'b00000000000000000000000000000010); // smul
  assign n37699 = n37698[4:0];  // trunc
  assign n37701 = reg_sound3cnt_h_force_volume == 1'b1;
  assign n37702 = {{27{wave_vol[4]}}, wave_vol}; // sext
  assign n37704 = $signed(n37702) * $signed(32'b00000000000000000000000000000011); // smul
  assign n37706 = $signed(n37704) / $signed(32'b00000000000000000000000000000100); // sdiv
  assign n37707 = n37706[4:0];  // trunc
  assign n37709 = volume_shift == 2'b00;
  assign n37711 = volume_shift == 2'b01;
  assign n37712 = {{27{wave_vol[4]}}, wave_vol}; // sext
  assign n37714 = $signed(n37712) / $signed(32'b00000000000000000000000000000010); // sdiv
  assign n37715 = n37714[4:0];  // trunc
  assign n37717 = volume_shift == 2'b10;
  assign n37718 = {{27{wave_vol[4]}}, wave_vol}; // sext
  assign n37720 = $signed(n37718) / $signed(32'b00000000000000000000000000000100); // sdiv
  assign n37721 = n37720[4:0];  // trunc
  assign n37723 = volume_shift == 2'b11;
  assign n37724 = {n37723, n37717, n37711, n37709};
  always @*
    case (n37724)
      4'b1000: n37726 = n37721;
      4'b0100: n37726 = n37715;
      4'b0010: n37726 = wave_vol;
      4'b0001: n37726 = 5'b00000;
      default: n37726 = wave_vol_shifted;
    endcase
  assign n37727 = n37701 ? n37707 : n37726;
  assign n37729 = {{11{wave_vol_shifted[4]}}, wave_vol_shifted}; // sext
  assign n37731 = choutput_on ? n37729 : 16'b0000000000000000;
  assign n37734 = choutput_on ? 1'b1 : 1'b0;
  assign n37736 = ch_on ? n37731 : 16'b0000000000000000;
  assign n37738 = ch_on ? n37734 : 1'b0;
  assign n37739 = n37661 & ch_on;
  assign n37740 = n37645 & ch_on;
  assign n37741 = ch_on ? n37699 : wave_vol;
  assign n37742 = n37681 & ch_on;
  assign n37743 = ch_on ? n37727 : wave_vol_shifted;
  assign n37744 = ch_on ? n37644 : freq_check;
  assign n37745 = n37682 & ch_on;
  assign n37746 = ch_on ? n37663 : n37619;
  assign n37747 = ch_on ? n37642 : soundcycles_freq;
  assign n37748 = ch_on ? n37683 : soundcycles_length;
  assign n37750 = reset ? 16'b0000000000000000 : n37736;
  assign n37751 = reset ? n37830 : n37738;
  assign n37752 = reset ? bank_play : n37660;
  assign n37753 = reset ? choutput_on : n37603;
  assign n37754 = reset ? wavetable_ptr : n37662;
  assign n37755 = reset ? wave_vol : n37741;
  assign n37756 = reset ? length_left : n37679;
  assign n37757 = reset ? volume_shift : n37609;
  assign n37758 = reset ? wave_vol_shifted : n37743;
  assign n37759 = reset ? freq_divider : n37621;
  assign n37760 = reset ? freq_check : n37744;
  assign n37761 = reset ? length_on : n37622;
  assign n37762 = reset ? ch_on_ss : n37678;
  assign n37763 = reset ? freq_cnt : n37746;
  assign n37764 = reset ? soundcycles_freq : n37747;
  assign n37765 = reset ? soundcycles_length : n37748;
  assign n37767 = n37602 ? 16'b0000000000000000 : n37750;
  assign n37769 = n37602 ? 1'b0 : n37751;
  assign n37771 = n37602 ? 1'b0 : n37752;
  assign n37773 = n37602 ? 1'b0 : n37753;
  assign n37775 = n37602 ? 5'b00000 : n37754;
  assign n37777 = n37602 ? 5'b00000 : n37755;
  assign n37779 = n37602 ? 9'b000000000 : n37756;
  assign n37781 = n37602 ? 2'b00 : n37757;
  assign n37783 = n37602 ? 5'b00000 : n37758;
  assign n37785 = n37602 ? 12'b000000000000 : n37759;
  assign n37787 = n37602 ? 12'b000000000000 : n37760;
  assign n37789 = n37602 ? 1'b0 : n37761;
  assign n37791 = n37602 ? 1'b0 : n37762;
  assign n37793 = n37602 ? 12'b000000000000 : n37763;
  assign n37795 = n37602 ? 8'b00000000 : n37764;
  assign n37797 = n37602 ? 17'b00000000000000000 : n37765;
  assign n37816 = n37377 | n37380;
  assign n37817 = n37816 | n37384;
  assign n37818 = n37817 | n37388;
  assign n37819 = n37818 | n37393;
  assign n37820 = n37819 | n37397;
  assign n37821 = n37820 | n37400;
  assign n37822 = n37821 | n37405;
  assign n37823 = n37822 | n37408;
  assign n37824 = n37823 | n37412;
  assign n37825 = n37824 | n37415;
  assign n37826 = n37825 | n37419;
  assign n37827 = n37826 | n37423;
  assign n37828 = n37827 | n37427;
  always @(posedge clk100)
    n37829 <= n37767;
  initial
    n37829 = 16'b0000000000000000;
  always @(posedge clk100)
    n37830 <= n37769;
  initial
    n37830 = 1'b0;
  always @(posedge clk100)
    n37863 <= n37890;
  initial
    n37863 = 256'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  always @(posedge clk100)
    n37864 <= n37771;
  initial
    n37864 = 1'b0;
  always @(posedge clk100)
    n37865 <= n37773;
  initial
    n37865 = 1'b0;
  always @(posedge clk100)
    n37866 <= n37775;
  initial
    n37866 = 5'b00000;
  always @(posedge clk100)
    n37867 <= n37777;
  always @(posedge clk100)
    n37868 <= n37779;
  initial
    n37868 = 9'b000000000;
  always @(posedge clk100)
    n37869 <= n37781;
  initial
    n37869 = 2'b00;
  always @(posedge clk100)
    n37870 <= n37783;
  initial
    n37870 = 5'b00000;
  always @(posedge clk100)
    n37871 <= n37785;
  initial
    n37871 = 12'b000000000000;
  always @(posedge clk100)
    n37872 <= n37787;
  initial
    n37872 = 12'b000000000000;
  always @(posedge clk100)
    n37873 <= n37789;
  initial
    n37873 = 1'b0;
  always @(posedge clk100)
    n37874 <= n37791;
  initial
    n37874 = 1'b0;
  always @(posedge clk100)
    n37875 <= n37793;
  initial
    n37875 = 12'b000000000000;
  always @(posedge clk100)
    n37876 <= n37795;
  initial
    n37876 = 8'b00000000;
  always @(posedge clk100)
    n37877 <= n37797;
  initial
    n37877 = 17'b00000000000000000;
  assign n37878 = {n37685, n37689};
  assign n37879 = waveram[n37878 * 4 +: 4]; //(Bmux)
  assign n37880 = n37597; // extract
  assign n37881 = ~n37880;
  assign n37882 = n37902[3:0]; // extract
  assign n37883 = n37881 & waveram_written4;
  assign n37884 = n37883 ? n37599 : n37882;
  assign n37885 = n37902[127:4]; // extract
  assign n37886 = n37902[131:128]; // extract
  assign n37887 = n37880 & waveram_written4;
  assign n37888 = n37887 ? n37599 : n37886;
  assign n37889 = n37902[255:132]; // extract
  assign n37890 = {n37889, n37888, n37885, n37884};
  assign n37891 = n37592; // extract
  assign n37892 = ~n37891;
  assign n37893 = n37914[3:0]; // extract
  assign n37894 = n37914[7:4]; // extract
  assign n37895 = n37892 & waveram_written4;
  assign n37896 = n37895 ? n37594 : n37894;
  assign n37897 = n37914[131:8]; // extract
  assign n37898 = n37914[135:132]; // extract
  assign n37899 = n37891 & waveram_written4;
  assign n37900 = n37899 ? n37594 : n37898;
  assign n37901 = n37914[255:136]; // extract
  assign n37902 = {n37901, n37900, n37897, n37896, n37893};
  assign n37903 = n37587; // extract
  assign n37904 = ~n37903;
  assign n37905 = n37926[7:0]; // extract
  assign n37906 = n37926[11:8]; // extract
  assign n37907 = n37904 & waveram_written4;
  assign n37908 = n37907 ? n37589 : n37906;
  assign n37909 = n37926[135:12]; // extract
  assign n37910 = n37926[139:136]; // extract
  assign n37911 = n37903 & waveram_written4;
  assign n37912 = n37911 ? n37589 : n37910;
  assign n37913 = n37926[255:140]; // extract
  assign n37914 = {n37913, n37912, n37909, n37908, n37905};
  assign n37915 = n37582; // extract
  assign n37916 = ~n37915;
  assign n37917 = n37938[11:0]; // extract
  assign n37918 = n37938[15:12]; // extract
  assign n37919 = n37916 & waveram_written4;
  assign n37920 = n37919 ? n37584 : n37918;
  assign n37921 = n37938[139:16]; // extract
  assign n37922 = n37938[143:140]; // extract
  assign n37923 = n37915 & waveram_written4;
  assign n37924 = n37923 ? n37584 : n37922;
  assign n37925 = n37938[255:144]; // extract
  assign n37926 = {n37925, n37924, n37921, n37920, n37917};
  assign n37927 = n37577; // extract
  assign n37928 = ~n37927;
  assign n37929 = n37950[15:0]; // extract
  assign n37930 = n37950[19:16]; // extract
  assign n37931 = n37928 & waveram_written4;
  assign n37932 = n37931 ? n37579 : n37930;
  assign n37933 = n37950[143:20]; // extract
  assign n37934 = n37950[147:144]; // extract
  assign n37935 = n37927 & waveram_written4;
  assign n37936 = n37935 ? n37579 : n37934;
  assign n37937 = n37950[255:148]; // extract
  assign n37938 = {n37937, n37936, n37933, n37932, n37929};
  assign n37939 = n37572; // extract
  assign n37940 = ~n37939;
  assign n37941 = n37962[19:0]; // extract
  assign n37942 = n37962[23:20]; // extract
  assign n37943 = n37940 & waveram_written4;
  assign n37944 = n37943 ? n37574 : n37942;
  assign n37945 = n37962[147:24]; // extract
  assign n37946 = n37962[151:148]; // extract
  assign n37947 = n37939 & waveram_written4;
  assign n37948 = n37947 ? n37574 : n37946;
  assign n37949 = n37962[255:152]; // extract
  assign n37950 = {n37949, n37948, n37945, n37944, n37941};
  assign n37951 = n37567; // extract
  assign n37952 = ~n37951;
  assign n37953 = n37974[23:0]; // extract
  assign n37954 = n37974[27:24]; // extract
  assign n37955 = n37952 & waveram_written4;
  assign n37956 = n37955 ? n37569 : n37954;
  assign n37957 = n37974[151:28]; // extract
  assign n37958 = n37974[155:152]; // extract
  assign n37959 = n37951 & waveram_written4;
  assign n37960 = n37959 ? n37569 : n37958;
  assign n37961 = n37974[255:156]; // extract
  assign n37962 = {n37961, n37960, n37957, n37956, n37953};
  assign n37963 = n37562; // extract
  assign n37964 = ~n37963;
  assign n37965 = n37986[27:0]; // extract
  assign n37966 = n37986[31:28]; // extract
  assign n37967 = n37964 & waveram_written4;
  assign n37968 = n37967 ? n37564 : n37966;
  assign n37969 = n37986[155:32]; // extract
  assign n37970 = n37986[159:156]; // extract
  assign n37971 = n37963 & waveram_written4;
  assign n37972 = n37971 ? n37564 : n37970;
  assign n37973 = n37986[255:160]; // extract
  assign n37974 = {n37973, n37972, n37969, n37968, n37965};
  assign n37975 = n37556; // extract
  assign n37976 = ~n37975;
  assign n37977 = n37998[31:0]; // extract
  assign n37978 = n37998[35:32]; // extract
  assign n37979 = n37976 & waveram_written3;
  assign n37980 = n37979 ? n37558 : n37978;
  assign n37981 = n37998[159:36]; // extract
  assign n37982 = n37998[163:160]; // extract
  assign n37983 = n37975 & waveram_written3;
  assign n37984 = n37983 ? n37558 : n37982;
  assign n37985 = n37998[255:164]; // extract
  assign n37986 = {n37985, n37984, n37981, n37980, n37977};
  assign n37987 = n37551; // extract
  assign n37988 = ~n37987;
  assign n37989 = n38010[35:0]; // extract
  assign n37990 = n38010[39:36]; // extract
  assign n37991 = n37988 & waveram_written3;
  assign n37992 = n37991 ? n37553 : n37990;
  assign n37993 = n38010[163:40]; // extract
  assign n37994 = n38010[167:164]; // extract
  assign n37995 = n37987 & waveram_written3;
  assign n37996 = n37995 ? n37553 : n37994;
  assign n37997 = n38010[255:168]; // extract
  assign n37998 = {n37997, n37996, n37993, n37992, n37989};
  assign n37999 = n37546; // extract
  assign n38000 = ~n37999;
  assign n38001 = n38022[39:0]; // extract
  assign n38002 = n38022[43:40]; // extract
  assign n38003 = n38000 & waveram_written3;
  assign n38004 = n38003 ? n37548 : n38002;
  assign n38005 = n38022[167:44]; // extract
  assign n38006 = n38022[171:168]; // extract
  assign n38007 = n37999 & waveram_written3;
  assign n38008 = n38007 ? n37548 : n38006;
  assign n38009 = n38022[255:172]; // extract
  assign n38010 = {n38009, n38008, n38005, n38004, n38001};
  assign n38011 = n37541; // extract
  assign n38012 = ~n38011;
  assign n38013 = n38034[43:0]; // extract
  assign n38014 = n38034[47:44]; // extract
  assign n38015 = n38012 & waveram_written3;
  assign n38016 = n38015 ? n37543 : n38014;
  assign n38017 = n38034[171:48]; // extract
  assign n38018 = n38034[175:172]; // extract
  assign n38019 = n38011 & waveram_written3;
  assign n38020 = n38019 ? n37543 : n38018;
  assign n38021 = n38034[255:176]; // extract
  assign n38022 = {n38021, n38020, n38017, n38016, n38013};
  assign n38023 = n37536; // extract
  assign n38024 = ~n38023;
  assign n38025 = n38046[47:0]; // extract
  assign n38026 = n38046[51:48]; // extract
  assign n38027 = n38024 & waveram_written3;
  assign n38028 = n38027 ? n37538 : n38026;
  assign n38029 = n38046[175:52]; // extract
  assign n38030 = n38046[179:176]; // extract
  assign n38031 = n38023 & waveram_written3;
  assign n38032 = n38031 ? n37538 : n38030;
  assign n38033 = n38046[255:180]; // extract
  assign n38034 = {n38033, n38032, n38029, n38028, n38025};
  assign n38035 = n37531; // extract
  assign n38036 = ~n38035;
  assign n38037 = n38058[51:0]; // extract
  assign n38038 = n38058[55:52]; // extract
  assign n38039 = n38036 & waveram_written3;
  assign n38040 = n38039 ? n37533 : n38038;
  assign n38041 = n38058[179:56]; // extract
  assign n38042 = n38058[183:180]; // extract
  assign n38043 = n38035 & waveram_written3;
  assign n38044 = n38043 ? n37533 : n38042;
  assign n38045 = n38058[255:184]; // extract
  assign n38046 = {n38045, n38044, n38041, n38040, n38037};
  assign n38047 = n37526; // extract
  assign n38048 = ~n38047;
  assign n38049 = n38070[55:0]; // extract
  assign n38050 = n38070[59:56]; // extract
  assign n38051 = n38048 & waveram_written3;
  assign n38052 = n38051 ? n37528 : n38050;
  assign n38053 = n38070[183:60]; // extract
  assign n38054 = n38070[187:184]; // extract
  assign n38055 = n38047 & waveram_written3;
  assign n38056 = n38055 ? n37528 : n38054;
  assign n38057 = n38070[255:188]; // extract
  assign n38058 = {n38057, n38056, n38053, n38052, n38049};
  assign n38059 = n37521; // extract
  assign n38060 = ~n38059;
  assign n38061 = n38082[59:0]; // extract
  assign n38062 = n38082[63:60]; // extract
  assign n38063 = n38060 & waveram_written3;
  assign n38064 = n38063 ? n37523 : n38062;
  assign n38065 = n38082[187:64]; // extract
  assign n38066 = n38082[191:188]; // extract
  assign n38067 = n38059 & waveram_written3;
  assign n38068 = n38067 ? n37523 : n38066;
  assign n38069 = n38082[255:192]; // extract
  assign n38070 = {n38069, n38068, n38065, n38064, n38061};
  assign n38071 = n37515; // extract
  assign n38072 = ~n38071;
  assign n38073 = n38094[63:0]; // extract
  assign n38074 = n38094[67:64]; // extract
  assign n38075 = n38072 & waveram_written2;
  assign n38076 = n38075 ? n37517 : n38074;
  assign n38077 = n38094[191:68]; // extract
  assign n38078 = n38094[195:192]; // extract
  assign n38079 = n38071 & waveram_written2;
  assign n38080 = n38079 ? n37517 : n38078;
  assign n38081 = n38094[255:196]; // extract
  assign n38082 = {n38081, n38080, n38077, n38076, n38073};
  assign n38083 = n37510; // extract
  assign n38084 = ~n38083;
  assign n38085 = n38106[67:0]; // extract
  assign n38086 = n38106[71:68]; // extract
  assign n38087 = n38084 & waveram_written2;
  assign n38088 = n38087 ? n37512 : n38086;
  assign n38089 = n38106[195:72]; // extract
  assign n38090 = n38106[199:196]; // extract
  assign n38091 = n38083 & waveram_written2;
  assign n38092 = n38091 ? n37512 : n38090;
  assign n38093 = n38106[255:200]; // extract
  assign n38094 = {n38093, n38092, n38089, n38088, n38085};
  assign n38095 = n37505; // extract
  assign n38096 = ~n38095;
  assign n38097 = n38118[71:0]; // extract
  assign n38098 = n38118[75:72]; // extract
  assign n38099 = n38096 & waveram_written2;
  assign n38100 = n38099 ? n37507 : n38098;
  assign n38101 = n38118[199:76]; // extract
  assign n38102 = n38118[203:200]; // extract
  assign n38103 = n38095 & waveram_written2;
  assign n38104 = n38103 ? n37507 : n38102;
  assign n38105 = n38118[255:204]; // extract
  assign n38106 = {n38105, n38104, n38101, n38100, n38097};
  assign n38107 = n37500; // extract
  assign n38108 = ~n38107;
  assign n38109 = n38130[75:0]; // extract
  assign n38110 = n38130[79:76]; // extract
  assign n38111 = n38108 & waveram_written2;
  assign n38112 = n38111 ? n37502 : n38110;
  assign n38113 = n38130[203:80]; // extract
  assign n38114 = n38130[207:204]; // extract
  assign n38115 = n38107 & waveram_written2;
  assign n38116 = n38115 ? n37502 : n38114;
  assign n38117 = n38130[255:208]; // extract
  assign n38118 = {n38117, n38116, n38113, n38112, n38109};
  assign n38119 = n37495; // extract
  assign n38120 = ~n38119;
  assign n38121 = n38142[79:0]; // extract
  assign n38122 = n38142[83:80]; // extract
  assign n38123 = n38120 & waveram_written2;
  assign n38124 = n38123 ? n37497 : n38122;
  assign n38125 = n38142[207:84]; // extract
  assign n38126 = n38142[211:208]; // extract
  assign n38127 = n38119 & waveram_written2;
  assign n38128 = n38127 ? n37497 : n38126;
  assign n38129 = n38142[255:212]; // extract
  assign n38130 = {n38129, n38128, n38125, n38124, n38121};
  assign n38131 = n37490; // extract
  assign n38132 = ~n38131;
  assign n38133 = n38154[83:0]; // extract
  assign n38134 = n38154[87:84]; // extract
  assign n38135 = n38132 & waveram_written2;
  assign n38136 = n38135 ? n37492 : n38134;
  assign n38137 = n38154[211:88]; // extract
  assign n38138 = n38154[215:212]; // extract
  assign n38139 = n38131 & waveram_written2;
  assign n38140 = n38139 ? n37492 : n38138;
  assign n38141 = n38154[255:216]; // extract
  assign n38142 = {n38141, n38140, n38137, n38136, n38133};
  assign n38143 = n37485; // extract
  assign n38144 = ~n38143;
  assign n38145 = n38166[87:0]; // extract
  assign n38146 = n38166[91:88]; // extract
  assign n38147 = n38144 & waveram_written2;
  assign n38148 = n38147 ? n37487 : n38146;
  assign n38149 = n38166[215:92]; // extract
  assign n38150 = n38166[219:216]; // extract
  assign n38151 = n38143 & waveram_written2;
  assign n38152 = n38151 ? n37487 : n38150;
  assign n38153 = n38166[255:220]; // extract
  assign n38154 = {n38153, n38152, n38149, n38148, n38145};
  assign n38155 = n37480; // extract
  assign n38156 = ~n38155;
  assign n38157 = n38178[91:0]; // extract
  assign n38158 = n38178[95:92]; // extract
  assign n38159 = n38156 & waveram_written2;
  assign n38160 = n38159 ? n37482 : n38158;
  assign n38161 = n38178[219:96]; // extract
  assign n38162 = n38178[223:220]; // extract
  assign n38163 = n38155 & waveram_written2;
  assign n38164 = n38163 ? n37482 : n38162;
  assign n38165 = n38178[255:224]; // extract
  assign n38166 = {n38165, n38164, n38161, n38160, n38157};
  assign n38167 = n37474; // extract
  assign n38168 = ~n38167;
  assign n38169 = n38190[95:0]; // extract
  assign n38170 = n38190[99:96]; // extract
  assign n38171 = n38168 & waveram_written;
  assign n38172 = n38171 ? n37476 : n38170;
  assign n38173 = n38190[223:100]; // extract
  assign n38174 = n38190[227:224]; // extract
  assign n38175 = n38167 & waveram_written;
  assign n38176 = n38175 ? n37476 : n38174;
  assign n38177 = n38190[255:228]; // extract
  assign n38178 = {n38177, n38176, n38173, n38172, n38169};
  assign n38179 = n37469; // extract
  assign n38180 = ~n38179;
  assign n38181 = n38202[99:0]; // extract
  assign n38182 = n38202[103:100]; // extract
  assign n38183 = n38180 & waveram_written;
  assign n38184 = n38183 ? n37471 : n38182;
  assign n38185 = n38202[227:104]; // extract
  assign n38186 = n38202[231:228]; // extract
  assign n38187 = n38179 & waveram_written;
  assign n38188 = n38187 ? n37471 : n38186;
  assign n38189 = n38202[255:232]; // extract
  assign n38190 = {n38189, n38188, n38185, n38184, n38181};
  assign n38191 = n37464; // extract
  assign n38192 = ~n38191;
  assign n38193 = n38214[103:0]; // extract
  assign n38194 = n38214[107:104]; // extract
  assign n38195 = n38192 & waveram_written;
  assign n38196 = n38195 ? n37466 : n38194;
  assign n38197 = n38214[231:108]; // extract
  assign n38198 = n38214[235:232]; // extract
  assign n38199 = n38191 & waveram_written;
  assign n38200 = n38199 ? n37466 : n38198;
  assign n38201 = n38214[255:236]; // extract
  assign n38202 = {n38201, n38200, n38197, n38196, n38193};
  assign n38203 = n37459; // extract
  assign n38204 = ~n38203;
  assign n38205 = n38226[107:0]; // extract
  assign n38206 = n38226[111:108]; // extract
  assign n38207 = n38204 & waveram_written;
  assign n38208 = n38207 ? n37461 : n38206;
  assign n38209 = n38226[235:112]; // extract
  assign n38210 = n38226[239:236]; // extract
  assign n38211 = n38203 & waveram_written;
  assign n38212 = n38211 ? n37461 : n38210;
  assign n38213 = n38226[255:240]; // extract
  assign n38214 = {n38213, n38212, n38209, n38208, n38205};
  assign n38215 = n37454; // extract
  assign n38216 = ~n38215;
  assign n38217 = n38238[111:0]; // extract
  assign n38218 = n38238[115:112]; // extract
  assign n38219 = n38216 & waveram_written;
  assign n38220 = n38219 ? n37456 : n38218;
  assign n38221 = n38238[239:116]; // extract
  assign n38222 = n38238[243:240]; // extract
  assign n38223 = n38215 & waveram_written;
  assign n38224 = n38223 ? n37456 : n38222;
  assign n38225 = n38238[255:244]; // extract
  assign n38226 = {n38225, n38224, n38221, n38220, n38217};
  assign n38227 = n37449; // extract
  assign n38228 = ~n38227;
  assign n38229 = n38250[115:0]; // extract
  assign n38230 = n38250[119:116]; // extract
  assign n38231 = n38228 & waveram_written;
  assign n38232 = n38231 ? n37451 : n38230;
  assign n38233 = n38250[243:120]; // extract
  assign n38234 = n38250[247:244]; // extract
  assign n38235 = n38227 & waveram_written;
  assign n38236 = n38235 ? n37451 : n38234;
  assign n38237 = n38250[255:248]; // extract
  assign n38238 = {n38237, n38236, n38233, n38232, n38229};
  assign n38239 = n37444; // extract
  assign n38240 = ~n38239;
  assign n38241 = n38261[119:0]; // extract
  assign n38242 = n38261[123:120]; // extract
  assign n38243 = n38240 & waveram_written;
  assign n38244 = n38243 ? n37446 : n38242;
  assign n38245 = n38261[247:124]; // extract
  assign n38246 = n38261[251:248]; // extract
  assign n38247 = n38239 & waveram_written;
  assign n38248 = n38247 ? n37446 : n38246;
  assign n38249 = n38261[255:252]; // extract
  assign n38250 = {n38249, n38248, n38245, n38244, n38241};
  assign n38251 = n37439; // extract
  assign n38252 = ~n38251;
  assign n38253 = waveram[123:0]; // extract
  assign n38254 = waveram[127:124]; // extract
  assign n38255 = n38252 & waveram_written;
  assign n38256 = n38255 ? n37441 : n38254;
  assign n38257 = waveram[251:128]; // extract
  assign n38258 = waveram[255:252]; // extract
  assign n38259 = n38251 & waveram_written;
  assign n38260 = n38259 ? n37441 : n38258;
  assign n38261 = {n38260, n38257, n38256, n38253};
  initial n37867 = 0;
endmodule
