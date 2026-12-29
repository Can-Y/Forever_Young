`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_dma_module_Barch_3_ee591ef8dd0ef5b0652b5f967b72fb1aba6ee256
  (input  clk100,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output irp_dma,
   output dma_on,
   input  allow_on,
   output dma_soon,
   input  lowprio_pending,
   input  sound_dma_req,
   input  hblank_trigger,
   input  vblank_trigger,
   input  videodma_start,
   input  videodma_stop,
   output dma_new_cycles,
   output dma_first_cycles,
   output dma_dword_cycles,
   output dma_torom,
   output dma_init_cycles,
   output [3:0] dma_cycles_adrup,
   output [16:0] dma_eepromcount,
   output [31:0] last_dma_out,
   output last_dma_valid,
   input  [31:0] last_dma_in,
   output [27:0] dma_bus_adr,
   output dma_bus_rnw,
   output dma_bus_ena,
   output [1:0] dma_bus_acc,
   output [31:0] dma_bus_dout,
   input  [31:0] dma_bus_din,
   input  dma_bus_done,
   input  dma_bus_unread,
   output is_idle);
  wire [101:0] esc_n32541_o ;
  wire [31:0] n32542;
  wire [31:0] n32543;
  wire [27:0] n32544;
  wire n32545;
  wire n32546;
  wire n32547;
  wire [1:0] n32548;
  wire [3:0] n32549;
  wire n32550;
  wire [101:0] esc_n32552_o ;
  wire [31:0] n32553;
  wire [31:0] n32554;
  wire [27:0] n32555;
  wire n32556;
  wire n32557;
  wire n32558;
  wire [1:0] n32559;
  wire [3:0] n32560;
  wire n32561;
  wire [31:0] sad;
  wire [31:0] dad;
  wire [15:0] cnt_l;
  wire [1:0] cnt_h_dest_addr_control;
  wire [1:0] cnt_h_source_adr_control;
  wire cnt_h_dma_repeat;
  wire cnt_h_dma_transfer_type;
  wire cnt_h_game_pak_drq;
  wire [1:0] cnt_h_dma_start_timing;
  wire cnt_h_irq_on;
  wire cnt_h_dma_enable;
  wire cnt_h_dma_enable_written;
  wire enable;
  wire running;
  wire waiting;
  wire first;
  wire dmaon;
  wire [1:0] waitticks;
  wire [1:0] dest_addr_control;
  wire [1:0] source_adr_control;
  wire [1:0] start_timing;
  wire esc_repeat ;
  wire transfer_type_dw;
  wire [27:0] addr_source;
  wire [27:0] addr_target;
  wire [16:0] count;
  wire [16:0] fullcount;
  wire [1:0] state;
  wire [27:0] savestate_dmasource;
  wire [27:0] savestate_dmatarget;
  wire [30:0] savestate_dmamixed;
  wire [30:0] savestate_dmamixed_back;
  wire esc_gdrq_icnt_h_game_pak_drq_dout ;
  wire esc_gdrq_icnt_h_game_pak_drq_written ;
  wire [3:0] esc_gdrq_icnt_h_game_pak_drq_bena ;
  wire [101:0] n32614;
  wire [31:0] esc_isad_dout ;
  wire esc_isad_written ;
  wire [3:0] esc_isad_bena ;
  wire [101:0] n32617;
  localparam [31:0] n32619 = 32'b00000000000000000000000000000000;
  wire [31:0] esc_idad_dout ;
  wire esc_idad_written ;
  wire [3:0] esc_idad_bena ;
  wire [101:0] n32621;
  localparam [31:0] n32623 = 32'b00000000000000000000000000000000;
  wire [15:0] esc_icnt_l_dout ;
  wire esc_icnt_l_written ;
  wire [3:0] esc_icnt_l_bena ;
  wire [101:0] n32625;
  localparam [15:0] n32627 = 16'b0000000000000000;
  wire [1:0] esc_icnt_h_dest_addr_control_dout ;
  wire esc_icnt_h_dest_addr_control_written ;
  wire [3:0] esc_icnt_h_dest_addr_control_bena ;
  wire [101:0] n32629;
  wire [1:0] esc_icnt_h_source_adr_control_dout ;
  wire esc_icnt_h_source_adr_control_written ;
  wire [3:0] esc_icnt_h_source_adr_control_bena ;
  wire [101:0] n32632;
  wire esc_icnt_h_dma_repeat_dout ;
  wire esc_icnt_h_dma_repeat_written ;
  wire [3:0] esc_icnt_h_dma_repeat_bena ;
  wire [101:0] n32635;
  wire esc_icnt_h_dma_transfer_type_dout ;
  wire esc_icnt_h_dma_transfer_type_written ;
  wire [3:0] esc_icnt_h_dma_transfer_type_bena ;
  wire [101:0] n32638;
  wire [1:0] esc_icnt_h_dma_start_timing_dout ;
  wire esc_icnt_h_dma_start_timing_written ;
  wire [3:0] esc_icnt_h_dma_start_timing_bena ;
  wire [101:0] n32641;
  wire esc_icnt_h_irq_on_dout ;
  wire esc_icnt_h_irq_on_written ;
  wire [3:0] esc_icnt_h_irq_on_bena ;
  wire [101:0] n32644;
  wire esc_icnt_h_dma_enable_dout ;
  wire [3:0] esc_icnt_h_dma_enable_bena ;
  wire [101:0] n32647;
  wire esc_isavestate_dmasource_written ;
  wire [3:0] esc_isavestate_dmasource_bena ;
  wire [101:0] n32651;
  wire esc_isavestate_dmatarget_written ;
  wire [3:0] esc_isavestate_dmatarget_bena ;
  wire [101:0] n32654;
  wire esc_isavestate_dmamixed_written ;
  wire [3:0] esc_isavestate_dmamixed_bena ;
  wire [101:0] n32657;
  wire [31:0] n32661;
  wire n32663;
  wire n32664;
  wire n32665;
  wire n32673;
  wire n32674;
  wire [16:0] n32679;
  wire n32680;
  wire n32681;
  wire n32682;
  wire n32683;
  wire [1:0] n32684;
  wire [1:0] n32686;
  wire [1:0] n32688;
  wire n32690;
  wire n32691;
  wire n32692;
  wire n32693;
  wire n32694;
  wire n32696;
  wire n32698;
  wire n32700;
  wire n32702;
  wire n32704;
  wire n32706;
  wire n32707;
  wire [27:0] n32711;
  wire [27:0] n32712;
  wire n32714;
  wire [16:0] n32716;
  wire [16:0] n32718;
  wire n32722;
  wire [1:0] n32723;
  wire [1:0] n32724;
  wire [1:0] n32725;
  wire n32726;
  wire n32727;
  wire [27:0] n32728;
  wire [27:0] n32729;
  wire [16:0] n32730;
  wire n32731;
  wire n32732;
  wire n32733;
  wire n32734;
  wire n32735;
  wire n32736;
  wire n32737;
  wire n32738;
  wire n32739;
  wire n32740;
  wire n32741;
  wire n32742;
  wire n32744;
  wire [31:0] n32745;
  wire n32747;
  wire [31:0] n32748;
  wire n32750;
  wire n32751;
  wire n32752;
  wire [31:0] n32753;
  wire n32755;
  wire n32756;
  wire n32757;
  wire [31:0] n32758;
  wire n32760;
  wire n32761;
  wire n32762;
  wire [31:0] n32763;
  wire n32765;
  wire n32766;
  wire n32767;
  wire n32769;
  wire n32771;
  wire n32773;
  wire [1:0] n32775;
  wire [16:0] n32776;
  wire n32777;
  wire n32778;
  wire n32779;
  wire n32780;
  wire n32781;
  wire [31:0] n32782;
  wire n32784;
  wire n32785;
  wire n32787;
  wire [31:0] n32788;
  wire n32790;
  wire [7:0] n32792;
  wire n32793;
  wire [31:0] n32794;
  wire [30:0] n32795;
  wire [31:0] n32796;
  wire [31:0] n32797;
  wire [1:0] n32798;
  wire n32800;
  wire n32802;
  wire n32804;
  wire [1:0] n32806;
  wire [1:0] n32808;
  wire n32809;
  wire n32810;
  wire n32811;
  wire [1:0] n32812;
  wire n32813;
  wire n32814;
  wire n32815;
  wire n32816;
  wire n32817;
  wire n32818;
  wire n32819;
  wire n32822;
  wire n32824;
  wire [1:0] n32826;
  wire n32828;
  wire n32829;
  wire n32830;
  wire [25:0] n32831;
  wire [27:0] n32833;
  wire [26:0] n32834;
  wire [27:0] n32836;
  wire [27:0] n32837;
  wire [1:0] n32840;
  wire [16:0] n32842;
  wire [3:0] n32843;
  wire n32844;
  wire n32845;
  wire n32846;
  wire n32847;
  wire n32850;
  wire n32853;
  wire n32855;
  wire n32857;
  wire n32859;
  wire [3:0] n32861;
  wire [27:0] n32862;
  wire n32864;
  wire n32867;
  wire [1:0] n32868;
  wire n32870;
  wire [16:0] n32871;
  wire [1:0] n32873;
  wire n32875;
  wire [25:0] n32876;
  wire [27:0] n32878;
  wire [26:0] n32879;
  wire [27:0] n32881;
  wire [27:0] n32882;
  wire n32884;
  wire n32885;
  wire n32886;
  wire [15:0] n32887;
  wire [15:0] n32888;
  wire [31:0] n32889;
  wire [31:0] n32890;
  wire [31:0] n32891;
  wire n32894;
  wire [31:0] n32895;
  wire [31:0] n32896;
  wire n32898;
  wire [31:0] n32899;
  wire n32901;
  wire n32902;
  wire n32904;
  wire n32906;
  wire n32907;
  wire n32908;
  wire [27:0] n32910;
  wire [31:0] n32911;
  wire n32913;
  wire [27:0] n32915;
  wire [27:0] n32916;
  wire [27:0] n32917;
  wire [31:0] n32918;
  wire n32920;
  wire [31:0] n32921;
  wire n32923;
  wire [31:0] n32924;
  wire n32926;
  wire n32927;
  wire n32928;
  wire [27:0] n32930;
  wire [31:0] n32931;
  wire n32933;
  wire [27:0] n32935;
  wire [27:0] n32936;
  wire [27:0] n32937;
  wire [31:0] n32938;
  wire n32940;
  wire [31:0] n32941;
  wire n32943;
  wire n32944;
  wire n32946;
  wire n32948;
  wire n32949;
  wire n32950;
  wire [27:0] n32952;
  wire [31:0] n32953;
  wire n32955;
  wire [27:0] n32957;
  wire [27:0] n32958;
  wire [27:0] n32959;
  wire [31:0] n32960;
  wire n32962;
  wire [31:0] n32963;
  wire n32965;
  wire [31:0] n32966;
  wire n32968;
  wire n32969;
  wire n32970;
  wire [27:0] n32972;
  wire [31:0] n32973;
  wire n32975;
  wire [27:0] n32977;
  wire [27:0] n32978;
  wire [27:0] n32979;
  wire [27:0] n32980;
  wire [27:0] n32981;
  wire [3:0] n32982;
  wire n32985;
  wire n32987;
  wire n32989;
  wire [3:0] n32991;
  wire n32992;
  wire n32994;
  wire [27:0] n32995;
  wire n32997;
  wire n33000;
  wire [31:0] n33001;
  wire [27:0] n33002;
  wire [27:0] n33003;
  wire [1:0] n33005;
  wire n33007;
  wire n33009;
  wire [31:0] n33010;
  wire n33012;
  wire n33013;
  wire n33018;
  wire [16:0] n33020;
  wire [16:0] n33022;
  wire [31:0] n33023;
  wire n33025;
  wire [27:0] n33026;
  wire [27:0] n33027;
  wire n33029;
  wire n33031;
  wire n33032;
  wire [16:0] n33033;
  wire n33035;
  wire n33036;
  wire n33038;
  wire n33039;
  wire n33041;
  wire n33042;
  wire n33043;
  wire [1:0] n33046;
  wire n33049;
  wire n33050;
  wire n33051;
  wire n33052;
  wire n33053;
  wire n33054;
  wire n33055;
  wire [1:0] n33056;
  wire n33058;
  wire [3:0] n33059;
  reg n33062;
  reg n33065;
  reg n33068;
  reg n33071;
  reg n33074;
  reg n33077;
  reg [3:0] n33080;
  reg [31:0] n33082;
  reg n33085;
  reg [27:0] n33087;
  reg n33089;
  reg n33092;
  reg [1:0] n33094;
  reg [31:0] n33096;
  reg n33098;
  reg n33100;
  reg n33102;
  reg n33104;
  reg n33106;
  reg [27:0] n33108;
  reg [27:0] n33110;
  reg [16:0] n33112;
  reg [1:0] n33114;
  wire n33116;
  wire n33118;
  wire n33120;
  wire n33122;
  wire n33124;
  wire n33126;
  wire [3:0] n33128;
  wire [31:0] n33129;
  wire n33131;
  wire [27:0] n33132;
  wire n33133;
  wire n33135;
  wire [1:0] n33136;
  wire [31:0] n33137;
  wire n33138;
  wire n33139;
  wire n33140;
  wire n33141;
  wire n33142;
  wire [27:0] n33143;
  wire [27:0] n33144;
  wire [16:0] n33145;
  wire [1:0] n33146;
  wire n33148;
  wire n33149;
  wire n33151;
  wire n33153;
  wire n33155;
  wire n33157;
  wire n33159;
  wire [3:0] n33161;
  wire n33162;
  wire n33164;
  wire n33165;
  wire n33166;
  wire n33168;
  wire n33169;
  wire n33170;
  wire n33171;
  wire n33172;
  wire n33173;
  wire n33174;
  wire n33175;
  wire [1:0] n33176;
  wire n33177;
  wire n33178;
  wire n33179;
  wire n33180;
  wire [1:0] n33181;
  wire n33183;
  wire n33185;
  wire n33187;
  wire n33190;
  wire n33193;
  wire n33196;
  wire n33199;
  wire [3:0] n33202;
  wire [31:0] n33204;
  wire n33206;
  wire [27:0] n33208;
  wire n33209;
  wire n33211;
  wire [1:0] n33213;
  wire [31:0] n33214;
  wire n33215;
  wire n33216;
  wire n33217;
  wire n33218;
  wire n33219;
  wire [1:0] n33221;
  wire [1:0] n33222;
  wire [1:0] n33223;
  wire [1:0] n33224;
  wire n33225;
  wire n33226;
  wire [27:0] n33227;
  wire [27:0] n33228;
  wire [16:0] n33229;
  wire [16:0] n33230;
  wire [1:0] n33232;
  wire [30:0] n33265;
  wire [101:0] n33266;
  wire [101:0] n33267;
  wire [101:0] n33268;
  wire [101:0] n33269;
  wire [101:0] n33270;
  wire [101:0] n33271;
  wire [101:0] n33272;
  wire [101:0] n33273;
  wire [101:0] n33274;
  wire [101:0] n33275;
  wire [101:0] n33276;
  wire [101:0] n33277;
  reg n33278;
  reg n33279;
  reg n33280;
  reg n33281;
  reg n33282;
  reg n33283;
  reg n33284;
  reg [3:0] n33285;
  reg [31:0] n33286;
  reg n33287;
  reg [27:0] n33288;
  reg n33289;
  reg n33290;
  reg [1:0] n33291;
  reg [31:0] n33292;
  reg n33293;
  reg n33294;
  reg n33295;
  reg n33296;
  reg n33297;
  reg [1:0] n33298;
  reg [1:0] n33299;
  reg [1:0] n33300;
  reg [1:0] n33301;
  reg n33302;
  reg n33303;
  reg [27:0] n33304;
  reg [27:0] n33305;
  reg [16:0] n33306;
  reg [16:0] n33307;
  reg [1:0] n33308;
  assign irp_dma = n33278; //(module output)
  assign dma_on = dmaon; //(module output)
  assign dma_soon = n33279; //(module output)
  assign dma_new_cycles = n33280; //(module output)
  assign dma_first_cycles = n33281; //(module output)
  assign dma_dword_cycles = n33282; //(module output)
  assign dma_torom = n33283; //(module output)
  assign dma_init_cycles = n33284; //(module output)
  assign dma_cycles_adrup = n33285; //(module output)
  assign dma_eepromcount = fullcount; //(module output)
  assign last_dma_out = n33286; //(module output)
  assign last_dma_valid = n33287; //(module output)
  assign dma_bus_adr = n33288; //(module output)
  assign dma_bus_rnw = n33289; //(module output)
  assign dma_bus_ena = n33290; //(module output)
  assign dma_bus_acc = n33291; //(module output)
  assign dma_bus_dout = n33292; //(module output)
  assign is_idle = n32674; //(module output)
  assign tx_savestate_bus = n33267; // (inout - port)
  assign esc_n32541_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n33277; // (inout - port)
  assign esc_n32552_o  = rx_gb_bus; // (inout - read)
  assign sad = esc_isad_dout;
  assign dad = esc_idad_dout;
  assign cnt_l = esc_icnt_l_dout;
  assign cnt_h_dest_addr_control = esc_icnt_h_dest_addr_control_dout;
  assign cnt_h_source_adr_control = esc_icnt_h_source_adr_control_dout;
  assign cnt_h_dma_repeat = esc_icnt_h_dma_repeat_dout;
  assign cnt_h_dma_transfer_type = esc_icnt_h_dma_transfer_type_dout;
  assign cnt_h_game_pak_drq = esc_gdrq_icnt_h_game_pak_drq_dout;
  assign cnt_h_dma_start_timing = esc_icnt_h_dma_start_timing_dout;
  assign cnt_h_irq_on = esc_icnt_h_irq_on_dout;
  assign cnt_h_dma_enable = esc_icnt_h_dma_enable_dout;
  assign enable = n33293;
  assign running = n33294;
  assign waiting = n33295;
  assign first = n33296;
  assign dmaon = n33297;
  assign waitticks = n33298;
  assign dest_addr_control = n33299; // (signal)
  assign source_adr_control = n33300; // (signal)
  assign start_timing = n33301; // (signal)
  assign esc_repeat  = n33302; // (signal)
  assign transfer_type_dw = n33303; // (signal)
  assign addr_source = n33304; // (signal)
  assign addr_target = n33305; // (signal)
  assign count = n33306; // (signal)
  assign fullcount = n33307; // (signal)
  assign state = n33308;
  assign savestate_dmamixed_back = n33265; // (signal)
  eprocreg_gba_Barch_0_928ebfdbeb8d5a3d0cfd62efd0516b39088df2b0 gdrq_icnt_h_game_pak_drq (
    .clk(clk100),
    .din(cnt_h_game_pak_drq),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32614),
    .dout(esc_gdrq_icnt_h_game_pak_drq_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d29cdd177eec35aefadd2496e431c87a57789cc2 isad (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32617),
    .dout(esc_isad_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_efb8c03ecc22607419edfcd5bbbfd3689a5bb7cd idad (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32621),
    .dout(esc_idad_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_6b5c227e8932737e30a5e6687c3c066203eec926 icnt_l (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32625),
    .dout(esc_icnt_l_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_1fc4cd7529f5dd58d65914f699cef55ef899d961 icnt_h_dest_addr_control (
    .clk(clk100),
    .din(cnt_h_dest_addr_control),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32629),
    .dout(esc_icnt_h_dest_addr_control_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_8a82a660cf91a060386bb3cabd46644c215933bd icnt_h_source_adr_control (
    .clk(clk100),
    .din(cnt_h_source_adr_control),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32632),
    .dout(esc_icnt_h_source_adr_control_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_4459e92bfaca4fafea19a0c0e13b0a0db5f7c7be icnt_h_dma_repeat (
    .clk(clk100),
    .din(cnt_h_dma_repeat),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32635),
    .dout(esc_icnt_h_dma_repeat_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_39e59387038f1e52350ea03b05959c6ae54ddc96 icnt_h_dma_transfer_type (
    .clk(clk100),
    .din(cnt_h_dma_transfer_type),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32638),
    .dout(esc_icnt_h_dma_transfer_type_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_f7f47853ad0db77e4f507e33cfe4b7a661784895 icnt_h_dma_start_timing (
    .clk(clk100),
    .din(cnt_h_dma_start_timing),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32641),
    .dout(esc_icnt_h_dma_start_timing_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_ddeb02f055a04f5f059fadf8ce2d6819d2805489 icnt_h_irq_on (
    .clk(clk100),
    .din(cnt_h_irq_on),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32644),
    .dout(esc_icnt_h_irq_on_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_cb4fa49241b6940fe947070897f5af645d6e77d2 icnt_h_dma_enable (
    .clk(clk100),
    .din(enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n32647),
    .dout(esc_icnt_h_dma_enable_dout ),
    .written(cnt_h_dma_enable_written),
    .bena());
  eprocreg_gba_Barch_3_79eed19c81221a7509b3c925e4d30518249a226b isavestate_dmasource (
    .clk(clk100),
    .din(addr_source),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n32651),
    .dout(savestate_dmasource),
    .written(),
    .bena());
  eprocreg_gba_Barch_3_55ad2e8214690ffd38543a150fc01185d542cf6f isavestate_dmatarget (
    .clk(clk100),
    .din(addr_target),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n32654),
    .dout(savestate_dmatarget),
    .written(),
    .bena());
  eprocreg_gba_Barch_3_eade57f1e29ea3df9127781a8db04b52b4db8582 isavestate_dmamixed (
    .clk(clk100),
    .din(savestate_dmamixed_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n32657),
    .dout(savestate_dmamixed),
    .written(),
    .bena());
  assign n32661 = {30'b0, waitticks};  // uext
  assign n32663 = $signed(n32661) > $signed(32'b00000000000000000000000000000000);
  assign n32664 = running | n32663;
  assign n32665 = n32664 ? 1'b1 : 1'b0;
  assign n32673 = state == 2'b00;
  assign n32674 = n32673 ? 1'b1 : 1'b0;
  assign n32679 = savestate_dmamixed[16:0]; // extract
  assign n32680 = savestate_dmamixed[17]; // extract
  assign n32681 = savestate_dmamixed[18]; // extract
  assign n32682 = savestate_dmamixed[19]; // extract
  assign n32683 = savestate_dmamixed[20]; // extract
  assign n32684 = savestate_dmamixed[22:21]; // extract
  assign n32686 = savestate_dmamixed[24:23]; // extract
  assign n32688 = savestate_dmamixed[26:25]; // extract
  assign n32690 = savestate_dmamixed[27]; // extract
  assign n32691 = savestate_dmamixed[28]; // extract
  assign n32692 = savestate_dmamixed[30]; // extract
  assign n32693 = ~loading_savestate;
  assign n32694 = n32693 & cnt_h_dma_enable_written;
  assign n32696 = cnt_h_dma_enable == 1'b0;
  assign n32698 = n32732 ? 1'b0 : running;
  assign n32700 = n32696 ? 1'b0 : waiting;
  assign n32702 = n32734 ? 1'b0 : dmaon;
  assign n32704 = enable == 1'b0;
  assign n32706 = cnt_h_dma_enable == 1'b1;
  assign n32707 = n32706 & n32704;
  assign n32711 = sad[27:0]; // extract
  assign n32712 = dad[27:0]; // extract
  assign n32714 = cnt_l == 16'b0000000000000000;
  assign n32716 = {1'b0, cnt_l};
  assign n32718 = n32714 ? 17'b10000000000000000 : n32716;
  assign n32722 = n32707 ? 1'b1 : n32700;
  assign n32723 = n32735 ? cnt_h_dest_addr_control : dest_addr_control;
  assign n32724 = n32736 ? cnt_h_source_adr_control : source_adr_control;
  assign n32725 = n32737 ? cnt_h_dma_start_timing : start_timing;
  assign n32726 = n32738 ? cnt_h_dma_repeat : esc_repeat ;
  assign n32727 = n32739 ? cnt_h_dma_transfer_type : transfer_type_dw;
  assign n32728 = n32740 ? n32711 : addr_source;
  assign n32729 = n32741 ? n32712 : addr_target;
  assign n32730 = n32742 ? n32718 : count;
  assign n32731 = n32694 ? cnt_h_dma_enable : enable;
  assign n32732 = n32696 & n32694;
  assign n32733 = n32694 ? n32722 : waiting;
  assign n32734 = n32696 & n32694;
  assign n32735 = n32707 & n32694;
  assign n32736 = n32707 & n32694;
  assign n32737 = n32707 & n32694;
  assign n32738 = n32707 & n32694;
  assign n32739 = n32707 & n32694;
  assign n32740 = n32707 & n32694;
  assign n32741 = n32707 & n32694;
  assign n32742 = n32707 & n32694;
  assign n32744 = enable == 1'b1;
  assign n32745 = {30'b0, start_timing};  // uext
  assign n32747 = n32745 == 32'b00000000000000000000000000000000;
  assign n32748 = {30'b0, start_timing};  // uext
  assign n32750 = n32748 == 32'b00000000000000000000000000000001;
  assign n32751 = vblank_trigger & n32750;
  assign n32752 = n32747 | n32751;
  assign n32753 = {30'b0, start_timing};  // uext
  assign n32755 = n32753 == 32'b00000000000000000000000000000010;
  assign n32756 = hblank_trigger & n32755;
  assign n32757 = n32752 | n32756;
  assign n32758 = {30'b0, start_timing};  // uext
  assign n32760 = n32758 == 32'b00000000000000000000000000000011;
  assign n32761 = sound_dma_req & n32760;
  assign n32762 = n32757 | n32761;
  assign n32763 = {30'b0, start_timing};  // uext
  assign n32765 = n32763 == 32'b00000000000000000000000000000011;
  assign n32766 = videodma_start & n32765;
  assign n32767 = n32762 | n32766;
  assign n32769 = n32777 ? 1'b1 : n33279;
  assign n32771 = n32778 ? 1'b0 : n32733;
  assign n32773 = n32779 ? 1'b1 : first;
  assign n32775 = n32780 ? 2'b11 : waitticks;
  assign n32776 = n33180 ? count : fullcount;
  assign n32777 = n32767 & waiting;
  assign n32778 = n32767 & waiting;
  assign n32779 = n32767 & waiting;
  assign n32780 = n32767 & waiting;
  assign n32781 = n32767 & waiting;
  assign n32782 = {30'b0, start_timing};  // uext
  assign n32784 = n32782 == 32'b00000000000000000000000000000011;
  assign n32785 = videodma_stop & n32784;
  assign n32787 = n32785 ? 1'b0 : n32731;
  assign n32788 = {30'b0, waitticks};  // uext
  assign n32790 = $signed(n32788) > $signed(32'b00000000000000000000000000000000);
  assign n32792 = {6'b0, waitticks};  // uext
  assign n32793 = $unsigned(new_cycles) >= $unsigned(n32792);
  assign n32794 = {30'b0, waitticks};  // uext
  assign n32795 = {23'b0, new_cycles};  // uext
  assign n32796 = {1'b0, n32795};  // uext
  assign n32797 = n32794 - n32796;
  assign n32798 = n32797[1:0];  // trunc
  assign n32800 = n32814 ? 1'b0 : n32769;
  assign n32802 = n32815 ? 1'b1 : n32698;
  assign n32804 = n32816 ? 1'b1 : n32702;
  assign n32806 = n32793 ? 2'b00 : n32798;
  assign n32808 = n32818 ? 2'b00 : state;
  assign n32809 = n32793 & new_cycles_valid;
  assign n32810 = n32793 & new_cycles_valid;
  assign n32811 = n32793 & new_cycles_valid;
  assign n32812 = n32817 ? n32806 : n32775;
  assign n32813 = n32793 & new_cycles_valid;
  assign n32814 = n32809 & n32790;
  assign n32815 = n32810 & n32790;
  assign n32816 = n32811 & n32790;
  assign n32817 = new_cycles_valid & n32790;
  assign n32818 = n32813 & n32790;
  assign n32819 = ~lowprio_pending;
  assign n32822 = n32819 ? 1'b1 : 1'b0;
  assign n32824 = allow_on ? n32822 : 1'b0;
  assign n32826 = allow_on ? 2'b01 : n32808;
  assign n32828 = state == 2'b00;
  assign n32829 = ~n33284;
  assign n32830 = n32829 & allow_on;
  assign n32831 = addr_source[27:2]; // extract
  assign n32833 = {n32831, 2'b00};
  assign n32834 = addr_source[27:1]; // extract
  assign n32836 = {n32834, 1'b0};
  assign n32837 = transfer_type_dw ? n32833 : n32836;
  assign n32840 = transfer_type_dw ? 2'b10 : 2'b01;
  assign n32842 = count - 17'b00000000000000001;
  assign n32843 = addr_source[27:24]; // extract
  assign n32844 = addr_source[27]; // extract
  assign n32845 = ~n32844;
  assign n32846 = addr_target[27]; // extract
  assign n32847 = n32846 & n32845;
  assign n32850 = n32847 ? 1'b1 : 1'b0;
  assign n32853 = n32830 ? 1'b1 : 1'b0;
  assign n32855 = n32830 ? first : 1'b0;
  assign n32857 = n32830 ? transfer_type_dw : 1'b0;
  assign n32859 = n32830 ? n32850 : 1'b0;
  assign n32861 = n32830 ? n32843 : 4'b0000;
  assign n32862 = n32830 ? n32837 : n33288;
  assign n32864 = n32830 ? 1'b1 : n33289;
  assign n32867 = n32830 ? 1'b1 : 1'b0;
  assign n32868 = n32830 ? n32840 : n33291;
  assign n32870 = n32830 ? 1'b0 : n32773;
  assign n32871 = n32830 ? n32842 : n32730;
  assign n32873 = n32830 ? 2'b10 : n32808;
  assign n32875 = state == 2'b01;
  assign n32876 = addr_target[27:2]; // extract
  assign n32878 = {n32876, 2'b00};
  assign n32879 = addr_target[27:1]; // extract
  assign n32881 = {n32879, 1'b0};
  assign n32882 = transfer_type_dw ? n32878 : n32881;
  assign n32884 = $unsigned(addr_source) >= $unsigned(28'b0010000000000000000000000000);
  assign n32885 = ~dma_bus_unread;
  assign n32886 = n32885 & n32884;
  assign n32887 = dma_bus_din[15:0]; // extract
  assign n32888 = dma_bus_din[15:0]; // extract
  assign n32889 = {n32887, n32888};
  assign n32890 = transfer_type_dw ? dma_bus_din : n32889;
  assign n32891 = n32992 ? n32890 : n33286;
  assign n32894 = n32886 ? 1'b1 : 1'b0;
  assign n32895 = n32886 ? dma_bus_din : last_dma_in;
  assign n32896 = {30'b0, source_adr_control};  // uext
  assign n32898 = n32896 == 32'b00000000000000000000000000000000;
  assign n32899 = {30'b0, source_adr_control};  // uext
  assign n32901 = n32899 == 32'b00000000000000000000000000000011;
  assign n32902 = n32898 | n32901;
  assign n32904 = $unsigned(addr_source) >= $unsigned(28'b1000000000000000000000000000);
  assign n32906 = $unsigned(addr_source) < $unsigned(28'b1110000000000000000000000000);
  assign n32907 = n32906 & n32904;
  assign n32908 = n32902 | n32907;
  assign n32910 = addr_source + 28'b0000000000000000000000000100;
  assign n32911 = {30'b0, source_adr_control};  // uext
  assign n32913 = n32911 == 32'b00000000000000000000000000000001;
  assign n32915 = addr_source - 28'b0000000000000000000000000100;
  assign n32916 = n32913 ? n32915 : n32728;
  assign n32917 = n32908 ? n32910 : n32916;
  assign n32918 = {30'b0, dest_addr_control};  // uext
  assign n32920 = n32918 == 32'b00000000000000000000000000000000;
  assign n32921 = {30'b0, dest_addr_control};  // uext
  assign n32923 = n32921 == 32'b00000000000000000000000000000011;
  assign n32924 = {30'b0, start_timing};  // uext
  assign n32926 = n32924 != 32'b00000000000000000000000000000011;
  assign n32927 = n32926 & n32923;
  assign n32928 = n32920 | n32927;
  assign n32930 = addr_target + 28'b0000000000000000000000000100;
  assign n32931 = {30'b0, dest_addr_control};  // uext
  assign n32933 = n32931 == 32'b00000000000000000000000000000001;
  assign n32935 = addr_target - 28'b0000000000000000000000000100;
  assign n32936 = n32933 ? n32935 : n32729;
  assign n32937 = n32928 ? n32930 : n32936;
  assign n32938 = {30'b0, source_adr_control};  // uext
  assign n32940 = n32938 == 32'b00000000000000000000000000000000;
  assign n32941 = {30'b0, source_adr_control};  // uext
  assign n32943 = n32941 == 32'b00000000000000000000000000000011;
  assign n32944 = n32940 | n32943;
  assign n32946 = $unsigned(addr_source) >= $unsigned(28'b1000000000000000000000000000);
  assign n32948 = $unsigned(addr_source) < $unsigned(28'b1110000000000000000000000000);
  assign n32949 = n32948 & n32946;
  assign n32950 = n32944 | n32949;
  assign n32952 = addr_source + 28'b0000000000000000000000000010;
  assign n32953 = {30'b0, source_adr_control};  // uext
  assign n32955 = n32953 == 32'b00000000000000000000000000000001;
  assign n32957 = addr_source - 28'b0000000000000000000000000010;
  assign n32958 = n32955 ? n32957 : n32728;
  assign n32959 = n32950 ? n32952 : n32958;
  assign n32960 = {30'b0, dest_addr_control};  // uext
  assign n32962 = n32960 == 32'b00000000000000000000000000000000;
  assign n32963 = {30'b0, dest_addr_control};  // uext
  assign n32965 = n32963 == 32'b00000000000000000000000000000011;
  assign n32966 = {30'b0, start_timing};  // uext
  assign n32968 = n32966 != 32'b00000000000000000000000000000011;
  assign n32969 = n32968 & n32965;
  assign n32970 = n32962 | n32969;
  assign n32972 = addr_target + 28'b0000000000000000000000000010;
  assign n32973 = {30'b0, dest_addr_control};  // uext
  assign n32975 = n32973 == 32'b00000000000000000000000000000001;
  assign n32977 = addr_target - 28'b0000000000000000000000000010;
  assign n32978 = n32975 ? n32977 : n32729;
  assign n32979 = n32970 ? n32972 : n32978;
  assign n32980 = transfer_type_dw ? n32917 : n32959;
  assign n32981 = transfer_type_dw ? n32937 : n32979;
  assign n32982 = addr_target[27:24]; // extract
  assign n32985 = dma_bus_done ? 1'b1 : 1'b0;
  assign n32987 = dma_bus_done ? first : 1'b0;
  assign n32989 = dma_bus_done ? transfer_type_dw : 1'b0;
  assign n32991 = dma_bus_done ? n32982 : 4'b0000;
  assign n32992 = n32886 & dma_bus_done;
  assign n32994 = dma_bus_done ? n32894 : 1'b0;
  assign n32995 = dma_bus_done ? n32882 : n33288;
  assign n32997 = dma_bus_done ? 1'b0 : n33289;
  assign n33000 = dma_bus_done ? 1'b1 : 1'b0;
  assign n33001 = dma_bus_done ? n32895 : n33292;
  assign n33002 = dma_bus_done ? n32980 : n32728;
  assign n33003 = dma_bus_done ? n32981 : n32729;
  assign n33005 = dma_bus_done ? 2'b11 : n32808;
  assign n33007 = state == 2'b10;
  assign n33009 = count == 17'b00000000000000000;
  assign n33010 = {30'b0, start_timing};  // uext
  assign n33012 = n33010 != 32'b00000000000000000000000000000000;
  assign n33013 = n33012 & esc_repeat ;
  assign n33018 = cnt_l == 16'b0000000000000000;
  assign n33020 = {1'b0, cnt_l};
  assign n33022 = n33018 ? 17'b10000000000000000 : n33020;
  assign n33023 = {30'b0, dest_addr_control};  // uext
  assign n33025 = n33023 == 32'b00000000000000000000000000000011;
  assign n33026 = dad[27:0]; // extract
  assign n33027 = n33054 ? n33026 : n32729;
  assign n33029 = n33013 ? n32787 : 1'b0;
  assign n33031 = n33052 ? 1'b1 : n32771;
  assign n33032 = n33025 & n33013;
  assign n33033 = n33055 ? n33022 : n32730;
  assign n33035 = n33009 ? cnt_h_irq_on : 1'b0;
  assign n33036 = n33050 ? n33029 : n32787;
  assign n33038 = n33051 ? 1'b0 : n32802;
  assign n33039 = n33013 & n33009;
  assign n33041 = n33053 ? 1'b0 : n32804;
  assign n33042 = n33032 & n33009;
  assign n33043 = n33013 & n33009;
  assign n33046 = n33009 ? 2'b00 : 2'b01;
  assign n33049 = dma_bus_done ? n33035 : 1'b0;
  assign n33050 = n33009 & dma_bus_done;
  assign n33051 = n33009 & dma_bus_done;
  assign n33052 = n33039 & dma_bus_done;
  assign n33053 = n33009 & dma_bus_done;
  assign n33054 = n33042 & dma_bus_done;
  assign n33055 = n33043 & dma_bus_done;
  assign n33056 = dma_bus_done ? n33046 : n32808;
  assign n33058 = state == 2'b11;
  assign n33059 = {n33058, n33007, n32875, n32828};
  always @*
    case (n33059)
      4'b1000: n33062 = n33049;
      4'b0100: n33062 = 1'b0;
      4'b0010: n33062 = 1'b0;
      4'b0001: n33062 = 1'b0;
      default: n33062 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33065 = 1'b0;
      4'b0100: n33065 = n32985;
      4'b0010: n33065 = n32853;
      4'b0001: n33065 = 1'b0;
      default: n33065 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33068 = 1'b0;
      4'b0100: n33068 = n32987;
      4'b0010: n33068 = n32855;
      4'b0001: n33068 = 1'b0;
      default: n33068 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33071 = 1'b0;
      4'b0100: n33071 = n32989;
      4'b0010: n33071 = n32857;
      4'b0001: n33071 = 1'b0;
      default: n33071 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33074 = 1'b0;
      4'b0100: n33074 = 1'b0;
      4'b0010: n33074 = n32859;
      4'b0001: n33074 = 1'b0;
      default: n33074 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33077 = 1'b0;
      4'b0100: n33077 = 1'b0;
      4'b0010: n33077 = 1'b0;
      4'b0001: n33077 = n32824;
      default: n33077 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33080 = 4'b0000;
      4'b0100: n33080 = n32991;
      4'b0010: n33080 = n32861;
      4'b0001: n33080 = 4'b0000;
      default: n33080 = 4'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33082 = n33286;
      4'b0100: n33082 = n32891;
      4'b0010: n33082 = n33286;
      4'b0001: n33082 = n33286;
      default: n33082 = 32'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33085 = 1'b0;
      4'b0100: n33085 = n32994;
      4'b0010: n33085 = 1'b0;
      4'b0001: n33085 = 1'b0;
      default: n33085 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33087 = n33288;
      4'b0100: n33087 = n32995;
      4'b0010: n33087 = n32862;
      4'b0001: n33087 = n33288;
      default: n33087 = 28'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33089 = n33289;
      4'b0100: n33089 = n32997;
      4'b0010: n33089 = n32864;
      4'b0001: n33089 = n33289;
      default: n33089 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33092 = 1'b0;
      4'b0100: n33092 = n33000;
      4'b0010: n33092 = n32867;
      4'b0001: n33092 = 1'b0;
      default: n33092 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33094 = n33291;
      4'b0100: n33094 = n33291;
      4'b0010: n33094 = n32868;
      4'b0001: n33094 = n33291;
      default: n33094 = 2'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33096 = n33292;
      4'b0100: n33096 = n33001;
      4'b0010: n33096 = n33292;
      4'b0001: n33096 = n33292;
      default: n33096 = 32'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33098 = n33036;
      4'b0100: n33098 = n32787;
      4'b0010: n33098 = n32787;
      4'b0001: n33098 = n32787;
      default: n33098 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33100 = n33038;
      4'b0100: n33100 = n32802;
      4'b0010: n33100 = n32802;
      4'b0001: n33100 = n32802;
      default: n33100 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33102 = n33031;
      4'b0100: n33102 = n32771;
      4'b0010: n33102 = n32771;
      4'b0001: n33102 = n32771;
      default: n33102 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33104 = n32773;
      4'b0100: n33104 = n32773;
      4'b0010: n33104 = n32870;
      4'b0001: n33104 = n32773;
      default: n33104 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33106 = n33041;
      4'b0100: n33106 = n32804;
      4'b0010: n33106 = n32804;
      4'b0001: n33106 = n32804;
      default: n33106 = 1'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33108 = n32728;
      4'b0100: n33108 = n33002;
      4'b0010: n33108 = n32728;
      4'b0001: n33108 = n32728;
      default: n33108 = 28'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33110 = n33027;
      4'b0100: n33110 = n33003;
      4'b0010: n33110 = n32729;
      4'b0001: n33110 = n32729;
      default: n33110 = 28'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33112 = n33033;
      4'b0100: n33112 = n32730;
      4'b0010: n33112 = n32871;
      4'b0001: n33112 = n32730;
      default: n33112 = 17'bX;
    endcase
  always @*
    case (n33059)
      4'b1000: n33114 = n33056;
      4'b0100: n33114 = n33005;
      4'b0010: n33114 = n32873;
      4'b0001: n33114 = n32826;
      default: n33114 = 2'bX;
    endcase
  assign n33116 = running ? n33062 : 1'b0;
  assign n33118 = running ? n33065 : 1'b0;
  assign n33120 = running ? n33068 : 1'b0;
  assign n33122 = running ? n33071 : 1'b0;
  assign n33124 = running ? n33074 : 1'b0;
  assign n33126 = running ? n33077 : 1'b0;
  assign n33128 = running ? n33080 : 4'b0000;
  assign n33129 = n33162 ? n33082 : n33286;
  assign n33131 = running ? n33085 : 1'b0;
  assign n33132 = n33165 ? n33087 : n33288;
  assign n33133 = n33166 ? n33089 : n33289;
  assign n33135 = running ? n33092 : 1'b0;
  assign n33136 = n33169 ? n33094 : n33291;
  assign n33137 = n33170 ? n33096 : n33292;
  assign n33138 = running ? n33098 : n32787;
  assign n33139 = running ? n33100 : n32802;
  assign n33140 = running ? n33102 : n32771;
  assign n33141 = running ? n33104 : n32773;
  assign n33142 = running ? n33106 : n32804;
  assign n33143 = n33177 ? n33108 : n32728;
  assign n33144 = n33178 ? n33110 : n32729;
  assign n33145 = n33179 ? n33112 : n32730;
  assign n33146 = running ? n33114 : n32808;
  assign n33148 = n32744 ? n33116 : 1'b0;
  assign n33149 = n32744 ? n32800 : n33279;
  assign n33151 = n32744 ? n33118 : 1'b0;
  assign n33153 = n32744 ? n33120 : 1'b0;
  assign n33155 = n32744 ? n33122 : 1'b0;
  assign n33157 = n32744 ? n33124 : 1'b0;
  assign n33159 = n32744 ? n33126 : 1'b0;
  assign n33161 = n32744 ? n33128 : 4'b0000;
  assign n33162 = running & n32744;
  assign n33164 = n32744 ? n33131 : 1'b0;
  assign n33165 = running & n32744;
  assign n33166 = running & n32744;
  assign n33168 = n32744 ? n33135 : 1'b0;
  assign n33169 = running & n32744;
  assign n33170 = running & n32744;
  assign n33171 = n32744 ? n33138 : n32731;
  assign n33172 = n32744 ? n33139 : n32698;
  assign n33173 = n32744 ? n33140 : n32733;
  assign n33174 = n32744 ? n33141 : first;
  assign n33175 = n32744 ? n33142 : n32702;
  assign n33176 = n32744 ? n32812 : waitticks;
  assign n33177 = running & n32744;
  assign n33178 = running & n32744;
  assign n33179 = running & n32744;
  assign n33180 = n32781 & n32744;
  assign n33181 = n32744 ? n33146 : state;
  assign n33183 = reset ? 1'b0 : n33148;
  assign n33185 = reset ? n33279 : n33149;
  assign n33187 = reset ? 1'b0 : n33151;
  assign n33190 = reset ? 1'b0 : n33153;
  assign n33193 = reset ? 1'b0 : n33155;
  assign n33196 = reset ? 1'b0 : n33157;
  assign n33199 = reset ? 1'b0 : n33159;
  assign n33202 = reset ? 4'b0000 : n33161;
  assign n33204 = reset ? n33286 : n33129;
  assign n33206 = reset ? 1'b0 : n33164;
  assign n33208 = reset ? n33288 : n33132;
  assign n33209 = reset ? n33289 : n33133;
  assign n33211 = reset ? 1'b0 : n33168;
  assign n33213 = reset ? n33291 : n33136;
  assign n33214 = reset ? n33292 : n33137;
  assign n33215 = reset ? n32680 : n33171;
  assign n33216 = reset ? n32681 : n33172;
  assign n33217 = reset ? n32682 : n33173;
  assign n33218 = reset ? n32683 : n33174;
  assign n33219 = reset ? n32692 : n33175;
  assign n33221 = reset ? 2'b00 : n33176;
  assign n33222 = reset ? n32684 : n32723;
  assign n33223 = reset ? n32686 : n32724;
  assign n33224 = reset ? n32688 : n32725;
  assign n33225 = reset ? n32690 : n32726;
  assign n33226 = reset ? n32691 : n32727;
  assign n33227 = reset ? savestate_dmasource : n33143;
  assign n33228 = reset ? savestate_dmatarget : n33144;
  assign n33229 = reset ? n32679 : n33145;
  assign n33230 = reset ? fullcount : n32776;
  assign n33232 = reset ? 2'b00 : n33181;
  assign n33265 = {dmaon, 1'b0, transfer_type_dw, esc_repeat , start_timing, source_adr_control, dest_addr_control, first, waiting, n32665, enable, count};
  assign n33266 = n32651 | n32654;
  assign n33267 = n33266 | n32657;
  assign n33268 = n32614 | n32617;
  assign n33269 = n33268 | n32621;
  assign n33270 = n33269 | n32625;
  assign n33271 = n33270 | n32629;
  assign n33272 = n33271 | n32632;
  assign n33273 = n33272 | n32635;
  assign n33274 = n33273 | n32638;
  assign n33275 = n33274 | n32641;
  assign n33276 = n33275 | n32644;
  assign n33277 = n33276 | n32647;
  always @(posedge clk100)
    n33278 <= n33183;
  initial
    n33278 = 1'b0;
  always @(posedge clk100)
    n33279 <= n33185;
  initial
    n33279 = 1'b0;
  always @(posedge clk100)
    n33280 <= n33187;
  initial
    n33280 = 1'b0;
  always @(posedge clk100)
    n33281 <= n33190;
  initial
    n33281 = 1'b0;
  always @(posedge clk100)
    n33282 <= n33193;
  initial
    n33282 = 1'b0;
  always @(posedge clk100)
    n33283 <= n33196;
  initial
    n33283 = 1'b0;
  always @(posedge clk100)
    n33284 <= n33199;
  initial
    n33284 = 1'b0;
  always @(posedge clk100)
    n33285 <= n33202;
  initial
    n33285 = 4'b0000;
  always @(posedge clk100)
    n33286 <= n33204;
  initial
    n33286 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n33287 <= n33206;
  initial
    n33287 = 1'b0;
  always @(posedge clk100)
    n33288 <= n33208;
  initial
    n33288 = 28'b0000000000000000000000000000;
  always @(posedge clk100)
    n33289 <= n33209;
  initial
    n33289 = 1'b0;
  always @(posedge clk100)
    n33290 <= n33211;
  initial
    n33290 = 1'b0;
  always @(posedge clk100)
    n33291 <= n33213;
  initial
    n33291 = 2'b00;
  always @(posedge clk100)
    n33292 <= n33214;
  initial
    n33292 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n33293 <= n33215;
  initial
    n33293 = 1'b0;
  always @(posedge clk100)
    n33294 <= n33216;
  initial
    n33294 = 1'b0;
  always @(posedge clk100)
    n33295 <= n33217;
  initial
    n33295 = 1'b0;
  always @(posedge clk100)
    n33296 <= n33218;
  initial
    n33296 = 1'b0;
  always @(posedge clk100)
    n33297 <= n33219;
  initial
    n33297 = 1'b0;
  always @(posedge clk100)
    n33298 <= n33221;
  initial
    n33298 = 2'b00;
  always @(posedge clk100)
    n33299 <= n33222;
  always @(posedge clk100)
    n33300 <= n33223;
  always @(posedge clk100)
    n33301 <= n33224;
  always @(posedge clk100)
    n33302 <= n33225;
  always @(posedge clk100)
    n33303 <= n33226;
  always @(posedge clk100)
    n33304 <= n33227;
  always @(posedge clk100)
    n33305 <= n33228;
  always @(posedge clk100)
    n33306 <= n33229;
  always @(posedge clk100)
    n33307 <= n33230;
  always @(posedge clk100)
    n33308 <= n33232;
  initial
    n33308 = 2'b00;
  initial n33299 = 0;
  initial n33300 = 0;
  initial n33301 = 0;
  initial n33302 = 0;
  initial n33303 = 0;
  initial n33304 = 0;
  initial n33305 = 0;
  initial n33306 = 0;
  initial n33307 = 0;
endmodule

module gba_dma_module_Barch_2_8212b1ea05c2aef2d058e6e5835a54c23052f29e
  (input  clk100,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output irp_dma,
   output dma_on,
   input  allow_on,
   output dma_soon,
   input  lowprio_pending,
   input  sound_dma_req,
   input  hblank_trigger,
   input  vblank_trigger,
   input  videodma_start,
   input  videodma_stop,
   output dma_new_cycles,
   output dma_first_cycles,
   output dma_dword_cycles,
   output dma_torom,
   output dma_init_cycles,
   output [3:0] dma_cycles_adrup,
   output [16:0] dma_eepromcount,
   output [31:0] last_dma_out,
   output last_dma_valid,
   input  [31:0] last_dma_in,
   output [27:0] dma_bus_adr,
   output dma_bus_rnw,
   output dma_bus_ena,
   output [1:0] dma_bus_acc,
   output [31:0] dma_bus_dout,
   input  [31:0] dma_bus_din,
   input  dma_bus_done,
   input  dma_bus_unread,
   output is_idle);
  wire [101:0] esc_n31754_o ;
  wire [31:0] n31755;
  wire [31:0] n31756;
  wire [27:0] n31757;
  wire n31758;
  wire n31759;
  wire n31760;
  wire [1:0] n31761;
  wire [3:0] n31762;
  wire n31763;
  wire [101:0] esc_n31765_o ;
  wire [31:0] n31766;
  wire [31:0] n31767;
  wire [27:0] n31768;
  wire n31769;
  wire n31770;
  wire n31771;
  wire [1:0] n31772;
  wire [3:0] n31773;
  wire n31774;
  wire [31:0] sad;
  wire [31:0] dad;
  wire [15:0] cnt_l;
  wire [1:0] cnt_h_dest_addr_control;
  wire [1:0] cnt_h_source_adr_control;
  wire cnt_h_dma_repeat;
  wire cnt_h_dma_transfer_type;
  wire [1:0] cnt_h_dma_start_timing;
  wire cnt_h_irq_on;
  wire cnt_h_dma_enable;
  wire cnt_h_dma_enable_written;
  wire enable;
  wire running;
  wire waiting;
  wire first;
  wire dmaon;
  wire [1:0] waitticks;
  wire [1:0] dest_addr_control;
  wire [1:0] source_adr_control;
  wire [1:0] start_timing;
  wire esc_repeat ;
  wire transfer_type_dw;
  wire [27:0] addr_source;
  wire [27:0] addr_target;
  wire [16:0] count;
  wire [16:0] fullcount;
  wire [1:0] state;
  wire [27:0] savestate_dmasource;
  wire [27:0] savestate_dmatarget;
  wire [30:0] savestate_dmamixed;
  wire [30:0] savestate_dmamixed_back;
  wire [31:0] esc_isad_dout ;
  wire esc_isad_written ;
  wire [3:0] esc_isad_bena ;
  wire [101:0] n31827;
  localparam [31:0] n31829 = 32'b00000000000000000000000000000000;
  wire [31:0] esc_idad_dout ;
  wire esc_idad_written ;
  wire [3:0] esc_idad_bena ;
  wire [101:0] n31831;
  localparam [31:0] n31833 = 32'b00000000000000000000000000000000;
  wire [15:0] esc_icnt_l_dout ;
  wire esc_icnt_l_written ;
  wire [3:0] esc_icnt_l_bena ;
  wire [101:0] n31835;
  localparam [15:0] n31837 = 16'b0000000000000000;
  wire [1:0] esc_icnt_h_dest_addr_control_dout ;
  wire esc_icnt_h_dest_addr_control_written ;
  wire [3:0] esc_icnt_h_dest_addr_control_bena ;
  wire [101:0] n31839;
  wire [1:0] esc_icnt_h_source_adr_control_dout ;
  wire esc_icnt_h_source_adr_control_written ;
  wire [3:0] esc_icnt_h_source_adr_control_bena ;
  wire [101:0] n31842;
  wire esc_icnt_h_dma_repeat_dout ;
  wire esc_icnt_h_dma_repeat_written ;
  wire [3:0] esc_icnt_h_dma_repeat_bena ;
  wire [101:0] n31845;
  wire esc_icnt_h_dma_transfer_type_dout ;
  wire esc_icnt_h_dma_transfer_type_written ;
  wire [3:0] esc_icnt_h_dma_transfer_type_bena ;
  wire [101:0] n31848;
  wire [1:0] esc_icnt_h_dma_start_timing_dout ;
  wire esc_icnt_h_dma_start_timing_written ;
  wire [3:0] esc_icnt_h_dma_start_timing_bena ;
  wire [101:0] n31851;
  wire esc_icnt_h_irq_on_dout ;
  wire esc_icnt_h_irq_on_written ;
  wire [3:0] esc_icnt_h_irq_on_bena ;
  wire [101:0] n31854;
  wire esc_icnt_h_dma_enable_dout ;
  wire [3:0] esc_icnt_h_dma_enable_bena ;
  wire [101:0] n31857;
  wire esc_isavestate_dmasource_written ;
  wire [3:0] esc_isavestate_dmasource_bena ;
  wire [101:0] n31861;
  wire esc_isavestate_dmatarget_written ;
  wire [3:0] esc_isavestate_dmatarget_bena ;
  wire [101:0] n31864;
  wire esc_isavestate_dmamixed_written ;
  wire [3:0] esc_isavestate_dmamixed_bena ;
  wire [101:0] n31867;
  wire [31:0] n31871;
  wire n31873;
  wire n31874;
  wire n31875;
  wire n31883;
  wire n31884;
  wire [16:0] n31889;
  wire n31890;
  wire n31891;
  wire n31892;
  wire n31893;
  wire [1:0] n31894;
  wire [1:0] n31896;
  wire [1:0] n31898;
  wire n31900;
  wire n31901;
  wire n31902;
  wire n31903;
  wire n31904;
  wire n31906;
  wire n31908;
  wire n31910;
  wire n31912;
  wire n31914;
  wire n31916;
  wire n31917;
  wire [27:0] n31921;
  wire [26:0] n31924;
  wire [13:0] n31925;
  wire n31927;
  wire [13:0] n31928;
  wire [16:0] n31930;
  wire [16:0] n31932;
  wire n31934;
  wire n31936;
  wire [1:0] n31938;
  wire n31940;
  wire [16:0] n31942;
  wire n31944;
  wire [1:0] n31945;
  wire [1:0] n31946;
  wire [1:0] n31947;
  wire n31948;
  wire n31949;
  wire [27:0] n31950;
  wire [27:0] n31951;
  wire [27:0] n31952;
  wire [16:0] n31953;
  wire n31954;
  wire n31955;
  wire n31956;
  wire n31957;
  wire n31958;
  wire n31959;
  wire n31960;
  wire n31961;
  wire n31962;
  wire n31963;
  wire n31964;
  wire n31965;
  wire n31967;
  wire [31:0] n31968;
  wire n31970;
  wire [31:0] n31971;
  wire n31973;
  wire n31974;
  wire n31975;
  wire [31:0] n31976;
  wire n31978;
  wire n31979;
  wire n31980;
  wire [31:0] n31981;
  wire n31983;
  wire n31984;
  wire n31985;
  wire [31:0] n31986;
  wire n31988;
  wire n31989;
  wire n31990;
  wire n31992;
  wire n31994;
  wire n31996;
  wire [1:0] n31998;
  wire [16:0] n31999;
  wire n32000;
  wire n32001;
  wire n32002;
  wire n32003;
  wire n32004;
  wire [31:0] n32005;
  wire n32007;
  wire n32008;
  wire n32010;
  wire [31:0] n32011;
  wire n32013;
  wire [7:0] n32015;
  wire n32016;
  wire [31:0] n32017;
  wire [30:0] n32018;
  wire [31:0] n32019;
  wire [31:0] n32020;
  wire [1:0] n32021;
  wire n32023;
  wire n32025;
  wire n32027;
  wire [1:0] n32029;
  wire [1:0] n32031;
  wire n32032;
  wire n32033;
  wire n32034;
  wire [1:0] n32035;
  wire n32036;
  wire n32037;
  wire n32038;
  wire n32039;
  wire n32040;
  wire n32041;
  wire n32042;
  wire n32045;
  wire n32047;
  wire [1:0] n32049;
  wire n32051;
  wire n32052;
  wire n32053;
  wire [25:0] n32054;
  wire [27:0] n32056;
  wire [26:0] n32057;
  wire [27:0] n32059;
  wire [27:0] n32060;
  wire [1:0] n32063;
  wire [16:0] n32065;
  wire [3:0] n32066;
  wire n32067;
  wire n32068;
  wire n32069;
  wire n32070;
  wire n32073;
  wire n32076;
  wire n32078;
  wire n32080;
  wire n32082;
  wire [3:0] n32084;
  wire [27:0] n32085;
  wire n32087;
  wire n32090;
  wire [1:0] n32091;
  wire n32093;
  wire [16:0] n32094;
  wire [1:0] n32096;
  wire n32098;
  wire [25:0] n32099;
  wire [27:0] n32101;
  wire [26:0] n32102;
  wire [27:0] n32104;
  wire [27:0] n32105;
  wire n32107;
  wire n32108;
  wire n32109;
  wire [15:0] n32110;
  wire [15:0] n32111;
  wire [31:0] n32112;
  wire [31:0] n32113;
  wire [31:0] n32114;
  wire n32117;
  wire [31:0] n32118;
  wire [31:0] n32119;
  wire n32121;
  wire [31:0] n32122;
  wire n32124;
  wire n32125;
  wire n32127;
  wire n32129;
  wire n32130;
  wire n32131;
  wire [27:0] n32133;
  wire [31:0] n32134;
  wire n32136;
  wire [27:0] n32138;
  wire [27:0] n32139;
  wire [27:0] n32140;
  wire [31:0] n32141;
  wire n32143;
  wire [31:0] n32144;
  wire n32146;
  wire [31:0] n32147;
  wire n32149;
  wire n32150;
  wire n32151;
  wire [27:0] n32153;
  wire [31:0] n32154;
  wire n32156;
  wire [27:0] n32158;
  wire [27:0] n32159;
  wire [27:0] n32160;
  wire [31:0] n32161;
  wire n32163;
  wire [31:0] n32164;
  wire n32166;
  wire n32167;
  wire n32169;
  wire n32171;
  wire n32172;
  wire n32173;
  wire [27:0] n32175;
  wire [31:0] n32176;
  wire n32178;
  wire [27:0] n32180;
  wire [27:0] n32181;
  wire [27:0] n32182;
  wire [31:0] n32183;
  wire n32185;
  wire [31:0] n32186;
  wire n32188;
  wire [31:0] n32189;
  wire n32191;
  wire n32192;
  wire n32193;
  wire [27:0] n32195;
  wire [31:0] n32196;
  wire n32198;
  wire [27:0] n32200;
  wire [27:0] n32201;
  wire [27:0] n32202;
  wire [27:0] n32203;
  wire [27:0] n32204;
  wire [3:0] n32205;
  wire n32208;
  wire n32210;
  wire n32212;
  wire [3:0] n32214;
  wire n32215;
  wire n32217;
  wire [27:0] n32218;
  wire n32220;
  wire n32223;
  wire [31:0] n32224;
  wire [27:0] n32225;
  wire [27:0] n32226;
  wire [1:0] n32228;
  wire n32230;
  wire n32232;
  wire [31:0] n32233;
  wire n32235;
  wire n32236;
  wire [31:0] n32237;
  wire n32239;
  wire n32241;
  wire [13:0] n32242;
  wire n32244;
  wire [13:0] n32245;
  wire [16:0] n32247;
  wire [16:0] n32249;
  wire [31:0] n32250;
  wire n32252;
  wire [26:0] n32255;
  wire [27:0] n32256;
  wire [27:0] n32257;
  wire [27:0] n32258;
  wire [16:0] n32260;
  wire n32262;
  wire n32264;
  wire [27:0] n32265;
  wire [16:0] n32266;
  wire n32268;
  wire n32269;
  wire n32271;
  wire n32272;
  wire n32274;
  wire n32275;
  wire n32276;
  wire [1:0] n32279;
  wire n32282;
  wire n32283;
  wire n32284;
  wire n32285;
  wire n32286;
  wire n32287;
  wire n32288;
  wire [1:0] n32289;
  wire n32291;
  wire [3:0] n32292;
  reg n32295;
  reg n32298;
  reg n32301;
  reg n32304;
  reg n32307;
  reg n32310;
  reg [3:0] n32313;
  reg [31:0] n32315;
  reg n32318;
  reg [27:0] n32320;
  reg n32322;
  reg n32325;
  reg [1:0] n32327;
  reg [31:0] n32329;
  reg n32331;
  reg n32333;
  reg n32335;
  reg n32337;
  reg n32339;
  reg [27:0] n32341;
  reg [27:0] n32343;
  reg [16:0] n32345;
  reg [1:0] n32347;
  wire n32349;
  wire n32351;
  wire n32353;
  wire n32355;
  wire n32357;
  wire n32359;
  wire [3:0] n32361;
  wire [31:0] n32362;
  wire n32364;
  wire [27:0] n32365;
  wire n32366;
  wire n32368;
  wire [1:0] n32369;
  wire [31:0] n32370;
  wire n32371;
  wire n32372;
  wire n32373;
  wire n32374;
  wire n32375;
  wire [27:0] n32376;
  wire [27:0] n32377;
  wire [16:0] n32378;
  wire [1:0] n32379;
  wire n32381;
  wire n32382;
  wire n32384;
  wire n32386;
  wire n32388;
  wire n32390;
  wire n32392;
  wire [3:0] n32394;
  wire n32395;
  wire n32397;
  wire n32398;
  wire n32399;
  wire n32401;
  wire n32402;
  wire n32403;
  wire n32404;
  wire n32405;
  wire n32406;
  wire n32407;
  wire n32408;
  wire [1:0] n32409;
  wire n32410;
  wire n32411;
  wire n32412;
  wire n32413;
  wire [1:0] n32414;
  wire n32416;
  wire n32418;
  wire n32420;
  wire n32423;
  wire n32426;
  wire n32429;
  wire n32432;
  wire [3:0] n32435;
  wire [31:0] n32437;
  wire n32439;
  wire [27:0] n32441;
  wire n32442;
  wire n32444;
  wire [1:0] n32446;
  wire [31:0] n32447;
  wire n32448;
  wire n32449;
  wire n32450;
  wire n32451;
  wire n32452;
  wire [1:0] n32454;
  wire [1:0] n32455;
  wire [1:0] n32456;
  wire [1:0] n32457;
  wire n32458;
  wire n32459;
  wire [27:0] n32460;
  wire [27:0] n32461;
  wire [16:0] n32462;
  wire [16:0] n32463;
  wire [1:0] n32465;
  wire [30:0] n32498;
  wire [101:0] n32499;
  wire [101:0] n32500;
  wire [101:0] n32501;
  wire [101:0] n32502;
  wire [101:0] n32503;
  wire [101:0] n32504;
  wire [101:0] n32505;
  wire [101:0] n32506;
  wire [101:0] n32507;
  wire [101:0] n32508;
  wire [101:0] n32509;
  reg n32510;
  reg n32511;
  reg n32512;
  reg n32513;
  reg n32514;
  reg n32515;
  reg n32516;
  reg [3:0] n32517;
  reg [31:0] n32518;
  reg n32519;
  reg [27:0] n32520;
  reg n32521;
  reg n32522;
  reg [1:0] n32523;
  reg [31:0] n32524;
  reg n32525;
  reg n32526;
  reg n32527;
  reg n32528;
  reg n32529;
  reg [1:0] n32530;
  reg [1:0] n32531;
  reg [1:0] n32532;
  reg [1:0] n32533;
  reg n32534;
  reg n32535;
  reg [27:0] n32536;
  reg [27:0] n32537;
  reg [16:0] n32538;
  reg [16:0] n32539;
  reg [1:0] n32540;
  assign irp_dma = n32510; //(module output)
  assign dma_on = dmaon; //(module output)
  assign dma_soon = n32511; //(module output)
  assign dma_new_cycles = n32512; //(module output)
  assign dma_first_cycles = n32513; //(module output)
  assign dma_dword_cycles = n32514; //(module output)
  assign dma_torom = n32515; //(module output)
  assign dma_init_cycles = n32516; //(module output)
  assign dma_cycles_adrup = n32517; //(module output)
  assign dma_eepromcount = fullcount; //(module output)
  assign last_dma_out = n32518; //(module output)
  assign last_dma_valid = n32519; //(module output)
  assign dma_bus_adr = n32520; //(module output)
  assign dma_bus_rnw = n32521; //(module output)
  assign dma_bus_ena = n32522; //(module output)
  assign dma_bus_acc = n32523; //(module output)
  assign dma_bus_dout = n32524; //(module output)
  assign is_idle = n31884; //(module output)
  assign tx_savestate_bus = n32500; // (inout - port)
  assign esc_n31754_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n32509; // (inout - port)
  assign esc_n31765_o  = rx_gb_bus; // (inout - read)
  assign sad = esc_isad_dout;
  assign dad = esc_idad_dout;
  assign cnt_l = esc_icnt_l_dout;
  assign cnt_h_dest_addr_control = esc_icnt_h_dest_addr_control_dout;
  assign cnt_h_source_adr_control = esc_icnt_h_source_adr_control_dout;
  assign cnt_h_dma_repeat = esc_icnt_h_dma_repeat_dout;
  assign cnt_h_dma_transfer_type = esc_icnt_h_dma_transfer_type_dout;
  assign cnt_h_dma_start_timing = esc_icnt_h_dma_start_timing_dout;
  assign cnt_h_irq_on = esc_icnt_h_irq_on_dout;
  assign cnt_h_dma_enable = esc_icnt_h_dma_enable_dout;
  assign enable = n32525;
  assign running = n32526;
  assign waiting = n32527;
  assign first = n32528;
  assign dmaon = n32529;
  assign waitticks = n32530;
  assign dest_addr_control = n32531; // (signal)
  assign source_adr_control = n32532; // (signal)
  assign start_timing = n32533; // (signal)
  assign esc_repeat  = n32534; // (signal)
  assign transfer_type_dw = n32535; // (signal)
  assign addr_source = n32536; // (signal)
  assign addr_target = n32537; // (signal)
  assign count = n32538; // (signal)
  assign fullcount = n32539; // (signal)
  assign state = n32540;
  assign savestate_dmamixed_back = n32498; // (signal)
  eprocreg_gba_Barch_0_1394f0b6046238aadf4624f80d46cda8fb9b9e64 isad (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31827),
    .dout(esc_isad_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b09343a3a2c0fd00be265e65f6115dc3abb5c5e0 idad (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31831),
    .dout(esc_idad_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5a7e7f6c2855e4761ec2cd64df234690b13515bb icnt_l (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31835),
    .dout(esc_icnt_l_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_27ac03c2fd21602d7f05312029d7a5d1c99915bb icnt_h_dest_addr_control (
    .clk(clk100),
    .din(cnt_h_dest_addr_control),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31839),
    .dout(esc_icnt_h_dest_addr_control_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b7f7127712a91aa6637c4dea7ff46f17d31c4bcb icnt_h_source_adr_control (
    .clk(clk100),
    .din(cnt_h_source_adr_control),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31842),
    .dout(esc_icnt_h_source_adr_control_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_26af8e62f450e70854504f746f4039ac26fcfe0d icnt_h_dma_repeat (
    .clk(clk100),
    .din(cnt_h_dma_repeat),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31845),
    .dout(esc_icnt_h_dma_repeat_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_70ffca1beb5e167c9115b2801236162642a9567f icnt_h_dma_transfer_type (
    .clk(clk100),
    .din(cnt_h_dma_transfer_type),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31848),
    .dout(esc_icnt_h_dma_transfer_type_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_c78f0bef068f34679cd28cef7333eeec20a2a2cf icnt_h_dma_start_timing (
    .clk(clk100),
    .din(cnt_h_dma_start_timing),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31851),
    .dout(esc_icnt_h_dma_start_timing_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_9e75d0b30f795866ec92d7e22b6d368f551bcfdf icnt_h_irq_on (
    .clk(clk100),
    .din(cnt_h_irq_on),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31854),
    .dout(esc_icnt_h_irq_on_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_f7b3f27bc9aff70b48b5c222a20b7081ab2d92f4 icnt_h_dma_enable (
    .clk(clk100),
    .din(enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31857),
    .dout(esc_icnt_h_dma_enable_dout ),
    .written(cnt_h_dma_enable_written),
    .bena());
  eprocreg_gba_Barch_2_79eed19c81221a7509b3c925e4d30518249a226b isavestate_dmasource (
    .clk(clk100),
    .din(addr_source),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n31861),
    .dout(savestate_dmasource),
    .written(),
    .bena());
  eprocreg_gba_Barch_2_55ad2e8214690ffd38543a150fc01185d542cf6f isavestate_dmatarget (
    .clk(clk100),
    .din(addr_target),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n31864),
    .dout(savestate_dmatarget),
    .written(),
    .bena());
  eprocreg_gba_Barch_2_eade57f1e29ea3df9127781a8db04b52b4db8582 isavestate_dmamixed (
    .clk(clk100),
    .din(savestate_dmamixed_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n31867),
    .dout(savestate_dmamixed),
    .written(),
    .bena());
  assign n31871 = {30'b0, waitticks};  // uext
  assign n31873 = $signed(n31871) > $signed(32'b00000000000000000000000000000000);
  assign n31874 = running | n31873;
  assign n31875 = n31874 ? 1'b1 : 1'b0;
  assign n31883 = state == 2'b00;
  assign n31884 = n31883 ? 1'b1 : 1'b0;
  assign n31889 = savestate_dmamixed[16:0]; // extract
  assign n31890 = savestate_dmamixed[17]; // extract
  assign n31891 = savestate_dmamixed[18]; // extract
  assign n31892 = savestate_dmamixed[19]; // extract
  assign n31893 = savestate_dmamixed[20]; // extract
  assign n31894 = savestate_dmamixed[22:21]; // extract
  assign n31896 = savestate_dmamixed[24:23]; // extract
  assign n31898 = savestate_dmamixed[26:25]; // extract
  assign n31900 = savestate_dmamixed[27]; // extract
  assign n31901 = savestate_dmamixed[28]; // extract
  assign n31902 = savestate_dmamixed[30]; // extract
  assign n31903 = ~loading_savestate;
  assign n31904 = n31903 & cnt_h_dma_enable_written;
  assign n31906 = cnt_h_dma_enable == 1'b0;
  assign n31908 = n31955 ? 1'b0 : running;
  assign n31910 = n31906 ? 1'b0 : waiting;
  assign n31912 = n31957 ? 1'b0 : dmaon;
  assign n31914 = enable == 1'b0;
  assign n31916 = cnt_h_dma_enable == 1'b1;
  assign n31917 = n31916 & n31914;
  assign n31921 = sad[27:0]; // extract
  assign n31924 = dad[26:0]; // extract
  assign n31925 = cnt_l[13:0]; // extract
  assign n31927 = n31925 == 14'b00000000000000;
  assign n31928 = cnt_l[13:0]; // extract
  assign n31930 = {3'b000, n31928};
  assign n31932 = n31927 ? 17'b00100000000000000 : n31930;
  assign n31934 = cnt_h_dma_start_timing == 2'b11;
  assign n31936 = 1'b1 & n31934;
  assign n31938 = n31936 ? 2'b11 : cnt_h_dest_addr_control;
  assign n31940 = n31936 ? 1'b1 : cnt_h_dma_transfer_type;
  assign n31942 = n31936 ? 17'b00000000000000100 : n31932;
  assign n31944 = n31917 ? 1'b1 : n31910;
  assign n31945 = n31958 ? n31938 : dest_addr_control;
  assign n31946 = n31959 ? cnt_h_source_adr_control : source_adr_control;
  assign n31947 = n31960 ? cnt_h_dma_start_timing : start_timing;
  assign n31948 = n31961 ? cnt_h_dma_repeat : esc_repeat ;
  assign n31949 = n31962 ? n31940 : transfer_type_dw;
  assign n31950 = n31963 ? n31921 : addr_source;
  assign n31951 = {1'b0, n31924};
  assign n31952 = n31964 ? n31951 : addr_target;
  assign n31953 = n31965 ? n31942 : count;
  assign n31954 = n31904 ? cnt_h_dma_enable : enable;
  assign n31955 = n31906 & n31904;
  assign n31956 = n31904 ? n31944 : waiting;
  assign n31957 = n31906 & n31904;
  assign n31958 = n31917 & n31904;
  assign n31959 = n31917 & n31904;
  assign n31960 = n31917 & n31904;
  assign n31961 = n31917 & n31904;
  assign n31962 = n31917 & n31904;
  assign n31963 = n31917 & n31904;
  assign n31964 = n31917 & n31904;
  assign n31965 = n31917 & n31904;
  assign n31967 = enable == 1'b1;
  assign n31968 = {30'b0, start_timing};  // uext
  assign n31970 = n31968 == 32'b00000000000000000000000000000000;
  assign n31971 = {30'b0, start_timing};  // uext
  assign n31973 = n31971 == 32'b00000000000000000000000000000001;
  assign n31974 = vblank_trigger & n31973;
  assign n31975 = n31970 | n31974;
  assign n31976 = {30'b0, start_timing};  // uext
  assign n31978 = n31976 == 32'b00000000000000000000000000000010;
  assign n31979 = hblank_trigger & n31978;
  assign n31980 = n31975 | n31979;
  assign n31981 = {30'b0, start_timing};  // uext
  assign n31983 = n31981 == 32'b00000000000000000000000000000011;
  assign n31984 = sound_dma_req & n31983;
  assign n31985 = n31980 | n31984;
  assign n31986 = {30'b0, start_timing};  // uext
  assign n31988 = n31986 == 32'b00000000000000000000000000000011;
  assign n31989 = videodma_start & n31988;
  assign n31990 = n31985 | n31989;
  assign n31992 = n32000 ? 1'b1 : n32511;
  assign n31994 = n32001 ? 1'b0 : n31956;
  assign n31996 = n32002 ? 1'b1 : first;
  assign n31998 = n32003 ? 2'b11 : waitticks;
  assign n31999 = n32413 ? count : fullcount;
  assign n32000 = n31990 & waiting;
  assign n32001 = n31990 & waiting;
  assign n32002 = n31990 & waiting;
  assign n32003 = n31990 & waiting;
  assign n32004 = n31990 & waiting;
  assign n32005 = {30'b0, start_timing};  // uext
  assign n32007 = n32005 == 32'b00000000000000000000000000000011;
  assign n32008 = videodma_stop & n32007;
  assign n32010 = n32008 ? 1'b0 : n31954;
  assign n32011 = {30'b0, waitticks};  // uext
  assign n32013 = $signed(n32011) > $signed(32'b00000000000000000000000000000000);
  assign n32015 = {6'b0, waitticks};  // uext
  assign n32016 = $unsigned(new_cycles) >= $unsigned(n32015);
  assign n32017 = {30'b0, waitticks};  // uext
  assign n32018 = {23'b0, new_cycles};  // uext
  assign n32019 = {1'b0, n32018};  // uext
  assign n32020 = n32017 - n32019;
  assign n32021 = n32020[1:0];  // trunc
  assign n32023 = n32037 ? 1'b0 : n31992;
  assign n32025 = n32038 ? 1'b1 : n31908;
  assign n32027 = n32039 ? 1'b1 : n31912;
  assign n32029 = n32016 ? 2'b00 : n32021;
  assign n32031 = n32041 ? 2'b00 : state;
  assign n32032 = n32016 & new_cycles_valid;
  assign n32033 = n32016 & new_cycles_valid;
  assign n32034 = n32016 & new_cycles_valid;
  assign n32035 = n32040 ? n32029 : n31998;
  assign n32036 = n32016 & new_cycles_valid;
  assign n32037 = n32032 & n32013;
  assign n32038 = n32033 & n32013;
  assign n32039 = n32034 & n32013;
  assign n32040 = new_cycles_valid & n32013;
  assign n32041 = n32036 & n32013;
  assign n32042 = ~lowprio_pending;
  assign n32045 = n32042 ? 1'b1 : 1'b0;
  assign n32047 = allow_on ? n32045 : 1'b0;
  assign n32049 = allow_on ? 2'b01 : n32031;
  assign n32051 = state == 2'b00;
  assign n32052 = ~n32516;
  assign n32053 = n32052 & allow_on;
  assign n32054 = addr_source[27:2]; // extract
  assign n32056 = {n32054, 2'b00};
  assign n32057 = addr_source[27:1]; // extract
  assign n32059 = {n32057, 1'b0};
  assign n32060 = transfer_type_dw ? n32056 : n32059;
  assign n32063 = transfer_type_dw ? 2'b10 : 2'b01;
  assign n32065 = count - 17'b00000000000000001;
  assign n32066 = addr_source[27:24]; // extract
  assign n32067 = addr_source[27]; // extract
  assign n32068 = ~n32067;
  assign n32069 = addr_target[27]; // extract
  assign n32070 = n32069 & n32068;
  assign n32073 = n32070 ? 1'b1 : 1'b0;
  assign n32076 = n32053 ? 1'b1 : 1'b0;
  assign n32078 = n32053 ? first : 1'b0;
  assign n32080 = n32053 ? transfer_type_dw : 1'b0;
  assign n32082 = n32053 ? n32073 : 1'b0;
  assign n32084 = n32053 ? n32066 : 4'b0000;
  assign n32085 = n32053 ? n32060 : n32520;
  assign n32087 = n32053 ? 1'b1 : n32521;
  assign n32090 = n32053 ? 1'b1 : 1'b0;
  assign n32091 = n32053 ? n32063 : n32523;
  assign n32093 = n32053 ? 1'b0 : n31996;
  assign n32094 = n32053 ? n32065 : n31953;
  assign n32096 = n32053 ? 2'b10 : n32031;
  assign n32098 = state == 2'b01;
  assign n32099 = addr_target[27:2]; // extract
  assign n32101 = {n32099, 2'b00};
  assign n32102 = addr_target[27:1]; // extract
  assign n32104 = {n32102, 1'b0};
  assign n32105 = transfer_type_dw ? n32101 : n32104;
  assign n32107 = $unsigned(addr_source) >= $unsigned(28'b0010000000000000000000000000);
  assign n32108 = ~dma_bus_unread;
  assign n32109 = n32108 & n32107;
  assign n32110 = dma_bus_din[15:0]; // extract
  assign n32111 = dma_bus_din[15:0]; // extract
  assign n32112 = {n32110, n32111};
  assign n32113 = transfer_type_dw ? dma_bus_din : n32112;
  assign n32114 = n32215 ? n32113 : n32518;
  assign n32117 = n32109 ? 1'b1 : 1'b0;
  assign n32118 = n32109 ? dma_bus_din : last_dma_in;
  assign n32119 = {30'b0, source_adr_control};  // uext
  assign n32121 = n32119 == 32'b00000000000000000000000000000000;
  assign n32122 = {30'b0, source_adr_control};  // uext
  assign n32124 = n32122 == 32'b00000000000000000000000000000011;
  assign n32125 = n32121 | n32124;
  assign n32127 = $unsigned(addr_source) >= $unsigned(28'b1000000000000000000000000000);
  assign n32129 = $unsigned(addr_source) < $unsigned(28'b1110000000000000000000000000);
  assign n32130 = n32129 & n32127;
  assign n32131 = n32125 | n32130;
  assign n32133 = addr_source + 28'b0000000000000000000000000100;
  assign n32134 = {30'b0, source_adr_control};  // uext
  assign n32136 = n32134 == 32'b00000000000000000000000000000001;
  assign n32138 = addr_source - 28'b0000000000000000000000000100;
  assign n32139 = n32136 ? n32138 : n31950;
  assign n32140 = n32131 ? n32133 : n32139;
  assign n32141 = {30'b0, dest_addr_control};  // uext
  assign n32143 = n32141 == 32'b00000000000000000000000000000000;
  assign n32144 = {30'b0, dest_addr_control};  // uext
  assign n32146 = n32144 == 32'b00000000000000000000000000000011;
  assign n32147 = {30'b0, start_timing};  // uext
  assign n32149 = n32147 != 32'b00000000000000000000000000000011;
  assign n32150 = n32149 & n32146;
  assign n32151 = n32143 | n32150;
  assign n32153 = addr_target + 28'b0000000000000000000000000100;
  assign n32154 = {30'b0, dest_addr_control};  // uext
  assign n32156 = n32154 == 32'b00000000000000000000000000000001;
  assign n32158 = addr_target - 28'b0000000000000000000000000100;
  assign n32159 = n32156 ? n32158 : n31952;
  assign n32160 = n32151 ? n32153 : n32159;
  assign n32161 = {30'b0, source_adr_control};  // uext
  assign n32163 = n32161 == 32'b00000000000000000000000000000000;
  assign n32164 = {30'b0, source_adr_control};  // uext
  assign n32166 = n32164 == 32'b00000000000000000000000000000011;
  assign n32167 = n32163 | n32166;
  assign n32169 = $unsigned(addr_source) >= $unsigned(28'b1000000000000000000000000000);
  assign n32171 = $unsigned(addr_source) < $unsigned(28'b1110000000000000000000000000);
  assign n32172 = n32171 & n32169;
  assign n32173 = n32167 | n32172;
  assign n32175 = addr_source + 28'b0000000000000000000000000010;
  assign n32176 = {30'b0, source_adr_control};  // uext
  assign n32178 = n32176 == 32'b00000000000000000000000000000001;
  assign n32180 = addr_source - 28'b0000000000000000000000000010;
  assign n32181 = n32178 ? n32180 : n31950;
  assign n32182 = n32173 ? n32175 : n32181;
  assign n32183 = {30'b0, dest_addr_control};  // uext
  assign n32185 = n32183 == 32'b00000000000000000000000000000000;
  assign n32186 = {30'b0, dest_addr_control};  // uext
  assign n32188 = n32186 == 32'b00000000000000000000000000000011;
  assign n32189 = {30'b0, start_timing};  // uext
  assign n32191 = n32189 != 32'b00000000000000000000000000000011;
  assign n32192 = n32191 & n32188;
  assign n32193 = n32185 | n32192;
  assign n32195 = addr_target + 28'b0000000000000000000000000010;
  assign n32196 = {30'b0, dest_addr_control};  // uext
  assign n32198 = n32196 == 32'b00000000000000000000000000000001;
  assign n32200 = addr_target - 28'b0000000000000000000000000010;
  assign n32201 = n32198 ? n32200 : n31952;
  assign n32202 = n32193 ? n32195 : n32201;
  assign n32203 = transfer_type_dw ? n32140 : n32182;
  assign n32204 = transfer_type_dw ? n32160 : n32202;
  assign n32205 = addr_target[27:24]; // extract
  assign n32208 = dma_bus_done ? 1'b1 : 1'b0;
  assign n32210 = dma_bus_done ? first : 1'b0;
  assign n32212 = dma_bus_done ? transfer_type_dw : 1'b0;
  assign n32214 = dma_bus_done ? n32205 : 4'b0000;
  assign n32215 = n32109 & dma_bus_done;
  assign n32217 = dma_bus_done ? n32117 : 1'b0;
  assign n32218 = dma_bus_done ? n32105 : n32520;
  assign n32220 = dma_bus_done ? 1'b0 : n32521;
  assign n32223 = dma_bus_done ? 1'b1 : 1'b0;
  assign n32224 = dma_bus_done ? n32118 : n32524;
  assign n32225 = dma_bus_done ? n32203 : n31950;
  assign n32226 = dma_bus_done ? n32204 : n31952;
  assign n32228 = dma_bus_done ? 2'b11 : n32031;
  assign n32230 = state == 2'b10;
  assign n32232 = count == 17'b00000000000000000;
  assign n32233 = {30'b0, start_timing};  // uext
  assign n32235 = n32233 != 32'b00000000000000000000000000000000;
  assign n32236 = n32235 & esc_repeat ;
  assign n32237 = {30'b0, start_timing};  // uext
  assign n32239 = n32237 == 32'b00000000000000000000000000000011;
  assign n32241 = 1'b1 & n32239;
  assign n32242 = cnt_l[13:0]; // extract
  assign n32244 = n32242 == 14'b00000000000000;
  assign n32245 = cnt_l[13:0]; // extract
  assign n32247 = {3'b000, n32245};
  assign n32249 = n32244 ? 17'b00100000000000000 : n32247;
  assign n32250 = {30'b0, dest_addr_control};  // uext
  assign n32252 = n32250 == 32'b00000000000000000000000000000011;
  assign n32255 = dad[26:0]; // extract
  assign n32256 = {1'b0, n32255};
  assign n32257 = n32252 ? n32256 : n31952;
  assign n32258 = n32241 ? n31952 : n32257;
  assign n32260 = n32241 ? 17'b00000000000000100 : n32249;
  assign n32262 = n32236 ? n32010 : 1'b0;
  assign n32264 = n32285 ? 1'b1 : n31994;
  assign n32265 = n32287 ? n32258 : n31952;
  assign n32266 = n32288 ? n32260 : n31953;
  assign n32268 = n32232 ? cnt_h_irq_on : 1'b0;
  assign n32269 = n32283 ? n32262 : n32010;
  assign n32271 = n32284 ? 1'b0 : n32025;
  assign n32272 = n32236 & n32232;
  assign n32274 = n32286 ? 1'b0 : n32027;
  assign n32275 = n32236 & n32232;
  assign n32276 = n32236 & n32232;
  assign n32279 = n32232 ? 2'b00 : 2'b01;
  assign n32282 = dma_bus_done ? n32268 : 1'b0;
  assign n32283 = n32232 & dma_bus_done;
  assign n32284 = n32232 & dma_bus_done;
  assign n32285 = n32272 & dma_bus_done;
  assign n32286 = n32232 & dma_bus_done;
  assign n32287 = n32275 & dma_bus_done;
  assign n32288 = n32276 & dma_bus_done;
  assign n32289 = dma_bus_done ? n32279 : n32031;
  assign n32291 = state == 2'b11;
  assign n32292 = {n32291, n32230, n32098, n32051};
  always @*
    case (n32292)
      4'b1000: n32295 = n32282;
      4'b0100: n32295 = 1'b0;
      4'b0010: n32295 = 1'b0;
      4'b0001: n32295 = 1'b0;
      default: n32295 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32298 = 1'b0;
      4'b0100: n32298 = n32208;
      4'b0010: n32298 = n32076;
      4'b0001: n32298 = 1'b0;
      default: n32298 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32301 = 1'b0;
      4'b0100: n32301 = n32210;
      4'b0010: n32301 = n32078;
      4'b0001: n32301 = 1'b0;
      default: n32301 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32304 = 1'b0;
      4'b0100: n32304 = n32212;
      4'b0010: n32304 = n32080;
      4'b0001: n32304 = 1'b0;
      default: n32304 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32307 = 1'b0;
      4'b0100: n32307 = 1'b0;
      4'b0010: n32307 = n32082;
      4'b0001: n32307 = 1'b0;
      default: n32307 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32310 = 1'b0;
      4'b0100: n32310 = 1'b0;
      4'b0010: n32310 = 1'b0;
      4'b0001: n32310 = n32047;
      default: n32310 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32313 = 4'b0000;
      4'b0100: n32313 = n32214;
      4'b0010: n32313 = n32084;
      4'b0001: n32313 = 4'b0000;
      default: n32313 = 4'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32315 = n32518;
      4'b0100: n32315 = n32114;
      4'b0010: n32315 = n32518;
      4'b0001: n32315 = n32518;
      default: n32315 = 32'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32318 = 1'b0;
      4'b0100: n32318 = n32217;
      4'b0010: n32318 = 1'b0;
      4'b0001: n32318 = 1'b0;
      default: n32318 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32320 = n32520;
      4'b0100: n32320 = n32218;
      4'b0010: n32320 = n32085;
      4'b0001: n32320 = n32520;
      default: n32320 = 28'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32322 = n32521;
      4'b0100: n32322 = n32220;
      4'b0010: n32322 = n32087;
      4'b0001: n32322 = n32521;
      default: n32322 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32325 = 1'b0;
      4'b0100: n32325 = n32223;
      4'b0010: n32325 = n32090;
      4'b0001: n32325 = 1'b0;
      default: n32325 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32327 = n32523;
      4'b0100: n32327 = n32523;
      4'b0010: n32327 = n32091;
      4'b0001: n32327 = n32523;
      default: n32327 = 2'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32329 = n32524;
      4'b0100: n32329 = n32224;
      4'b0010: n32329 = n32524;
      4'b0001: n32329 = n32524;
      default: n32329 = 32'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32331 = n32269;
      4'b0100: n32331 = n32010;
      4'b0010: n32331 = n32010;
      4'b0001: n32331 = n32010;
      default: n32331 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32333 = n32271;
      4'b0100: n32333 = n32025;
      4'b0010: n32333 = n32025;
      4'b0001: n32333 = n32025;
      default: n32333 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32335 = n32264;
      4'b0100: n32335 = n31994;
      4'b0010: n32335 = n31994;
      4'b0001: n32335 = n31994;
      default: n32335 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32337 = n31996;
      4'b0100: n32337 = n31996;
      4'b0010: n32337 = n32093;
      4'b0001: n32337 = n31996;
      default: n32337 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32339 = n32274;
      4'b0100: n32339 = n32027;
      4'b0010: n32339 = n32027;
      4'b0001: n32339 = n32027;
      default: n32339 = 1'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32341 = n31950;
      4'b0100: n32341 = n32225;
      4'b0010: n32341 = n31950;
      4'b0001: n32341 = n31950;
      default: n32341 = 28'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32343 = n32265;
      4'b0100: n32343 = n32226;
      4'b0010: n32343 = n31952;
      4'b0001: n32343 = n31952;
      default: n32343 = 28'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32345 = n32266;
      4'b0100: n32345 = n31953;
      4'b0010: n32345 = n32094;
      4'b0001: n32345 = n31953;
      default: n32345 = 17'bX;
    endcase
  always @*
    case (n32292)
      4'b1000: n32347 = n32289;
      4'b0100: n32347 = n32228;
      4'b0010: n32347 = n32096;
      4'b0001: n32347 = n32049;
      default: n32347 = 2'bX;
    endcase
  assign n32349 = running ? n32295 : 1'b0;
  assign n32351 = running ? n32298 : 1'b0;
  assign n32353 = running ? n32301 : 1'b0;
  assign n32355 = running ? n32304 : 1'b0;
  assign n32357 = running ? n32307 : 1'b0;
  assign n32359 = running ? n32310 : 1'b0;
  assign n32361 = running ? n32313 : 4'b0000;
  assign n32362 = n32395 ? n32315 : n32518;
  assign n32364 = running ? n32318 : 1'b0;
  assign n32365 = n32398 ? n32320 : n32520;
  assign n32366 = n32399 ? n32322 : n32521;
  assign n32368 = running ? n32325 : 1'b0;
  assign n32369 = n32402 ? n32327 : n32523;
  assign n32370 = n32403 ? n32329 : n32524;
  assign n32371 = running ? n32331 : n32010;
  assign n32372 = running ? n32333 : n32025;
  assign n32373 = running ? n32335 : n31994;
  assign n32374 = running ? n32337 : n31996;
  assign n32375 = running ? n32339 : n32027;
  assign n32376 = n32410 ? n32341 : n31950;
  assign n32377 = n32411 ? n32343 : n31952;
  assign n32378 = n32412 ? n32345 : n31953;
  assign n32379 = running ? n32347 : n32031;
  assign n32381 = n31967 ? n32349 : 1'b0;
  assign n32382 = n31967 ? n32023 : n32511;
  assign n32384 = n31967 ? n32351 : 1'b0;
  assign n32386 = n31967 ? n32353 : 1'b0;
  assign n32388 = n31967 ? n32355 : 1'b0;
  assign n32390 = n31967 ? n32357 : 1'b0;
  assign n32392 = n31967 ? n32359 : 1'b0;
  assign n32394 = n31967 ? n32361 : 4'b0000;
  assign n32395 = running & n31967;
  assign n32397 = n31967 ? n32364 : 1'b0;
  assign n32398 = running & n31967;
  assign n32399 = running & n31967;
  assign n32401 = n31967 ? n32368 : 1'b0;
  assign n32402 = running & n31967;
  assign n32403 = running & n31967;
  assign n32404 = n31967 ? n32371 : n31954;
  assign n32405 = n31967 ? n32372 : n31908;
  assign n32406 = n31967 ? n32373 : n31956;
  assign n32407 = n31967 ? n32374 : first;
  assign n32408 = n31967 ? n32375 : n31912;
  assign n32409 = n31967 ? n32035 : waitticks;
  assign n32410 = running & n31967;
  assign n32411 = running & n31967;
  assign n32412 = running & n31967;
  assign n32413 = n32004 & n31967;
  assign n32414 = n31967 ? n32379 : state;
  assign n32416 = reset ? 1'b0 : n32381;
  assign n32418 = reset ? n32511 : n32382;
  assign n32420 = reset ? 1'b0 : n32384;
  assign n32423 = reset ? 1'b0 : n32386;
  assign n32426 = reset ? 1'b0 : n32388;
  assign n32429 = reset ? 1'b0 : n32390;
  assign n32432 = reset ? 1'b0 : n32392;
  assign n32435 = reset ? 4'b0000 : n32394;
  assign n32437 = reset ? n32518 : n32362;
  assign n32439 = reset ? 1'b0 : n32397;
  assign n32441 = reset ? n32520 : n32365;
  assign n32442 = reset ? n32521 : n32366;
  assign n32444 = reset ? 1'b0 : n32401;
  assign n32446 = reset ? n32523 : n32369;
  assign n32447 = reset ? n32524 : n32370;
  assign n32448 = reset ? n31890 : n32404;
  assign n32449 = reset ? n31891 : n32405;
  assign n32450 = reset ? n31892 : n32406;
  assign n32451 = reset ? n31893 : n32407;
  assign n32452 = reset ? n31902 : n32408;
  assign n32454 = reset ? 2'b00 : n32409;
  assign n32455 = reset ? n31894 : n31945;
  assign n32456 = reset ? n31896 : n31946;
  assign n32457 = reset ? n31898 : n31947;
  assign n32458 = reset ? n31900 : n31948;
  assign n32459 = reset ? n31901 : n31949;
  assign n32460 = reset ? savestate_dmasource : n32376;
  assign n32461 = reset ? savestate_dmatarget : n32377;
  assign n32462 = reset ? n31889 : n32378;
  assign n32463 = reset ? fullcount : n31999;
  assign n32465 = reset ? 2'b00 : n32414;
  assign n32498 = {dmaon, 1'b0, transfer_type_dw, esc_repeat , start_timing, source_adr_control, dest_addr_control, first, waiting, n31875, enable, count};
  assign n32499 = n31861 | n31864;
  assign n32500 = n32499 | n31867;
  assign n32501 = n31827 | n31831;
  assign n32502 = n32501 | n31835;
  assign n32503 = n32502 | n31839;
  assign n32504 = n32503 | n31842;
  assign n32505 = n32504 | n31845;
  assign n32506 = n32505 | n31848;
  assign n32507 = n32506 | n31851;
  assign n32508 = n32507 | n31854;
  assign n32509 = n32508 | n31857;
  always @(posedge clk100)
    n32510 <= n32416;
  initial
    n32510 = 1'b0;
  always @(posedge clk100)
    n32511 <= n32418;
  initial
    n32511 = 1'b0;
  always @(posedge clk100)
    n32512 <= n32420;
  initial
    n32512 = 1'b0;
  always @(posedge clk100)
    n32513 <= n32423;
  initial
    n32513 = 1'b0;
  always @(posedge clk100)
    n32514 <= n32426;
  initial
    n32514 = 1'b0;
  always @(posedge clk100)
    n32515 <= n32429;
  initial
    n32515 = 1'b0;
  always @(posedge clk100)
    n32516 <= n32432;
  initial
    n32516 = 1'b0;
  always @(posedge clk100)
    n32517 <= n32435;
  initial
    n32517 = 4'b0000;
  always @(posedge clk100)
    n32518 <= n32437;
  initial
    n32518 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n32519 <= n32439;
  initial
    n32519 = 1'b0;
  always @(posedge clk100)
    n32520 <= n32441;
  initial
    n32520 = 28'b0000000000000000000000000000;
  always @(posedge clk100)
    n32521 <= n32442;
  initial
    n32521 = 1'b0;
  always @(posedge clk100)
    n32522 <= n32444;
  initial
    n32522 = 1'b0;
  always @(posedge clk100)
    n32523 <= n32446;
  initial
    n32523 = 2'b00;
  always @(posedge clk100)
    n32524 <= n32447;
  initial
    n32524 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n32525 <= n32448;
  initial
    n32525 = 1'b0;
  always @(posedge clk100)
    n32526 <= n32449;
  initial
    n32526 = 1'b0;
  always @(posedge clk100)
    n32527 <= n32450;
  initial
    n32527 = 1'b0;
  always @(posedge clk100)
    n32528 <= n32451;
  initial
    n32528 = 1'b0;
  always @(posedge clk100)
    n32529 <= n32452;
  initial
    n32529 = 1'b0;
  always @(posedge clk100)
    n32530 <= n32454;
  initial
    n32530 = 2'b00;
  always @(posedge clk100)
    n32531 <= n32455;
  always @(posedge clk100)
    n32532 <= n32456;
  always @(posedge clk100)
    n32533 <= n32457;
  always @(posedge clk100)
    n32534 <= n32458;
  always @(posedge clk100)
    n32535 <= n32459;
  always @(posedge clk100)
    n32536 <= n32460;
  always @(posedge clk100)
    n32537 <= n32461;
  always @(posedge clk100)
    n32538 <= n32462;
  always @(posedge clk100)
    n32539 <= n32463;
  always @(posedge clk100)
    n32540 <= n32465;
  initial
    n32540 = 2'b00;
  initial n32531 = 0;
  initial n32532 = 0;
  initial n32533 = 0;
  initial n32534 = 0;
  initial n32535 = 0;
  initial n32536 = 0;
  initial n32537 = 0;
  initial n32538 = 0;
  initial n32539 = 0;
endmodule

module gba_dma_module_Barch_1_b35496a878106e2c6e5b32f586b745f625b8f1c0
  (input  clk100,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output irp_dma,
   output dma_on,
   input  allow_on,
   output dma_soon,
   input  lowprio_pending,
   input  sound_dma_req,
   input  hblank_trigger,
   input  vblank_trigger,
   input  videodma_start,
   input  videodma_stop,
   output dma_new_cycles,
   output dma_first_cycles,
   output dma_dword_cycles,
   output dma_torom,
   output dma_init_cycles,
   output [3:0] dma_cycles_adrup,
   output [16:0] dma_eepromcount,
   output [31:0] last_dma_out,
   output last_dma_valid,
   input  [31:0] last_dma_in,
   output [27:0] dma_bus_adr,
   output dma_bus_rnw,
   output dma_bus_ena,
   output [1:0] dma_bus_acc,
   output [31:0] dma_bus_dout,
   input  [31:0] dma_bus_din,
   input  dma_bus_done,
   input  dma_bus_unread,
   output is_idle);
  wire [101:0] esc_n30967_o ;
  wire [31:0] n30968;
  wire [31:0] n30969;
  wire [27:0] n30970;
  wire n30971;
  wire n30972;
  wire n30973;
  wire [1:0] n30974;
  wire [3:0] n30975;
  wire n30976;
  wire [101:0] esc_n30978_o ;
  wire [31:0] n30979;
  wire [31:0] n30980;
  wire [27:0] n30981;
  wire n30982;
  wire n30983;
  wire n30984;
  wire [1:0] n30985;
  wire [3:0] n30986;
  wire n30987;
  wire [31:0] sad;
  wire [31:0] dad;
  wire [15:0] cnt_l;
  wire [1:0] cnt_h_dest_addr_control;
  wire [1:0] cnt_h_source_adr_control;
  wire cnt_h_dma_repeat;
  wire cnt_h_dma_transfer_type;
  wire [1:0] cnt_h_dma_start_timing;
  wire cnt_h_irq_on;
  wire cnt_h_dma_enable;
  wire cnt_h_dma_enable_written;
  wire enable;
  wire running;
  wire waiting;
  wire first;
  wire dmaon;
  wire [1:0] waitticks;
  wire [1:0] dest_addr_control;
  wire [1:0] source_adr_control;
  wire [1:0] start_timing;
  wire esc_repeat ;
  wire transfer_type_dw;
  wire [27:0] addr_source;
  wire [27:0] addr_target;
  wire [16:0] count;
  wire [16:0] fullcount;
  wire [1:0] state;
  wire [27:0] savestate_dmasource;
  wire [27:0] savestate_dmatarget;
  wire [30:0] savestate_dmamixed;
  wire [30:0] savestate_dmamixed_back;
  wire [31:0] esc_isad_dout ;
  wire esc_isad_written ;
  wire [3:0] esc_isad_bena ;
  wire [101:0] n31040;
  localparam [31:0] n31042 = 32'b00000000000000000000000000000000;
  wire [31:0] esc_idad_dout ;
  wire esc_idad_written ;
  wire [3:0] esc_idad_bena ;
  wire [101:0] n31044;
  localparam [31:0] n31046 = 32'b00000000000000000000000000000000;
  wire [15:0] esc_icnt_l_dout ;
  wire esc_icnt_l_written ;
  wire [3:0] esc_icnt_l_bena ;
  wire [101:0] n31048;
  localparam [15:0] n31050 = 16'b0000000000000000;
  wire [1:0] esc_icnt_h_dest_addr_control_dout ;
  wire esc_icnt_h_dest_addr_control_written ;
  wire [3:0] esc_icnt_h_dest_addr_control_bena ;
  wire [101:0] n31052;
  wire [1:0] esc_icnt_h_source_adr_control_dout ;
  wire esc_icnt_h_source_adr_control_written ;
  wire [3:0] esc_icnt_h_source_adr_control_bena ;
  wire [101:0] n31055;
  wire esc_icnt_h_dma_repeat_dout ;
  wire esc_icnt_h_dma_repeat_written ;
  wire [3:0] esc_icnt_h_dma_repeat_bena ;
  wire [101:0] n31058;
  wire esc_icnt_h_dma_transfer_type_dout ;
  wire esc_icnt_h_dma_transfer_type_written ;
  wire [3:0] esc_icnt_h_dma_transfer_type_bena ;
  wire [101:0] n31061;
  wire [1:0] esc_icnt_h_dma_start_timing_dout ;
  wire esc_icnt_h_dma_start_timing_written ;
  wire [3:0] esc_icnt_h_dma_start_timing_bena ;
  wire [101:0] n31064;
  wire esc_icnt_h_irq_on_dout ;
  wire esc_icnt_h_irq_on_written ;
  wire [3:0] esc_icnt_h_irq_on_bena ;
  wire [101:0] n31067;
  wire esc_icnt_h_dma_enable_dout ;
  wire [3:0] esc_icnt_h_dma_enable_bena ;
  wire [101:0] n31070;
  wire esc_isavestate_dmasource_written ;
  wire [3:0] esc_isavestate_dmasource_bena ;
  wire [101:0] n31074;
  wire esc_isavestate_dmatarget_written ;
  wire [3:0] esc_isavestate_dmatarget_bena ;
  wire [101:0] n31077;
  wire esc_isavestate_dmamixed_written ;
  wire [3:0] esc_isavestate_dmamixed_bena ;
  wire [101:0] n31080;
  wire [31:0] n31084;
  wire n31086;
  wire n31087;
  wire n31088;
  wire n31096;
  wire n31097;
  wire [16:0] n31102;
  wire n31103;
  wire n31104;
  wire n31105;
  wire n31106;
  wire [1:0] n31107;
  wire [1:0] n31109;
  wire [1:0] n31111;
  wire n31113;
  wire n31114;
  wire n31115;
  wire n31116;
  wire n31117;
  wire n31119;
  wire n31121;
  wire n31123;
  wire n31125;
  wire n31127;
  wire n31129;
  wire n31130;
  wire [27:0] n31134;
  wire [26:0] n31137;
  wire [13:0] n31138;
  wire n31140;
  wire [13:0] n31141;
  wire [16:0] n31143;
  wire [16:0] n31145;
  wire n31147;
  wire n31149;
  wire [1:0] n31151;
  wire n31153;
  wire [16:0] n31155;
  wire n31157;
  wire [1:0] n31158;
  wire [1:0] n31159;
  wire [1:0] n31160;
  wire n31161;
  wire n31162;
  wire [27:0] n31163;
  wire [27:0] n31164;
  wire [27:0] n31165;
  wire [16:0] n31166;
  wire n31167;
  wire n31168;
  wire n31169;
  wire n31170;
  wire n31171;
  wire n31172;
  wire n31173;
  wire n31174;
  wire n31175;
  wire n31176;
  wire n31177;
  wire n31178;
  wire n31180;
  wire [31:0] n31181;
  wire n31183;
  wire [31:0] n31184;
  wire n31186;
  wire n31187;
  wire n31188;
  wire [31:0] n31189;
  wire n31191;
  wire n31192;
  wire n31193;
  wire [31:0] n31194;
  wire n31196;
  wire n31197;
  wire n31198;
  wire [31:0] n31199;
  wire n31201;
  wire n31202;
  wire n31203;
  wire n31205;
  wire n31207;
  wire n31209;
  wire [1:0] n31211;
  wire [16:0] n31212;
  wire n31213;
  wire n31214;
  wire n31215;
  wire n31216;
  wire n31217;
  wire [31:0] n31218;
  wire n31220;
  wire n31221;
  wire n31223;
  wire [31:0] n31224;
  wire n31226;
  wire [7:0] n31228;
  wire n31229;
  wire [31:0] n31230;
  wire [30:0] n31231;
  wire [31:0] n31232;
  wire [31:0] n31233;
  wire [1:0] n31234;
  wire n31236;
  wire n31238;
  wire n31240;
  wire [1:0] n31242;
  wire [1:0] n31244;
  wire n31245;
  wire n31246;
  wire n31247;
  wire [1:0] n31248;
  wire n31249;
  wire n31250;
  wire n31251;
  wire n31252;
  wire n31253;
  wire n31254;
  wire n31255;
  wire n31258;
  wire n31260;
  wire [1:0] n31262;
  wire n31264;
  wire n31265;
  wire n31266;
  wire [25:0] n31267;
  wire [27:0] n31269;
  wire [26:0] n31270;
  wire [27:0] n31272;
  wire [27:0] n31273;
  wire [1:0] n31276;
  wire [16:0] n31278;
  wire [3:0] n31279;
  wire n31280;
  wire n31281;
  wire n31282;
  wire n31283;
  wire n31286;
  wire n31289;
  wire n31291;
  wire n31293;
  wire n31295;
  wire [3:0] n31297;
  wire [27:0] n31298;
  wire n31300;
  wire n31303;
  wire [1:0] n31304;
  wire n31306;
  wire [16:0] n31307;
  wire [1:0] n31309;
  wire n31311;
  wire [25:0] n31312;
  wire [27:0] n31314;
  wire [26:0] n31315;
  wire [27:0] n31317;
  wire [27:0] n31318;
  wire n31320;
  wire n31321;
  wire n31322;
  wire [15:0] n31323;
  wire [15:0] n31324;
  wire [31:0] n31325;
  wire [31:0] n31326;
  wire [31:0] n31327;
  wire n31330;
  wire [31:0] n31331;
  wire [31:0] n31332;
  wire n31334;
  wire [31:0] n31335;
  wire n31337;
  wire n31338;
  wire n31340;
  wire n31342;
  wire n31343;
  wire n31344;
  wire [27:0] n31346;
  wire [31:0] n31347;
  wire n31349;
  wire [27:0] n31351;
  wire [27:0] n31352;
  wire [27:0] n31353;
  wire [31:0] n31354;
  wire n31356;
  wire [31:0] n31357;
  wire n31359;
  wire [31:0] n31360;
  wire n31362;
  wire n31363;
  wire n31364;
  wire [27:0] n31366;
  wire [31:0] n31367;
  wire n31369;
  wire [27:0] n31371;
  wire [27:0] n31372;
  wire [27:0] n31373;
  wire [31:0] n31374;
  wire n31376;
  wire [31:0] n31377;
  wire n31379;
  wire n31380;
  wire n31382;
  wire n31384;
  wire n31385;
  wire n31386;
  wire [27:0] n31388;
  wire [31:0] n31389;
  wire n31391;
  wire [27:0] n31393;
  wire [27:0] n31394;
  wire [27:0] n31395;
  wire [31:0] n31396;
  wire n31398;
  wire [31:0] n31399;
  wire n31401;
  wire [31:0] n31402;
  wire n31404;
  wire n31405;
  wire n31406;
  wire [27:0] n31408;
  wire [31:0] n31409;
  wire n31411;
  wire [27:0] n31413;
  wire [27:0] n31414;
  wire [27:0] n31415;
  wire [27:0] n31416;
  wire [27:0] n31417;
  wire [3:0] n31418;
  wire n31421;
  wire n31423;
  wire n31425;
  wire [3:0] n31427;
  wire n31428;
  wire n31430;
  wire [27:0] n31431;
  wire n31433;
  wire n31436;
  wire [31:0] n31437;
  wire [27:0] n31438;
  wire [27:0] n31439;
  wire [1:0] n31441;
  wire n31443;
  wire n31445;
  wire [31:0] n31446;
  wire n31448;
  wire n31449;
  wire [31:0] n31450;
  wire n31452;
  wire n31454;
  wire [13:0] n31455;
  wire n31457;
  wire [13:0] n31458;
  wire [16:0] n31460;
  wire [16:0] n31462;
  wire [31:0] n31463;
  wire n31465;
  wire [26:0] n31468;
  wire [27:0] n31469;
  wire [27:0] n31470;
  wire [27:0] n31471;
  wire [16:0] n31473;
  wire n31475;
  wire n31477;
  wire [27:0] n31478;
  wire [16:0] n31479;
  wire n31481;
  wire n31482;
  wire n31484;
  wire n31485;
  wire n31487;
  wire n31488;
  wire n31489;
  wire [1:0] n31492;
  wire n31495;
  wire n31496;
  wire n31497;
  wire n31498;
  wire n31499;
  wire n31500;
  wire n31501;
  wire [1:0] n31502;
  wire n31504;
  wire [3:0] n31505;
  reg n31508;
  reg n31511;
  reg n31514;
  reg n31517;
  reg n31520;
  reg n31523;
  reg [3:0] n31526;
  reg [31:0] n31528;
  reg n31531;
  reg [27:0] n31533;
  reg n31535;
  reg n31538;
  reg [1:0] n31540;
  reg [31:0] n31542;
  reg n31544;
  reg n31546;
  reg n31548;
  reg n31550;
  reg n31552;
  reg [27:0] n31554;
  reg [27:0] n31556;
  reg [16:0] n31558;
  reg [1:0] n31560;
  wire n31562;
  wire n31564;
  wire n31566;
  wire n31568;
  wire n31570;
  wire n31572;
  wire [3:0] n31574;
  wire [31:0] n31575;
  wire n31577;
  wire [27:0] n31578;
  wire n31579;
  wire n31581;
  wire [1:0] n31582;
  wire [31:0] n31583;
  wire n31584;
  wire n31585;
  wire n31586;
  wire n31587;
  wire n31588;
  wire [27:0] n31589;
  wire [27:0] n31590;
  wire [16:0] n31591;
  wire [1:0] n31592;
  wire n31594;
  wire n31595;
  wire n31597;
  wire n31599;
  wire n31601;
  wire n31603;
  wire n31605;
  wire [3:0] n31607;
  wire n31608;
  wire n31610;
  wire n31611;
  wire n31612;
  wire n31614;
  wire n31615;
  wire n31616;
  wire n31617;
  wire n31618;
  wire n31619;
  wire n31620;
  wire n31621;
  wire [1:0] n31622;
  wire n31623;
  wire n31624;
  wire n31625;
  wire n31626;
  wire [1:0] n31627;
  wire n31629;
  wire n31631;
  wire n31633;
  wire n31636;
  wire n31639;
  wire n31642;
  wire n31645;
  wire [3:0] n31648;
  wire [31:0] n31650;
  wire n31652;
  wire [27:0] n31654;
  wire n31655;
  wire n31657;
  wire [1:0] n31659;
  wire [31:0] n31660;
  wire n31661;
  wire n31662;
  wire n31663;
  wire n31664;
  wire n31665;
  wire [1:0] n31667;
  wire [1:0] n31668;
  wire [1:0] n31669;
  wire [1:0] n31670;
  wire n31671;
  wire n31672;
  wire [27:0] n31673;
  wire [27:0] n31674;
  wire [16:0] n31675;
  wire [16:0] n31676;
  wire [1:0] n31678;
  wire [30:0] n31711;
  wire [101:0] n31712;
  wire [101:0] n31713;
  wire [101:0] n31714;
  wire [101:0] n31715;
  wire [101:0] n31716;
  wire [101:0] n31717;
  wire [101:0] n31718;
  wire [101:0] n31719;
  wire [101:0] n31720;
  wire [101:0] n31721;
  wire [101:0] n31722;
  reg n31723;
  reg n31724;
  reg n31725;
  reg n31726;
  reg n31727;
  reg n31728;
  reg n31729;
  reg [3:0] n31730;
  reg [31:0] n31731;
  reg n31732;
  reg [27:0] n31733;
  reg n31734;
  reg n31735;
  reg [1:0] n31736;
  reg [31:0] n31737;
  reg n31738;
  reg n31739;
  reg n31740;
  reg n31741;
  reg n31742;
  reg [1:0] n31743;
  reg [1:0] n31744;
  reg [1:0] n31745;
  reg [1:0] n31746;
  reg n31747;
  reg n31748;
  reg [27:0] n31749;
  reg [27:0] n31750;
  reg [16:0] n31751;
  reg [16:0] n31752;
  reg [1:0] n31753;
  assign irp_dma = n31723; //(module output)
  assign dma_on = dmaon; //(module output)
  assign dma_soon = n31724; //(module output)
  assign dma_new_cycles = n31725; //(module output)
  assign dma_first_cycles = n31726; //(module output)
  assign dma_dword_cycles = n31727; //(module output)
  assign dma_torom = n31728; //(module output)
  assign dma_init_cycles = n31729; //(module output)
  assign dma_cycles_adrup = n31730; //(module output)
  assign dma_eepromcount = fullcount; //(module output)
  assign last_dma_out = n31731; //(module output)
  assign last_dma_valid = n31732; //(module output)
  assign dma_bus_adr = n31733; //(module output)
  assign dma_bus_rnw = n31734; //(module output)
  assign dma_bus_ena = n31735; //(module output)
  assign dma_bus_acc = n31736; //(module output)
  assign dma_bus_dout = n31737; //(module output)
  assign is_idle = n31097; //(module output)
  assign tx_savestate_bus = n31713; // (inout - port)
  assign esc_n30967_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n31722; // (inout - port)
  assign esc_n30978_o  = rx_gb_bus; // (inout - read)
  assign sad = esc_isad_dout;
  assign dad = esc_idad_dout;
  assign cnt_l = esc_icnt_l_dout;
  assign cnt_h_dest_addr_control = esc_icnt_h_dest_addr_control_dout;
  assign cnt_h_source_adr_control = esc_icnt_h_source_adr_control_dout;
  assign cnt_h_dma_repeat = esc_icnt_h_dma_repeat_dout;
  assign cnt_h_dma_transfer_type = esc_icnt_h_dma_transfer_type_dout;
  assign cnt_h_dma_start_timing = esc_icnt_h_dma_start_timing_dout;
  assign cnt_h_irq_on = esc_icnt_h_irq_on_dout;
  assign cnt_h_dma_enable = esc_icnt_h_dma_enable_dout;
  assign enable = n31738;
  assign running = n31739;
  assign waiting = n31740;
  assign first = n31741;
  assign dmaon = n31742;
  assign waitticks = n31743;
  assign dest_addr_control = n31744; // (signal)
  assign source_adr_control = n31745; // (signal)
  assign start_timing = n31746; // (signal)
  assign esc_repeat  = n31747; // (signal)
  assign transfer_type_dw = n31748; // (signal)
  assign addr_source = n31749; // (signal)
  assign addr_target = n31750; // (signal)
  assign count = n31751; // (signal)
  assign fullcount = n31752; // (signal)
  assign state = n31753;
  assign savestate_dmamixed_back = n31711; // (signal)
  eprocreg_gba_Barch_0_88531a7b2018d35502dda21da63be4108590740c isad (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31040),
    .dout(esc_isad_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_77d35044c438fa87dbe193f5ee55469942e2bd7e idad (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31044),
    .dout(esc_idad_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_fa111f6522dc8ab309d41e260a8b3088fc847a15 icnt_l (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31048),
    .dout(esc_icnt_l_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_476954f6c30338658e3f0f7cad010d02fb85a23c icnt_h_dest_addr_control (
    .clk(clk100),
    .din(cnt_h_dest_addr_control),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31052),
    .dout(esc_icnt_h_dest_addr_control_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_18110d666456dc058d4d35117f7e370814806976 icnt_h_source_adr_control (
    .clk(clk100),
    .din(cnt_h_source_adr_control),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31055),
    .dout(esc_icnt_h_source_adr_control_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_8af8d10476b0f38093faea2eaddae6fcd2b3feb8 icnt_h_dma_repeat (
    .clk(clk100),
    .din(cnt_h_dma_repeat),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31058),
    .dout(esc_icnt_h_dma_repeat_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_e090280bf5b61ee6b7283bfa3b9f35f5ff40bcb6 icnt_h_dma_transfer_type (
    .clk(clk100),
    .din(cnt_h_dma_transfer_type),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31061),
    .dout(esc_icnt_h_dma_transfer_type_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_a84f90daf17bb559fda02cbe46e9e052a3baaf88 icnt_h_dma_start_timing (
    .clk(clk100),
    .din(cnt_h_dma_start_timing),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31064),
    .dout(esc_icnt_h_dma_start_timing_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_0d896903118309c4e4c5a357779ac170bfef8dac icnt_h_irq_on (
    .clk(clk100),
    .din(cnt_h_irq_on),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31067),
    .dout(esc_icnt_h_irq_on_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5b21c56eca05c5e0957db977056bad315b84f55b icnt_h_dma_enable (
    .clk(clk100),
    .din(enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n31070),
    .dout(esc_icnt_h_dma_enable_dout ),
    .written(cnt_h_dma_enable_written),
    .bena());
  eprocreg_gba_Barch_1_79eed19c81221a7509b3c925e4d30518249a226b isavestate_dmasource (
    .clk(clk100),
    .din(addr_source),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n31074),
    .dout(savestate_dmasource),
    .written(),
    .bena());
  eprocreg_gba_Barch_1_55ad2e8214690ffd38543a150fc01185d542cf6f isavestate_dmatarget (
    .clk(clk100),
    .din(addr_target),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n31077),
    .dout(savestate_dmatarget),
    .written(),
    .bena());
  eprocreg_gba_Barch_1_eade57f1e29ea3df9127781a8db04b52b4db8582 isavestate_dmamixed (
    .clk(clk100),
    .din(savestate_dmamixed_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n31080),
    .dout(savestate_dmamixed),
    .written(),
    .bena());
  assign n31084 = {30'b0, waitticks};  // uext
  assign n31086 = $signed(n31084) > $signed(32'b00000000000000000000000000000000);
  assign n31087 = running | n31086;
  assign n31088 = n31087 ? 1'b1 : 1'b0;
  assign n31096 = state == 2'b00;
  assign n31097 = n31096 ? 1'b1 : 1'b0;
  assign n31102 = savestate_dmamixed[16:0]; // extract
  assign n31103 = savestate_dmamixed[17]; // extract
  assign n31104 = savestate_dmamixed[18]; // extract
  assign n31105 = savestate_dmamixed[19]; // extract
  assign n31106 = savestate_dmamixed[20]; // extract
  assign n31107 = savestate_dmamixed[22:21]; // extract
  assign n31109 = savestate_dmamixed[24:23]; // extract
  assign n31111 = savestate_dmamixed[26:25]; // extract
  assign n31113 = savestate_dmamixed[27]; // extract
  assign n31114 = savestate_dmamixed[28]; // extract
  assign n31115 = savestate_dmamixed[30]; // extract
  assign n31116 = ~loading_savestate;
  assign n31117 = n31116 & cnt_h_dma_enable_written;
  assign n31119 = cnt_h_dma_enable == 1'b0;
  assign n31121 = n31168 ? 1'b0 : running;
  assign n31123 = n31119 ? 1'b0 : waiting;
  assign n31125 = n31170 ? 1'b0 : dmaon;
  assign n31127 = enable == 1'b0;
  assign n31129 = cnt_h_dma_enable == 1'b1;
  assign n31130 = n31129 & n31127;
  assign n31134 = sad[27:0]; // extract
  assign n31137 = dad[26:0]; // extract
  assign n31138 = cnt_l[13:0]; // extract
  assign n31140 = n31138 == 14'b00000000000000;
  assign n31141 = cnt_l[13:0]; // extract
  assign n31143 = {3'b000, n31141};
  assign n31145 = n31140 ? 17'b00100000000000000 : n31143;
  assign n31147 = cnt_h_dma_start_timing == 2'b11;
  assign n31149 = 1'b1 & n31147;
  assign n31151 = n31149 ? 2'b11 : cnt_h_dest_addr_control;
  assign n31153 = n31149 ? 1'b1 : cnt_h_dma_transfer_type;
  assign n31155 = n31149 ? 17'b00000000000000100 : n31145;
  assign n31157 = n31130 ? 1'b1 : n31123;
  assign n31158 = n31171 ? n31151 : dest_addr_control;
  assign n31159 = n31172 ? cnt_h_source_adr_control : source_adr_control;
  assign n31160 = n31173 ? cnt_h_dma_start_timing : start_timing;
  assign n31161 = n31174 ? cnt_h_dma_repeat : esc_repeat ;
  assign n31162 = n31175 ? n31153 : transfer_type_dw;
  assign n31163 = n31176 ? n31134 : addr_source;
  assign n31164 = {1'b0, n31137};
  assign n31165 = n31177 ? n31164 : addr_target;
  assign n31166 = n31178 ? n31155 : count;
  assign n31167 = n31117 ? cnt_h_dma_enable : enable;
  assign n31168 = n31119 & n31117;
  assign n31169 = n31117 ? n31157 : waiting;
  assign n31170 = n31119 & n31117;
  assign n31171 = n31130 & n31117;
  assign n31172 = n31130 & n31117;
  assign n31173 = n31130 & n31117;
  assign n31174 = n31130 & n31117;
  assign n31175 = n31130 & n31117;
  assign n31176 = n31130 & n31117;
  assign n31177 = n31130 & n31117;
  assign n31178 = n31130 & n31117;
  assign n31180 = enable == 1'b1;
  assign n31181 = {30'b0, start_timing};  // uext
  assign n31183 = n31181 == 32'b00000000000000000000000000000000;
  assign n31184 = {30'b0, start_timing};  // uext
  assign n31186 = n31184 == 32'b00000000000000000000000000000001;
  assign n31187 = vblank_trigger & n31186;
  assign n31188 = n31183 | n31187;
  assign n31189 = {30'b0, start_timing};  // uext
  assign n31191 = n31189 == 32'b00000000000000000000000000000010;
  assign n31192 = hblank_trigger & n31191;
  assign n31193 = n31188 | n31192;
  assign n31194 = {30'b0, start_timing};  // uext
  assign n31196 = n31194 == 32'b00000000000000000000000000000011;
  assign n31197 = sound_dma_req & n31196;
  assign n31198 = n31193 | n31197;
  assign n31199 = {30'b0, start_timing};  // uext
  assign n31201 = n31199 == 32'b00000000000000000000000000000011;
  assign n31202 = videodma_start & n31201;
  assign n31203 = n31198 | n31202;
  assign n31205 = n31213 ? 1'b1 : n31724;
  assign n31207 = n31214 ? 1'b0 : n31169;
  assign n31209 = n31215 ? 1'b1 : first;
  assign n31211 = n31216 ? 2'b11 : waitticks;
  assign n31212 = n31626 ? count : fullcount;
  assign n31213 = n31203 & waiting;
  assign n31214 = n31203 & waiting;
  assign n31215 = n31203 & waiting;
  assign n31216 = n31203 & waiting;
  assign n31217 = n31203 & waiting;
  assign n31218 = {30'b0, start_timing};  // uext
  assign n31220 = n31218 == 32'b00000000000000000000000000000011;
  assign n31221 = videodma_stop & n31220;
  assign n31223 = n31221 ? 1'b0 : n31167;
  assign n31224 = {30'b0, waitticks};  // uext
  assign n31226 = $signed(n31224) > $signed(32'b00000000000000000000000000000000);
  assign n31228 = {6'b0, waitticks};  // uext
  assign n31229 = $unsigned(new_cycles) >= $unsigned(n31228);
  assign n31230 = {30'b0, waitticks};  // uext
  assign n31231 = {23'b0, new_cycles};  // uext
  assign n31232 = {1'b0, n31231};  // uext
  assign n31233 = n31230 - n31232;
  assign n31234 = n31233[1:0];  // trunc
  assign n31236 = n31250 ? 1'b0 : n31205;
  assign n31238 = n31251 ? 1'b1 : n31121;
  assign n31240 = n31252 ? 1'b1 : n31125;
  assign n31242 = n31229 ? 2'b00 : n31234;
  assign n31244 = n31254 ? 2'b00 : state;
  assign n31245 = n31229 & new_cycles_valid;
  assign n31246 = n31229 & new_cycles_valid;
  assign n31247 = n31229 & new_cycles_valid;
  assign n31248 = n31253 ? n31242 : n31211;
  assign n31249 = n31229 & new_cycles_valid;
  assign n31250 = n31245 & n31226;
  assign n31251 = n31246 & n31226;
  assign n31252 = n31247 & n31226;
  assign n31253 = new_cycles_valid & n31226;
  assign n31254 = n31249 & n31226;
  assign n31255 = ~lowprio_pending;
  assign n31258 = n31255 ? 1'b1 : 1'b0;
  assign n31260 = allow_on ? n31258 : 1'b0;
  assign n31262 = allow_on ? 2'b01 : n31244;
  assign n31264 = state == 2'b00;
  assign n31265 = ~n31729;
  assign n31266 = n31265 & allow_on;
  assign n31267 = addr_source[27:2]; // extract
  assign n31269 = {n31267, 2'b00};
  assign n31270 = addr_source[27:1]; // extract
  assign n31272 = {n31270, 1'b0};
  assign n31273 = transfer_type_dw ? n31269 : n31272;
  assign n31276 = transfer_type_dw ? 2'b10 : 2'b01;
  assign n31278 = count - 17'b00000000000000001;
  assign n31279 = addr_source[27:24]; // extract
  assign n31280 = addr_source[27]; // extract
  assign n31281 = ~n31280;
  assign n31282 = addr_target[27]; // extract
  assign n31283 = n31282 & n31281;
  assign n31286 = n31283 ? 1'b1 : 1'b0;
  assign n31289 = n31266 ? 1'b1 : 1'b0;
  assign n31291 = n31266 ? first : 1'b0;
  assign n31293 = n31266 ? transfer_type_dw : 1'b0;
  assign n31295 = n31266 ? n31286 : 1'b0;
  assign n31297 = n31266 ? n31279 : 4'b0000;
  assign n31298 = n31266 ? n31273 : n31733;
  assign n31300 = n31266 ? 1'b1 : n31734;
  assign n31303 = n31266 ? 1'b1 : 1'b0;
  assign n31304 = n31266 ? n31276 : n31736;
  assign n31306 = n31266 ? 1'b0 : n31209;
  assign n31307 = n31266 ? n31278 : n31166;
  assign n31309 = n31266 ? 2'b10 : n31244;
  assign n31311 = state == 2'b01;
  assign n31312 = addr_target[27:2]; // extract
  assign n31314 = {n31312, 2'b00};
  assign n31315 = addr_target[27:1]; // extract
  assign n31317 = {n31315, 1'b0};
  assign n31318 = transfer_type_dw ? n31314 : n31317;
  assign n31320 = $unsigned(addr_source) >= $unsigned(28'b0010000000000000000000000000);
  assign n31321 = ~dma_bus_unread;
  assign n31322 = n31321 & n31320;
  assign n31323 = dma_bus_din[15:0]; // extract
  assign n31324 = dma_bus_din[15:0]; // extract
  assign n31325 = {n31323, n31324};
  assign n31326 = transfer_type_dw ? dma_bus_din : n31325;
  assign n31327 = n31428 ? n31326 : n31731;
  assign n31330 = n31322 ? 1'b1 : 1'b0;
  assign n31331 = n31322 ? dma_bus_din : last_dma_in;
  assign n31332 = {30'b0, source_adr_control};  // uext
  assign n31334 = n31332 == 32'b00000000000000000000000000000000;
  assign n31335 = {30'b0, source_adr_control};  // uext
  assign n31337 = n31335 == 32'b00000000000000000000000000000011;
  assign n31338 = n31334 | n31337;
  assign n31340 = $unsigned(addr_source) >= $unsigned(28'b1000000000000000000000000000);
  assign n31342 = $unsigned(addr_source) < $unsigned(28'b1110000000000000000000000000);
  assign n31343 = n31342 & n31340;
  assign n31344 = n31338 | n31343;
  assign n31346 = addr_source + 28'b0000000000000000000000000100;
  assign n31347 = {30'b0, source_adr_control};  // uext
  assign n31349 = n31347 == 32'b00000000000000000000000000000001;
  assign n31351 = addr_source - 28'b0000000000000000000000000100;
  assign n31352 = n31349 ? n31351 : n31163;
  assign n31353 = n31344 ? n31346 : n31352;
  assign n31354 = {30'b0, dest_addr_control};  // uext
  assign n31356 = n31354 == 32'b00000000000000000000000000000000;
  assign n31357 = {30'b0, dest_addr_control};  // uext
  assign n31359 = n31357 == 32'b00000000000000000000000000000011;
  assign n31360 = {30'b0, start_timing};  // uext
  assign n31362 = n31360 != 32'b00000000000000000000000000000011;
  assign n31363 = n31362 & n31359;
  assign n31364 = n31356 | n31363;
  assign n31366 = addr_target + 28'b0000000000000000000000000100;
  assign n31367 = {30'b0, dest_addr_control};  // uext
  assign n31369 = n31367 == 32'b00000000000000000000000000000001;
  assign n31371 = addr_target - 28'b0000000000000000000000000100;
  assign n31372 = n31369 ? n31371 : n31165;
  assign n31373 = n31364 ? n31366 : n31372;
  assign n31374 = {30'b0, source_adr_control};  // uext
  assign n31376 = n31374 == 32'b00000000000000000000000000000000;
  assign n31377 = {30'b0, source_adr_control};  // uext
  assign n31379 = n31377 == 32'b00000000000000000000000000000011;
  assign n31380 = n31376 | n31379;
  assign n31382 = $unsigned(addr_source) >= $unsigned(28'b1000000000000000000000000000);
  assign n31384 = $unsigned(addr_source) < $unsigned(28'b1110000000000000000000000000);
  assign n31385 = n31384 & n31382;
  assign n31386 = n31380 | n31385;
  assign n31388 = addr_source + 28'b0000000000000000000000000010;
  assign n31389 = {30'b0, source_adr_control};  // uext
  assign n31391 = n31389 == 32'b00000000000000000000000000000001;
  assign n31393 = addr_source - 28'b0000000000000000000000000010;
  assign n31394 = n31391 ? n31393 : n31163;
  assign n31395 = n31386 ? n31388 : n31394;
  assign n31396 = {30'b0, dest_addr_control};  // uext
  assign n31398 = n31396 == 32'b00000000000000000000000000000000;
  assign n31399 = {30'b0, dest_addr_control};  // uext
  assign n31401 = n31399 == 32'b00000000000000000000000000000011;
  assign n31402 = {30'b0, start_timing};  // uext
  assign n31404 = n31402 != 32'b00000000000000000000000000000011;
  assign n31405 = n31404 & n31401;
  assign n31406 = n31398 | n31405;
  assign n31408 = addr_target + 28'b0000000000000000000000000010;
  assign n31409 = {30'b0, dest_addr_control};  // uext
  assign n31411 = n31409 == 32'b00000000000000000000000000000001;
  assign n31413 = addr_target - 28'b0000000000000000000000000010;
  assign n31414 = n31411 ? n31413 : n31165;
  assign n31415 = n31406 ? n31408 : n31414;
  assign n31416 = transfer_type_dw ? n31353 : n31395;
  assign n31417 = transfer_type_dw ? n31373 : n31415;
  assign n31418 = addr_target[27:24]; // extract
  assign n31421 = dma_bus_done ? 1'b1 : 1'b0;
  assign n31423 = dma_bus_done ? first : 1'b0;
  assign n31425 = dma_bus_done ? transfer_type_dw : 1'b0;
  assign n31427 = dma_bus_done ? n31418 : 4'b0000;
  assign n31428 = n31322 & dma_bus_done;
  assign n31430 = dma_bus_done ? n31330 : 1'b0;
  assign n31431 = dma_bus_done ? n31318 : n31733;
  assign n31433 = dma_bus_done ? 1'b0 : n31734;
  assign n31436 = dma_bus_done ? 1'b1 : 1'b0;
  assign n31437 = dma_bus_done ? n31331 : n31737;
  assign n31438 = dma_bus_done ? n31416 : n31163;
  assign n31439 = dma_bus_done ? n31417 : n31165;
  assign n31441 = dma_bus_done ? 2'b11 : n31244;
  assign n31443 = state == 2'b10;
  assign n31445 = count == 17'b00000000000000000;
  assign n31446 = {30'b0, start_timing};  // uext
  assign n31448 = n31446 != 32'b00000000000000000000000000000000;
  assign n31449 = n31448 & esc_repeat ;
  assign n31450 = {30'b0, start_timing};  // uext
  assign n31452 = n31450 == 32'b00000000000000000000000000000011;
  assign n31454 = 1'b1 & n31452;
  assign n31455 = cnt_l[13:0]; // extract
  assign n31457 = n31455 == 14'b00000000000000;
  assign n31458 = cnt_l[13:0]; // extract
  assign n31460 = {3'b000, n31458};
  assign n31462 = n31457 ? 17'b00100000000000000 : n31460;
  assign n31463 = {30'b0, dest_addr_control};  // uext
  assign n31465 = n31463 == 32'b00000000000000000000000000000011;
  assign n31468 = dad[26:0]; // extract
  assign n31469 = {1'b0, n31468};
  assign n31470 = n31465 ? n31469 : n31165;
  assign n31471 = n31454 ? n31165 : n31470;
  assign n31473 = n31454 ? 17'b00000000000000100 : n31462;
  assign n31475 = n31449 ? n31223 : 1'b0;
  assign n31477 = n31498 ? 1'b1 : n31207;
  assign n31478 = n31500 ? n31471 : n31165;
  assign n31479 = n31501 ? n31473 : n31166;
  assign n31481 = n31445 ? cnt_h_irq_on : 1'b0;
  assign n31482 = n31496 ? n31475 : n31223;
  assign n31484 = n31497 ? 1'b0 : n31238;
  assign n31485 = n31449 & n31445;
  assign n31487 = n31499 ? 1'b0 : n31240;
  assign n31488 = n31449 & n31445;
  assign n31489 = n31449 & n31445;
  assign n31492 = n31445 ? 2'b00 : 2'b01;
  assign n31495 = dma_bus_done ? n31481 : 1'b0;
  assign n31496 = n31445 & dma_bus_done;
  assign n31497 = n31445 & dma_bus_done;
  assign n31498 = n31485 & dma_bus_done;
  assign n31499 = n31445 & dma_bus_done;
  assign n31500 = n31488 & dma_bus_done;
  assign n31501 = n31489 & dma_bus_done;
  assign n31502 = dma_bus_done ? n31492 : n31244;
  assign n31504 = state == 2'b11;
  assign n31505 = {n31504, n31443, n31311, n31264};
  always @*
    case (n31505)
      4'b1000: n31508 = n31495;
      4'b0100: n31508 = 1'b0;
      4'b0010: n31508 = 1'b0;
      4'b0001: n31508 = 1'b0;
      default: n31508 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31511 = 1'b0;
      4'b0100: n31511 = n31421;
      4'b0010: n31511 = n31289;
      4'b0001: n31511 = 1'b0;
      default: n31511 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31514 = 1'b0;
      4'b0100: n31514 = n31423;
      4'b0010: n31514 = n31291;
      4'b0001: n31514 = 1'b0;
      default: n31514 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31517 = 1'b0;
      4'b0100: n31517 = n31425;
      4'b0010: n31517 = n31293;
      4'b0001: n31517 = 1'b0;
      default: n31517 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31520 = 1'b0;
      4'b0100: n31520 = 1'b0;
      4'b0010: n31520 = n31295;
      4'b0001: n31520 = 1'b0;
      default: n31520 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31523 = 1'b0;
      4'b0100: n31523 = 1'b0;
      4'b0010: n31523 = 1'b0;
      4'b0001: n31523 = n31260;
      default: n31523 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31526 = 4'b0000;
      4'b0100: n31526 = n31427;
      4'b0010: n31526 = n31297;
      4'b0001: n31526 = 4'b0000;
      default: n31526 = 4'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31528 = n31731;
      4'b0100: n31528 = n31327;
      4'b0010: n31528 = n31731;
      4'b0001: n31528 = n31731;
      default: n31528 = 32'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31531 = 1'b0;
      4'b0100: n31531 = n31430;
      4'b0010: n31531 = 1'b0;
      4'b0001: n31531 = 1'b0;
      default: n31531 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31533 = n31733;
      4'b0100: n31533 = n31431;
      4'b0010: n31533 = n31298;
      4'b0001: n31533 = n31733;
      default: n31533 = 28'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31535 = n31734;
      4'b0100: n31535 = n31433;
      4'b0010: n31535 = n31300;
      4'b0001: n31535 = n31734;
      default: n31535 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31538 = 1'b0;
      4'b0100: n31538 = n31436;
      4'b0010: n31538 = n31303;
      4'b0001: n31538 = 1'b0;
      default: n31538 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31540 = n31736;
      4'b0100: n31540 = n31736;
      4'b0010: n31540 = n31304;
      4'b0001: n31540 = n31736;
      default: n31540 = 2'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31542 = n31737;
      4'b0100: n31542 = n31437;
      4'b0010: n31542 = n31737;
      4'b0001: n31542 = n31737;
      default: n31542 = 32'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31544 = n31482;
      4'b0100: n31544 = n31223;
      4'b0010: n31544 = n31223;
      4'b0001: n31544 = n31223;
      default: n31544 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31546 = n31484;
      4'b0100: n31546 = n31238;
      4'b0010: n31546 = n31238;
      4'b0001: n31546 = n31238;
      default: n31546 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31548 = n31477;
      4'b0100: n31548 = n31207;
      4'b0010: n31548 = n31207;
      4'b0001: n31548 = n31207;
      default: n31548 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31550 = n31209;
      4'b0100: n31550 = n31209;
      4'b0010: n31550 = n31306;
      4'b0001: n31550 = n31209;
      default: n31550 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31552 = n31487;
      4'b0100: n31552 = n31240;
      4'b0010: n31552 = n31240;
      4'b0001: n31552 = n31240;
      default: n31552 = 1'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31554 = n31163;
      4'b0100: n31554 = n31438;
      4'b0010: n31554 = n31163;
      4'b0001: n31554 = n31163;
      default: n31554 = 28'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31556 = n31478;
      4'b0100: n31556 = n31439;
      4'b0010: n31556 = n31165;
      4'b0001: n31556 = n31165;
      default: n31556 = 28'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31558 = n31479;
      4'b0100: n31558 = n31166;
      4'b0010: n31558 = n31307;
      4'b0001: n31558 = n31166;
      default: n31558 = 17'bX;
    endcase
  always @*
    case (n31505)
      4'b1000: n31560 = n31502;
      4'b0100: n31560 = n31441;
      4'b0010: n31560 = n31309;
      4'b0001: n31560 = n31262;
      default: n31560 = 2'bX;
    endcase
  assign n31562 = running ? n31508 : 1'b0;
  assign n31564 = running ? n31511 : 1'b0;
  assign n31566 = running ? n31514 : 1'b0;
  assign n31568 = running ? n31517 : 1'b0;
  assign n31570 = running ? n31520 : 1'b0;
  assign n31572 = running ? n31523 : 1'b0;
  assign n31574 = running ? n31526 : 4'b0000;
  assign n31575 = n31608 ? n31528 : n31731;
  assign n31577 = running ? n31531 : 1'b0;
  assign n31578 = n31611 ? n31533 : n31733;
  assign n31579 = n31612 ? n31535 : n31734;
  assign n31581 = running ? n31538 : 1'b0;
  assign n31582 = n31615 ? n31540 : n31736;
  assign n31583 = n31616 ? n31542 : n31737;
  assign n31584 = running ? n31544 : n31223;
  assign n31585 = running ? n31546 : n31238;
  assign n31586 = running ? n31548 : n31207;
  assign n31587 = running ? n31550 : n31209;
  assign n31588 = running ? n31552 : n31240;
  assign n31589 = n31623 ? n31554 : n31163;
  assign n31590 = n31624 ? n31556 : n31165;
  assign n31591 = n31625 ? n31558 : n31166;
  assign n31592 = running ? n31560 : n31244;
  assign n31594 = n31180 ? n31562 : 1'b0;
  assign n31595 = n31180 ? n31236 : n31724;
  assign n31597 = n31180 ? n31564 : 1'b0;
  assign n31599 = n31180 ? n31566 : 1'b0;
  assign n31601 = n31180 ? n31568 : 1'b0;
  assign n31603 = n31180 ? n31570 : 1'b0;
  assign n31605 = n31180 ? n31572 : 1'b0;
  assign n31607 = n31180 ? n31574 : 4'b0000;
  assign n31608 = running & n31180;
  assign n31610 = n31180 ? n31577 : 1'b0;
  assign n31611 = running & n31180;
  assign n31612 = running & n31180;
  assign n31614 = n31180 ? n31581 : 1'b0;
  assign n31615 = running & n31180;
  assign n31616 = running & n31180;
  assign n31617 = n31180 ? n31584 : n31167;
  assign n31618 = n31180 ? n31585 : n31121;
  assign n31619 = n31180 ? n31586 : n31169;
  assign n31620 = n31180 ? n31587 : first;
  assign n31621 = n31180 ? n31588 : n31125;
  assign n31622 = n31180 ? n31248 : waitticks;
  assign n31623 = running & n31180;
  assign n31624 = running & n31180;
  assign n31625 = running & n31180;
  assign n31626 = n31217 & n31180;
  assign n31627 = n31180 ? n31592 : state;
  assign n31629 = reset ? 1'b0 : n31594;
  assign n31631 = reset ? n31724 : n31595;
  assign n31633 = reset ? 1'b0 : n31597;
  assign n31636 = reset ? 1'b0 : n31599;
  assign n31639 = reset ? 1'b0 : n31601;
  assign n31642 = reset ? 1'b0 : n31603;
  assign n31645 = reset ? 1'b0 : n31605;
  assign n31648 = reset ? 4'b0000 : n31607;
  assign n31650 = reset ? n31731 : n31575;
  assign n31652 = reset ? 1'b0 : n31610;
  assign n31654 = reset ? n31733 : n31578;
  assign n31655 = reset ? n31734 : n31579;
  assign n31657 = reset ? 1'b0 : n31614;
  assign n31659 = reset ? n31736 : n31582;
  assign n31660 = reset ? n31737 : n31583;
  assign n31661 = reset ? n31103 : n31617;
  assign n31662 = reset ? n31104 : n31618;
  assign n31663 = reset ? n31105 : n31619;
  assign n31664 = reset ? n31106 : n31620;
  assign n31665 = reset ? n31115 : n31621;
  assign n31667 = reset ? 2'b00 : n31622;
  assign n31668 = reset ? n31107 : n31158;
  assign n31669 = reset ? n31109 : n31159;
  assign n31670 = reset ? n31111 : n31160;
  assign n31671 = reset ? n31113 : n31161;
  assign n31672 = reset ? n31114 : n31162;
  assign n31673 = reset ? savestate_dmasource : n31589;
  assign n31674 = reset ? savestate_dmatarget : n31590;
  assign n31675 = reset ? n31102 : n31591;
  assign n31676 = reset ? fullcount : n31212;
  assign n31678 = reset ? 2'b00 : n31627;
  assign n31711 = {dmaon, 1'b0, transfer_type_dw, esc_repeat , start_timing, source_adr_control, dest_addr_control, first, waiting, n31088, enable, count};
  assign n31712 = n31074 | n31077;
  assign n31713 = n31712 | n31080;
  assign n31714 = n31040 | n31044;
  assign n31715 = n31714 | n31048;
  assign n31716 = n31715 | n31052;
  assign n31717 = n31716 | n31055;
  assign n31718 = n31717 | n31058;
  assign n31719 = n31718 | n31061;
  assign n31720 = n31719 | n31064;
  assign n31721 = n31720 | n31067;
  assign n31722 = n31721 | n31070;
  always @(posedge clk100)
    n31723 <= n31629;
  initial
    n31723 = 1'b0;
  always @(posedge clk100)
    n31724 <= n31631;
  initial
    n31724 = 1'b0;
  always @(posedge clk100)
    n31725 <= n31633;
  initial
    n31725 = 1'b0;
  always @(posedge clk100)
    n31726 <= n31636;
  initial
    n31726 = 1'b0;
  always @(posedge clk100)
    n31727 <= n31639;
  initial
    n31727 = 1'b0;
  always @(posedge clk100)
    n31728 <= n31642;
  initial
    n31728 = 1'b0;
  always @(posedge clk100)
    n31729 <= n31645;
  initial
    n31729 = 1'b0;
  always @(posedge clk100)
    n31730 <= n31648;
  initial
    n31730 = 4'b0000;
  always @(posedge clk100)
    n31731 <= n31650;
  initial
    n31731 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n31732 <= n31652;
  initial
    n31732 = 1'b0;
  always @(posedge clk100)
    n31733 <= n31654;
  initial
    n31733 = 28'b0000000000000000000000000000;
  always @(posedge clk100)
    n31734 <= n31655;
  initial
    n31734 = 1'b0;
  always @(posedge clk100)
    n31735 <= n31657;
  initial
    n31735 = 1'b0;
  always @(posedge clk100)
    n31736 <= n31659;
  initial
    n31736 = 2'b00;
  always @(posedge clk100)
    n31737 <= n31660;
  initial
    n31737 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n31738 <= n31661;
  initial
    n31738 = 1'b0;
  always @(posedge clk100)
    n31739 <= n31662;
  initial
    n31739 = 1'b0;
  always @(posedge clk100)
    n31740 <= n31663;
  initial
    n31740 = 1'b0;
  always @(posedge clk100)
    n31741 <= n31664;
  initial
    n31741 = 1'b0;
  always @(posedge clk100)
    n31742 <= n31665;
  initial
    n31742 = 1'b0;
  always @(posedge clk100)
    n31743 <= n31667;
  initial
    n31743 = 2'b00;
  always @(posedge clk100)
    n31744 <= n31668;
  always @(posedge clk100)
    n31745 <= n31669;
  always @(posedge clk100)
    n31746 <= n31670;
  always @(posedge clk100)
    n31747 <= n31671;
  always @(posedge clk100)
    n31748 <= n31672;
  always @(posedge clk100)
    n31749 <= n31673;
  always @(posedge clk100)
    n31750 <= n31674;
  always @(posedge clk100)
    n31751 <= n31675;
  always @(posedge clk100)
    n31752 <= n31676;
  always @(posedge clk100)
    n31753 <= n31678;
  initial
    n31753 = 2'b00;
  initial n31744 = 0;
  initial n31745 = 0;
  initial n31746 = 0;
  initial n31747 = 0;
  initial n31748 = 0;
  initial n31749 = 0;
  initial n31750 = 0;
  initial n31751 = 0;
  initial n31752 = 0;
endmodule

module gba_dma_module_Barch_0_b133873af28d93d929744466c8fe163c1a87d694
  (input  clk100,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output irp_dma,
   output dma_on,
   input  allow_on,
   output dma_soon,
   input  lowprio_pending,
   input  sound_dma_req,
   input  hblank_trigger,
   input  vblank_trigger,
   input  videodma_start,
   input  videodma_stop,
   output dma_new_cycles,
   output dma_first_cycles,
   output dma_dword_cycles,
   output dma_torom,
   output dma_init_cycles,
   output [3:0] dma_cycles_adrup,
   output [16:0] dma_eepromcount,
   output [31:0] last_dma_out,
   output last_dma_valid,
   input  [31:0] last_dma_in,
   output [27:0] dma_bus_adr,
   output dma_bus_rnw,
   output dma_bus_ena,
   output [1:0] dma_bus_acc,
   output [31:0] dma_bus_dout,
   input  [31:0] dma_bus_din,
   input  dma_bus_done,
   input  dma_bus_unread,
   output is_idle);
  wire [101:0] esc_n30190_o ;
  wire [31:0] n30191;
  wire [31:0] n30192;
  wire [27:0] n30193;
  wire n30194;
  wire n30195;
  wire n30196;
  wire [1:0] n30197;
  wire [3:0] n30198;
  wire n30199;
  wire [101:0] esc_n30201_o ;
  wire [31:0] n30202;
  wire [31:0] n30203;
  wire [27:0] n30204;
  wire n30205;
  wire n30206;
  wire n30207;
  wire [1:0] n30208;
  wire [3:0] n30209;
  wire n30210;
  wire [31:0] sad;
  wire [31:0] dad;
  wire [15:0] cnt_l;
  wire [1:0] cnt_h_dest_addr_control;
  wire [1:0] cnt_h_source_adr_control;
  wire cnt_h_dma_repeat;
  wire cnt_h_dma_transfer_type;
  wire [1:0] cnt_h_dma_start_timing;
  wire cnt_h_irq_on;
  wire cnt_h_dma_enable;
  wire cnt_h_dma_enable_written;
  wire enable;
  wire running;
  wire waiting;
  wire first;
  wire dmaon;
  wire [1:0] waitticks;
  wire [1:0] dest_addr_control;
  wire [1:0] source_adr_control;
  wire [1:0] start_timing;
  wire esc_repeat ;
  wire transfer_type_dw;
  wire [27:0] addr_source;
  wire [27:0] addr_target;
  wire [16:0] count;
  wire [16:0] fullcount;
  wire [1:0] state;
  wire [27:0] savestate_dmasource;
  wire [27:0] savestate_dmatarget;
  wire [30:0] savestate_dmamixed;
  wire [30:0] savestate_dmamixed_back;
  wire [31:0] esc_isad_dout ;
  wire esc_isad_written ;
  wire [3:0] esc_isad_bena ;
  wire [101:0] n30263;
  localparam [31:0] n30265 = 32'b00000000000000000000000000000000;
  wire [31:0] esc_idad_dout ;
  wire esc_idad_written ;
  wire [3:0] esc_idad_bena ;
  wire [101:0] n30267;
  localparam [31:0] n30269 = 32'b00000000000000000000000000000000;
  wire [15:0] esc_icnt_l_dout ;
  wire esc_icnt_l_written ;
  wire [3:0] esc_icnt_l_bena ;
  wire [101:0] n30271;
  localparam [15:0] n30273 = 16'b0000000000000000;
  wire [1:0] esc_icnt_h_dest_addr_control_dout ;
  wire esc_icnt_h_dest_addr_control_written ;
  wire [3:0] esc_icnt_h_dest_addr_control_bena ;
  wire [101:0] n30275;
  wire [1:0] esc_icnt_h_source_adr_control_dout ;
  wire esc_icnt_h_source_adr_control_written ;
  wire [3:0] esc_icnt_h_source_adr_control_bena ;
  wire [101:0] n30278;
  wire esc_icnt_h_dma_repeat_dout ;
  wire esc_icnt_h_dma_repeat_written ;
  wire [3:0] esc_icnt_h_dma_repeat_bena ;
  wire [101:0] n30281;
  wire esc_icnt_h_dma_transfer_type_dout ;
  wire esc_icnt_h_dma_transfer_type_written ;
  wire [3:0] esc_icnt_h_dma_transfer_type_bena ;
  wire [101:0] n30284;
  wire [1:0] esc_icnt_h_dma_start_timing_dout ;
  wire esc_icnt_h_dma_start_timing_written ;
  wire [3:0] esc_icnt_h_dma_start_timing_bena ;
  wire [101:0] n30287;
  wire esc_icnt_h_irq_on_dout ;
  wire esc_icnt_h_irq_on_written ;
  wire [3:0] esc_icnt_h_irq_on_bena ;
  wire [101:0] n30290;
  wire esc_icnt_h_dma_enable_dout ;
  wire [3:0] esc_icnt_h_dma_enable_bena ;
  wire [101:0] n30293;
  wire esc_isavestate_dmasource_written ;
  wire [3:0] esc_isavestate_dmasource_bena ;
  wire [101:0] n30297;
  wire esc_isavestate_dmatarget_written ;
  wire [3:0] esc_isavestate_dmatarget_bena ;
  wire [101:0] n30300;
  wire esc_isavestate_dmamixed_written ;
  wire [3:0] esc_isavestate_dmamixed_bena ;
  wire [101:0] n30303;
  wire [31:0] n30307;
  wire n30309;
  wire n30310;
  wire n30311;
  wire n30319;
  wire n30320;
  wire [16:0] n30325;
  wire n30326;
  wire n30327;
  wire n30328;
  wire n30329;
  wire [1:0] n30330;
  wire [1:0] n30332;
  wire [1:0] n30334;
  wire n30336;
  wire n30337;
  wire n30338;
  wire n30339;
  wire n30340;
  wire n30342;
  wire n30344;
  wire n30346;
  wire n30348;
  wire n30350;
  wire n30352;
  wire n30353;
  wire [26:0] n30360;
  wire [26:0] n30362;
  wire [13:0] n30363;
  wire n30365;
  wire [13:0] n30366;
  wire [16:0] n30368;
  wire [16:0] n30370;
  wire n30374;
  wire [1:0] n30375;
  wire [1:0] n30376;
  wire [1:0] n30377;
  wire n30378;
  wire n30379;
  wire [27:0] n30380;
  wire [27:0] n30381;
  wire [27:0] n30382;
  wire [27:0] n30383;
  wire [16:0] n30384;
  wire n30385;
  wire n30386;
  wire n30387;
  wire n30388;
  wire n30389;
  wire n30390;
  wire n30391;
  wire n30392;
  wire n30393;
  wire n30394;
  wire n30395;
  wire n30396;
  wire n30398;
  wire [31:0] n30399;
  wire n30401;
  wire [31:0] n30402;
  wire n30404;
  wire n30405;
  wire n30406;
  wire [31:0] n30407;
  wire n30409;
  wire n30410;
  wire n30411;
  wire [31:0] n30412;
  wire n30414;
  wire n30415;
  wire n30416;
  wire [31:0] n30417;
  wire n30419;
  wire n30420;
  wire n30421;
  wire n30423;
  wire n30425;
  wire n30427;
  wire [1:0] n30429;
  wire [16:0] n30430;
  wire n30431;
  wire n30432;
  wire n30433;
  wire n30434;
  wire n30435;
  wire [31:0] n30436;
  wire n30438;
  wire n30439;
  wire n30441;
  wire [31:0] n30442;
  wire n30444;
  wire [7:0] n30446;
  wire n30447;
  wire [31:0] n30448;
  wire [30:0] n30449;
  wire [31:0] n30450;
  wire [31:0] n30451;
  wire [1:0] n30452;
  wire n30454;
  wire n30456;
  wire n30458;
  wire [1:0] n30460;
  wire [1:0] n30462;
  wire n30463;
  wire n30464;
  wire n30465;
  wire [1:0] n30466;
  wire n30467;
  wire n30468;
  wire n30469;
  wire n30470;
  wire n30471;
  wire n30472;
  wire n30473;
  wire n30476;
  wire n30478;
  wire [1:0] n30480;
  wire n30482;
  wire n30483;
  wire n30484;
  wire [25:0] n30485;
  wire [27:0] n30487;
  wire [26:0] n30488;
  wire [27:0] n30490;
  wire [27:0] n30491;
  wire [1:0] n30494;
  wire [16:0] n30496;
  wire [3:0] n30497;
  wire n30498;
  wire n30499;
  wire n30500;
  wire n30501;
  wire n30504;
  wire n30507;
  wire n30509;
  wire n30511;
  wire n30513;
  wire [3:0] n30515;
  wire [27:0] n30516;
  wire n30518;
  wire n30521;
  wire [1:0] n30522;
  wire n30524;
  wire [16:0] n30525;
  wire [1:0] n30527;
  wire n30529;
  wire [25:0] n30530;
  wire [27:0] n30532;
  wire [26:0] n30533;
  wire [27:0] n30535;
  wire [27:0] n30536;
  wire n30538;
  wire n30539;
  wire n30540;
  wire [15:0] n30541;
  wire [15:0] n30542;
  wire [31:0] n30543;
  wire [31:0] n30544;
  wire [31:0] n30545;
  wire n30548;
  wire [31:0] n30549;
  wire [31:0] n30550;
  wire n30552;
  wire [31:0] n30553;
  wire n30555;
  wire n30556;
  wire n30558;
  wire n30560;
  wire n30561;
  wire n30562;
  wire [27:0] n30564;
  wire [31:0] n30565;
  wire n30567;
  wire [27:0] n30569;
  wire [27:0] n30570;
  wire [27:0] n30571;
  wire [31:0] n30572;
  wire n30574;
  wire [31:0] n30575;
  wire n30577;
  wire [31:0] n30578;
  wire n30580;
  wire n30581;
  wire n30582;
  wire [27:0] n30584;
  wire [31:0] n30585;
  wire n30587;
  wire [27:0] n30589;
  wire [27:0] n30590;
  wire [27:0] n30591;
  wire [31:0] n30592;
  wire n30594;
  wire [31:0] n30595;
  wire n30597;
  wire n30598;
  wire n30600;
  wire n30602;
  wire n30603;
  wire n30604;
  wire [27:0] n30606;
  wire [31:0] n30607;
  wire n30609;
  wire [27:0] n30611;
  wire [27:0] n30612;
  wire [27:0] n30613;
  wire [31:0] n30614;
  wire n30616;
  wire [31:0] n30617;
  wire n30619;
  wire [31:0] n30620;
  wire n30622;
  wire n30623;
  wire n30624;
  wire [27:0] n30626;
  wire [31:0] n30627;
  wire n30629;
  wire [27:0] n30631;
  wire [27:0] n30632;
  wire [27:0] n30633;
  wire [27:0] n30634;
  wire [27:0] n30635;
  wire [3:0] n30636;
  wire n30639;
  wire n30641;
  wire n30643;
  wire [3:0] n30645;
  wire n30646;
  wire n30648;
  wire [27:0] n30649;
  wire n30651;
  wire n30654;
  wire [31:0] n30655;
  wire [27:0] n30656;
  wire [27:0] n30657;
  wire [1:0] n30659;
  wire n30661;
  wire n30663;
  wire [31:0] n30664;
  wire n30666;
  wire n30667;
  wire [13:0] n30671;
  wire n30673;
  wire [13:0] n30674;
  wire [16:0] n30676;
  wire [16:0] n30678;
  wire [31:0] n30679;
  wire n30681;
  wire [26:0] n30684;
  wire [27:0] n30685;
  wire [27:0] n30686;
  wire n30688;
  wire n30690;
  wire n30691;
  wire [16:0] n30692;
  wire n30694;
  wire n30695;
  wire n30697;
  wire n30698;
  wire n30700;
  wire n30701;
  wire n30702;
  wire [1:0] n30705;
  wire n30708;
  wire n30709;
  wire n30710;
  wire n30711;
  wire n30712;
  wire n30713;
  wire n30714;
  wire [1:0] n30715;
  wire n30717;
  wire [3:0] n30718;
  reg n30721;
  reg n30724;
  reg n30727;
  reg n30730;
  reg n30733;
  reg n30736;
  reg [3:0] n30739;
  reg [31:0] n30741;
  reg n30744;
  reg [27:0] n30746;
  reg n30748;
  reg n30751;
  reg [1:0] n30753;
  reg [31:0] n30755;
  reg n30757;
  reg n30759;
  reg n30761;
  reg n30763;
  reg n30765;
  reg [27:0] n30767;
  reg [27:0] n30769;
  reg [16:0] n30771;
  reg [1:0] n30773;
  wire n30775;
  wire n30777;
  wire n30779;
  wire n30781;
  wire n30783;
  wire n30785;
  wire [3:0] n30787;
  wire [31:0] n30788;
  wire n30790;
  wire [27:0] n30791;
  wire n30792;
  wire n30794;
  wire [1:0] n30795;
  wire [31:0] n30796;
  wire n30797;
  wire n30798;
  wire n30799;
  wire n30800;
  wire n30801;
  wire [27:0] n30802;
  wire [27:0] n30803;
  wire [16:0] n30804;
  wire [1:0] n30805;
  wire n30807;
  wire n30808;
  wire n30810;
  wire n30812;
  wire n30814;
  wire n30816;
  wire n30818;
  wire [3:0] n30820;
  wire n30821;
  wire n30823;
  wire n30824;
  wire n30825;
  wire n30827;
  wire n30828;
  wire n30829;
  wire n30830;
  wire n30831;
  wire n30832;
  wire n30833;
  wire n30834;
  wire [1:0] n30835;
  wire n30836;
  wire n30837;
  wire n30838;
  wire n30839;
  wire [1:0] n30840;
  wire n30842;
  wire n30844;
  wire n30846;
  wire n30849;
  wire n30852;
  wire n30855;
  wire n30858;
  wire [3:0] n30861;
  wire [31:0] n30863;
  wire n30865;
  wire [27:0] n30867;
  wire n30868;
  wire n30870;
  wire [1:0] n30872;
  wire [31:0] n30873;
  wire n30874;
  wire n30875;
  wire n30876;
  wire n30877;
  wire n30878;
  wire [1:0] n30880;
  wire [1:0] n30881;
  wire [1:0] n30882;
  wire [1:0] n30883;
  wire n30884;
  wire n30885;
  wire [27:0] n30886;
  wire [27:0] n30887;
  wire [16:0] n30888;
  wire [16:0] n30889;
  wire [1:0] n30891;
  wire [30:0] n30924;
  wire [101:0] n30925;
  wire [101:0] n30926;
  wire [101:0] n30927;
  wire [101:0] n30928;
  wire [101:0] n30929;
  wire [101:0] n30930;
  wire [101:0] n30931;
  wire [101:0] n30932;
  wire [101:0] n30933;
  wire [101:0] n30934;
  wire [101:0] n30935;
  reg n30936;
  reg n30937;
  reg n30938;
  reg n30939;
  reg n30940;
  reg n30941;
  reg n30942;
  reg [3:0] n30943;
  reg [31:0] n30944;
  reg n30945;
  reg [27:0] n30946;
  reg n30947;
  reg n30948;
  reg [1:0] n30949;
  reg [31:0] n30950;
  reg n30951;
  reg n30952;
  reg n30953;
  reg n30954;
  reg n30955;
  reg [1:0] n30956;
  reg [1:0] n30957;
  reg [1:0] n30958;
  reg [1:0] n30959;
  reg n30960;
  reg n30961;
  reg [27:0] n30962;
  reg [27:0] n30963;
  reg [16:0] n30964;
  reg [16:0] n30965;
  reg [1:0] n30966;
  assign irp_dma = n30936; //(module output)
  assign dma_on = dmaon; //(module output)
  assign dma_soon = n30937; //(module output)
  assign dma_new_cycles = n30938; //(module output)
  assign dma_first_cycles = n30939; //(module output)
  assign dma_dword_cycles = n30940; //(module output)
  assign dma_torom = n30941; //(module output)
  assign dma_init_cycles = n30942; //(module output)
  assign dma_cycles_adrup = n30943; //(module output)
  assign dma_eepromcount = fullcount; //(module output)
  assign last_dma_out = n30944; //(module output)
  assign last_dma_valid = n30945; //(module output)
  assign dma_bus_adr = n30946; //(module output)
  assign dma_bus_rnw = n30947; //(module output)
  assign dma_bus_ena = n30948; //(module output)
  assign dma_bus_acc = n30949; //(module output)
  assign dma_bus_dout = n30950; //(module output)
  assign is_idle = n30320; //(module output)
  assign tx_savestate_bus = n30926; // (inout - port)
  assign esc_n30190_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n30935; // (inout - port)
  assign esc_n30201_o  = rx_gb_bus; // (inout - read)
  assign sad = esc_isad_dout;
  assign dad = esc_idad_dout;
  assign cnt_l = esc_icnt_l_dout;
  assign cnt_h_dest_addr_control = esc_icnt_h_dest_addr_control_dout;
  assign cnt_h_source_adr_control = esc_icnt_h_source_adr_control_dout;
  assign cnt_h_dma_repeat = esc_icnt_h_dma_repeat_dout;
  assign cnt_h_dma_transfer_type = esc_icnt_h_dma_transfer_type_dout;
  assign cnt_h_dma_start_timing = esc_icnt_h_dma_start_timing_dout;
  assign cnt_h_irq_on = esc_icnt_h_irq_on_dout;
  assign cnt_h_dma_enable = esc_icnt_h_dma_enable_dout;
  assign enable = n30951;
  assign running = n30952;
  assign waiting = n30953;
  assign first = n30954;
  assign dmaon = n30955;
  assign waitticks = n30956;
  assign dest_addr_control = n30957; // (signal)
  assign source_adr_control = n30958; // (signal)
  assign start_timing = n30959; // (signal)
  assign esc_repeat  = n30960; // (signal)
  assign transfer_type_dw = n30961; // (signal)
  assign addr_source = n30962; // (signal)
  assign addr_target = n30963; // (signal)
  assign count = n30964; // (signal)
  assign fullcount = n30965; // (signal)
  assign state = n30966;
  assign savestate_dmamixed_back = n30924; // (signal)
  eprocreg_gba_Barch_0_2ffbc567a2712dc8eeaf03a68a178fefb9806066 isad (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30263),
    .dout(esc_isad_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_ab8bf697046c26c854e4100a8d0bc967e008fdfe idad (
    .clk(clk100),
    .din(32'b00000000000000000000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30267),
    .dout(esc_idad_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_efa0f5577acb6ca78c08c596552097e65a01c5b0 icnt_l (
    .clk(clk100),
    .din(16'b0000000000000000),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30271),
    .dout(esc_icnt_l_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5abf4abccf9b5a83e70c54917fc78168252ec626 icnt_h_dest_addr_control (
    .clk(clk100),
    .din(cnt_h_dest_addr_control),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30275),
    .dout(esc_icnt_h_dest_addr_control_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_898ca4c8f331afe5a7c7ae902c4a9e3fa4b9ad5b icnt_h_source_adr_control (
    .clk(clk100),
    .din(cnt_h_source_adr_control),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30278),
    .dout(esc_icnt_h_source_adr_control_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_882a507af3906b4d1096e9664a255ee464a6febf icnt_h_dma_repeat (
    .clk(clk100),
    .din(cnt_h_dma_repeat),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30281),
    .dout(esc_icnt_h_dma_repeat_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_6f6a726b3f7fb2aa1a40d747dcc453a2cdf7c342 icnt_h_dma_transfer_type (
    .clk(clk100),
    .din(cnt_h_dma_transfer_type),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30284),
    .dout(esc_icnt_h_dma_transfer_type_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_a3488842e6ac50576ba0f2b971221ad4a8292e91 icnt_h_dma_start_timing (
    .clk(clk100),
    .din(cnt_h_dma_start_timing),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30287),
    .dout(esc_icnt_h_dma_start_timing_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_bed296581e02573b2d9bfdb940f34d484a8477ca icnt_h_irq_on (
    .clk(clk100),
    .din(cnt_h_irq_on),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30290),
    .dout(esc_icnt_h_irq_on_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d1f9da6d0bab9bf9f6978a5939699730ccdd3c62 icnt_h_dma_enable (
    .clk(clk100),
    .din(enable),
    .rx_proc_bus(rx_gb_bus), .tx_proc_bus(n30293),
    .dout(esc_icnt_h_dma_enable_dout ),
    .written(cnt_h_dma_enable_written),
    .bena());
  eprocreg_gba_Barch_0_79eed19c81221a7509b3c925e4d30518249a226b isavestate_dmasource (
    .clk(clk100),
    .din(addr_source),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n30297),
    .dout(savestate_dmasource),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_55ad2e8214690ffd38543a150fc01185d542cf6f isavestate_dmatarget (
    .clk(clk100),
    .din(addr_target),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n30300),
    .dout(savestate_dmatarget),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_eade57f1e29ea3df9127781a8db04b52b4db8582 isavestate_dmamixed (
    .clk(clk100),
    .din(savestate_dmamixed_back),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n30303),
    .dout(savestate_dmamixed),
    .written(),
    .bena());
  assign n30307 = {30'b0, waitticks};  // uext
  assign n30309 = $signed(n30307) > $signed(32'b00000000000000000000000000000000);
  assign n30310 = running | n30309;
  assign n30311 = n30310 ? 1'b1 : 1'b0;
  assign n30319 = state == 2'b00;
  assign n30320 = n30319 ? 1'b1 : 1'b0;
  assign n30325 = savestate_dmamixed[16:0]; // extract
  assign n30326 = savestate_dmamixed[17]; // extract
  assign n30327 = savestate_dmamixed[18]; // extract
  assign n30328 = savestate_dmamixed[19]; // extract
  assign n30329 = savestate_dmamixed[20]; // extract
  assign n30330 = savestate_dmamixed[22:21]; // extract
  assign n30332 = savestate_dmamixed[24:23]; // extract
  assign n30334 = savestate_dmamixed[26:25]; // extract
  assign n30336 = savestate_dmamixed[27]; // extract
  assign n30337 = savestate_dmamixed[28]; // extract
  assign n30338 = savestate_dmamixed[30]; // extract
  assign n30339 = ~loading_savestate;
  assign n30340 = n30339 & cnt_h_dma_enable_written;
  assign n30342 = cnt_h_dma_enable == 1'b0;
  assign n30344 = n30386 ? 1'b0 : running;
  assign n30346 = n30342 ? 1'b0 : waiting;
  assign n30348 = n30388 ? 1'b0 : dmaon;
  assign n30350 = enable == 1'b0;
  assign n30352 = cnt_h_dma_enable == 1'b1;
  assign n30353 = n30352 & n30350;
  assign n30360 = sad[26:0]; // extract
  assign n30362 = dad[26:0]; // extract
  assign n30363 = cnt_l[13:0]; // extract
  assign n30365 = n30363 == 14'b00000000000000;
  assign n30366 = cnt_l[13:0]; // extract
  assign n30368 = {3'b000, n30366};
  assign n30370 = n30365 ? 17'b00100000000000000 : n30368;
  assign n30374 = n30353 ? 1'b1 : n30346;
  assign n30375 = n30389 ? cnt_h_dest_addr_control : dest_addr_control;
  assign n30376 = n30390 ? cnt_h_source_adr_control : source_adr_control;
  assign n30377 = n30391 ? cnt_h_dma_start_timing : start_timing;
  assign n30378 = n30392 ? cnt_h_dma_repeat : esc_repeat ;
  assign n30379 = n30393 ? cnt_h_dma_transfer_type : transfer_type_dw;
  assign n30380 = {1'b0, n30360};
  assign n30381 = n30394 ? n30380 : addr_source;
  assign n30382 = {1'b0, n30362};
  assign n30383 = n30395 ? n30382 : addr_target;
  assign n30384 = n30396 ? n30370 : count;
  assign n30385 = n30340 ? cnt_h_dma_enable : enable;
  assign n30386 = n30342 & n30340;
  assign n30387 = n30340 ? n30374 : waiting;
  assign n30388 = n30342 & n30340;
  assign n30389 = n30353 & n30340;
  assign n30390 = n30353 & n30340;
  assign n30391 = n30353 & n30340;
  assign n30392 = n30353 & n30340;
  assign n30393 = n30353 & n30340;
  assign n30394 = n30353 & n30340;
  assign n30395 = n30353 & n30340;
  assign n30396 = n30353 & n30340;
  assign n30398 = enable == 1'b1;
  assign n30399 = {30'b0, start_timing};  // uext
  assign n30401 = n30399 == 32'b00000000000000000000000000000000;
  assign n30402 = {30'b0, start_timing};  // uext
  assign n30404 = n30402 == 32'b00000000000000000000000000000001;
  assign n30405 = vblank_trigger & n30404;
  assign n30406 = n30401 | n30405;
  assign n30407 = {30'b0, start_timing};  // uext
  assign n30409 = n30407 == 32'b00000000000000000000000000000010;
  assign n30410 = hblank_trigger & n30409;
  assign n30411 = n30406 | n30410;
  assign n30412 = {30'b0, start_timing};  // uext
  assign n30414 = n30412 == 32'b00000000000000000000000000000011;
  assign n30415 = sound_dma_req & n30414;
  assign n30416 = n30411 | n30415;
  assign n30417 = {30'b0, start_timing};  // uext
  assign n30419 = n30417 == 32'b00000000000000000000000000000011;
  assign n30420 = videodma_start & n30419;
  assign n30421 = n30416 | n30420;
  assign n30423 = n30431 ? 1'b1 : n30937;
  assign n30425 = n30432 ? 1'b0 : n30387;
  assign n30427 = n30433 ? 1'b1 : first;
  assign n30429 = n30434 ? 2'b11 : waitticks;
  assign n30430 = n30839 ? count : fullcount;
  assign n30431 = n30421 & waiting;
  assign n30432 = n30421 & waiting;
  assign n30433 = n30421 & waiting;
  assign n30434 = n30421 & waiting;
  assign n30435 = n30421 & waiting;
  assign n30436 = {30'b0, start_timing};  // uext
  assign n30438 = n30436 == 32'b00000000000000000000000000000011;
  assign n30439 = videodma_stop & n30438;
  assign n30441 = n30439 ? 1'b0 : n30385;
  assign n30442 = {30'b0, waitticks};  // uext
  assign n30444 = $signed(n30442) > $signed(32'b00000000000000000000000000000000);
  assign n30446 = {6'b0, waitticks};  // uext
  assign n30447 = $unsigned(new_cycles) >= $unsigned(n30446);
  assign n30448 = {30'b0, waitticks};  // uext
  assign n30449 = {23'b0, new_cycles};  // uext
  assign n30450 = {1'b0, n30449};  // uext
  assign n30451 = n30448 - n30450;
  assign n30452 = n30451[1:0];  // trunc
  assign n30454 = n30468 ? 1'b0 : n30423;
  assign n30456 = n30469 ? 1'b1 : n30344;
  assign n30458 = n30470 ? 1'b1 : n30348;
  assign n30460 = n30447 ? 2'b00 : n30452;
  assign n30462 = n30472 ? 2'b00 : state;
  assign n30463 = n30447 & new_cycles_valid;
  assign n30464 = n30447 & new_cycles_valid;
  assign n30465 = n30447 & new_cycles_valid;
  assign n30466 = n30471 ? n30460 : n30429;
  assign n30467 = n30447 & new_cycles_valid;
  assign n30468 = n30463 & n30444;
  assign n30469 = n30464 & n30444;
  assign n30470 = n30465 & n30444;
  assign n30471 = new_cycles_valid & n30444;
  assign n30472 = n30467 & n30444;
  assign n30473 = ~lowprio_pending;
  assign n30476 = n30473 ? 1'b1 : 1'b0;
  assign n30478 = allow_on ? n30476 : 1'b0;
  assign n30480 = allow_on ? 2'b01 : n30462;
  assign n30482 = state == 2'b00;
  assign n30483 = ~n30942;
  assign n30484 = n30483 & allow_on;
  assign n30485 = addr_source[27:2]; // extract
  assign n30487 = {n30485, 2'b00};
  assign n30488 = addr_source[27:1]; // extract
  assign n30490 = {n30488, 1'b0};
  assign n30491 = transfer_type_dw ? n30487 : n30490;
  assign n30494 = transfer_type_dw ? 2'b10 : 2'b01;
  assign n30496 = count - 17'b00000000000000001;
  assign n30497 = addr_source[27:24]; // extract
  assign n30498 = addr_source[27]; // extract
  assign n30499 = ~n30498;
  assign n30500 = addr_target[27]; // extract
  assign n30501 = n30500 & n30499;
  assign n30504 = n30501 ? 1'b1 : 1'b0;
  assign n30507 = n30484 ? 1'b1 : 1'b0;
  assign n30509 = n30484 ? first : 1'b0;
  assign n30511 = n30484 ? transfer_type_dw : 1'b0;
  assign n30513 = n30484 ? n30504 : 1'b0;
  assign n30515 = n30484 ? n30497 : 4'b0000;
  assign n30516 = n30484 ? n30491 : n30946;
  assign n30518 = n30484 ? 1'b1 : n30947;
  assign n30521 = n30484 ? 1'b1 : 1'b0;
  assign n30522 = n30484 ? n30494 : n30949;
  assign n30524 = n30484 ? 1'b0 : n30427;
  assign n30525 = n30484 ? n30496 : n30384;
  assign n30527 = n30484 ? 2'b10 : n30462;
  assign n30529 = state == 2'b01;
  assign n30530 = addr_target[27:2]; // extract
  assign n30532 = {n30530, 2'b00};
  assign n30533 = addr_target[27:1]; // extract
  assign n30535 = {n30533, 1'b0};
  assign n30536 = transfer_type_dw ? n30532 : n30535;
  assign n30538 = $unsigned(addr_source) >= $unsigned(28'b0010000000000000000000000000);
  assign n30539 = ~dma_bus_unread;
  assign n30540 = n30539 & n30538;
  assign n30541 = dma_bus_din[15:0]; // extract
  assign n30542 = dma_bus_din[15:0]; // extract
  assign n30543 = {n30541, n30542};
  assign n30544 = transfer_type_dw ? dma_bus_din : n30543;
  assign n30545 = n30646 ? n30544 : n30944;
  assign n30548 = n30540 ? 1'b1 : 1'b0;
  assign n30549 = n30540 ? dma_bus_din : last_dma_in;
  assign n30550 = {30'b0, source_adr_control};  // uext
  assign n30552 = n30550 == 32'b00000000000000000000000000000000;
  assign n30553 = {30'b0, source_adr_control};  // uext
  assign n30555 = n30553 == 32'b00000000000000000000000000000011;
  assign n30556 = n30552 | n30555;
  assign n30558 = $unsigned(addr_source) >= $unsigned(28'b1000000000000000000000000000);
  assign n30560 = $unsigned(addr_source) < $unsigned(28'b1110000000000000000000000000);
  assign n30561 = n30560 & n30558;
  assign n30562 = n30556 | n30561;
  assign n30564 = addr_source + 28'b0000000000000000000000000100;
  assign n30565 = {30'b0, source_adr_control};  // uext
  assign n30567 = n30565 == 32'b00000000000000000000000000000001;
  assign n30569 = addr_source - 28'b0000000000000000000000000100;
  assign n30570 = n30567 ? n30569 : n30381;
  assign n30571 = n30562 ? n30564 : n30570;
  assign n30572 = {30'b0, dest_addr_control};  // uext
  assign n30574 = n30572 == 32'b00000000000000000000000000000000;
  assign n30575 = {30'b0, dest_addr_control};  // uext
  assign n30577 = n30575 == 32'b00000000000000000000000000000011;
  assign n30578 = {30'b0, start_timing};  // uext
  assign n30580 = n30578 != 32'b00000000000000000000000000000011;
  assign n30581 = n30580 & n30577;
  assign n30582 = n30574 | n30581;
  assign n30584 = addr_target + 28'b0000000000000000000000000100;
  assign n30585 = {30'b0, dest_addr_control};  // uext
  assign n30587 = n30585 == 32'b00000000000000000000000000000001;
  assign n30589 = addr_target - 28'b0000000000000000000000000100;
  assign n30590 = n30587 ? n30589 : n30383;
  assign n30591 = n30582 ? n30584 : n30590;
  assign n30592 = {30'b0, source_adr_control};  // uext
  assign n30594 = n30592 == 32'b00000000000000000000000000000000;
  assign n30595 = {30'b0, source_adr_control};  // uext
  assign n30597 = n30595 == 32'b00000000000000000000000000000011;
  assign n30598 = n30594 | n30597;
  assign n30600 = $unsigned(addr_source) >= $unsigned(28'b1000000000000000000000000000);
  assign n30602 = $unsigned(addr_source) < $unsigned(28'b1110000000000000000000000000);
  assign n30603 = n30602 & n30600;
  assign n30604 = n30598 | n30603;
  assign n30606 = addr_source + 28'b0000000000000000000000000010;
  assign n30607 = {30'b0, source_adr_control};  // uext
  assign n30609 = n30607 == 32'b00000000000000000000000000000001;
  assign n30611 = addr_source - 28'b0000000000000000000000000010;
  assign n30612 = n30609 ? n30611 : n30381;
  assign n30613 = n30604 ? n30606 : n30612;
  assign n30614 = {30'b0, dest_addr_control};  // uext
  assign n30616 = n30614 == 32'b00000000000000000000000000000000;
  assign n30617 = {30'b0, dest_addr_control};  // uext
  assign n30619 = n30617 == 32'b00000000000000000000000000000011;
  assign n30620 = {30'b0, start_timing};  // uext
  assign n30622 = n30620 != 32'b00000000000000000000000000000011;
  assign n30623 = n30622 & n30619;
  assign n30624 = n30616 | n30623;
  assign n30626 = addr_target + 28'b0000000000000000000000000010;
  assign n30627 = {30'b0, dest_addr_control};  // uext
  assign n30629 = n30627 == 32'b00000000000000000000000000000001;
  assign n30631 = addr_target - 28'b0000000000000000000000000010;
  assign n30632 = n30629 ? n30631 : n30383;
  assign n30633 = n30624 ? n30626 : n30632;
  assign n30634 = transfer_type_dw ? n30571 : n30613;
  assign n30635 = transfer_type_dw ? n30591 : n30633;
  assign n30636 = addr_target[27:24]; // extract
  assign n30639 = dma_bus_done ? 1'b1 : 1'b0;
  assign n30641 = dma_bus_done ? first : 1'b0;
  assign n30643 = dma_bus_done ? transfer_type_dw : 1'b0;
  assign n30645 = dma_bus_done ? n30636 : 4'b0000;
  assign n30646 = n30540 & dma_bus_done;
  assign n30648 = dma_bus_done ? n30548 : 1'b0;
  assign n30649 = dma_bus_done ? n30536 : n30946;
  assign n30651 = dma_bus_done ? 1'b0 : n30947;
  assign n30654 = dma_bus_done ? 1'b1 : 1'b0;
  assign n30655 = dma_bus_done ? n30549 : n30950;
  assign n30656 = dma_bus_done ? n30634 : n30381;
  assign n30657 = dma_bus_done ? n30635 : n30383;
  assign n30659 = dma_bus_done ? 2'b11 : n30462;
  assign n30661 = state == 2'b10;
  assign n30663 = count == 17'b00000000000000000;
  assign n30664 = {30'b0, start_timing};  // uext
  assign n30666 = n30664 != 32'b00000000000000000000000000000000;
  assign n30667 = n30666 & esc_repeat ;
  assign n30671 = cnt_l[13:0]; // extract
  assign n30673 = n30671 == 14'b00000000000000;
  assign n30674 = cnt_l[13:0]; // extract
  assign n30676 = {3'b000, n30674};
  assign n30678 = n30673 ? 17'b00100000000000000 : n30676;
  assign n30679 = {30'b0, dest_addr_control};  // uext
  assign n30681 = n30679 == 32'b00000000000000000000000000000011;
  assign n30684 = dad[26:0]; // extract
  assign n30685 = {1'b0, n30684};
  assign n30686 = n30713 ? n30685 : n30383;
  assign n30688 = n30667 ? n30441 : 1'b0;
  assign n30690 = n30711 ? 1'b1 : n30425;
  assign n30691 = n30681 & n30667;
  assign n30692 = n30714 ? n30678 : n30384;
  assign n30694 = n30663 ? cnt_h_irq_on : 1'b0;
  assign n30695 = n30709 ? n30688 : n30441;
  assign n30697 = n30710 ? 1'b0 : n30456;
  assign n30698 = n30667 & n30663;
  assign n30700 = n30712 ? 1'b0 : n30458;
  assign n30701 = n30691 & n30663;
  assign n30702 = n30667 & n30663;
  assign n30705 = n30663 ? 2'b00 : 2'b01;
  assign n30708 = dma_bus_done ? n30694 : 1'b0;
  assign n30709 = n30663 & dma_bus_done;
  assign n30710 = n30663 & dma_bus_done;
  assign n30711 = n30698 & dma_bus_done;
  assign n30712 = n30663 & dma_bus_done;
  assign n30713 = n30701 & dma_bus_done;
  assign n30714 = n30702 & dma_bus_done;
  assign n30715 = dma_bus_done ? n30705 : n30462;
  assign n30717 = state == 2'b11;
  assign n30718 = {n30717, n30661, n30529, n30482};
  always @*
    case (n30718)
      4'b1000: n30721 = n30708;
      4'b0100: n30721 = 1'b0;
      4'b0010: n30721 = 1'b0;
      4'b0001: n30721 = 1'b0;
      default: n30721 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30724 = 1'b0;
      4'b0100: n30724 = n30639;
      4'b0010: n30724 = n30507;
      4'b0001: n30724 = 1'b0;
      default: n30724 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30727 = 1'b0;
      4'b0100: n30727 = n30641;
      4'b0010: n30727 = n30509;
      4'b0001: n30727 = 1'b0;
      default: n30727 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30730 = 1'b0;
      4'b0100: n30730 = n30643;
      4'b0010: n30730 = n30511;
      4'b0001: n30730 = 1'b0;
      default: n30730 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30733 = 1'b0;
      4'b0100: n30733 = 1'b0;
      4'b0010: n30733 = n30513;
      4'b0001: n30733 = 1'b0;
      default: n30733 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30736 = 1'b0;
      4'b0100: n30736 = 1'b0;
      4'b0010: n30736 = 1'b0;
      4'b0001: n30736 = n30478;
      default: n30736 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30739 = 4'b0000;
      4'b0100: n30739 = n30645;
      4'b0010: n30739 = n30515;
      4'b0001: n30739 = 4'b0000;
      default: n30739 = 4'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30741 = n30944;
      4'b0100: n30741 = n30545;
      4'b0010: n30741 = n30944;
      4'b0001: n30741 = n30944;
      default: n30741 = 32'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30744 = 1'b0;
      4'b0100: n30744 = n30648;
      4'b0010: n30744 = 1'b0;
      4'b0001: n30744 = 1'b0;
      default: n30744 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30746 = n30946;
      4'b0100: n30746 = n30649;
      4'b0010: n30746 = n30516;
      4'b0001: n30746 = n30946;
      default: n30746 = 28'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30748 = n30947;
      4'b0100: n30748 = n30651;
      4'b0010: n30748 = n30518;
      4'b0001: n30748 = n30947;
      default: n30748 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30751 = 1'b0;
      4'b0100: n30751 = n30654;
      4'b0010: n30751 = n30521;
      4'b0001: n30751 = 1'b0;
      default: n30751 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30753 = n30949;
      4'b0100: n30753 = n30949;
      4'b0010: n30753 = n30522;
      4'b0001: n30753 = n30949;
      default: n30753 = 2'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30755 = n30950;
      4'b0100: n30755 = n30655;
      4'b0010: n30755 = n30950;
      4'b0001: n30755 = n30950;
      default: n30755 = 32'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30757 = n30695;
      4'b0100: n30757 = n30441;
      4'b0010: n30757 = n30441;
      4'b0001: n30757 = n30441;
      default: n30757 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30759 = n30697;
      4'b0100: n30759 = n30456;
      4'b0010: n30759 = n30456;
      4'b0001: n30759 = n30456;
      default: n30759 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30761 = n30690;
      4'b0100: n30761 = n30425;
      4'b0010: n30761 = n30425;
      4'b0001: n30761 = n30425;
      default: n30761 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30763 = n30427;
      4'b0100: n30763 = n30427;
      4'b0010: n30763 = n30524;
      4'b0001: n30763 = n30427;
      default: n30763 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30765 = n30700;
      4'b0100: n30765 = n30458;
      4'b0010: n30765 = n30458;
      4'b0001: n30765 = n30458;
      default: n30765 = 1'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30767 = n30381;
      4'b0100: n30767 = n30656;
      4'b0010: n30767 = n30381;
      4'b0001: n30767 = n30381;
      default: n30767 = 28'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30769 = n30686;
      4'b0100: n30769 = n30657;
      4'b0010: n30769 = n30383;
      4'b0001: n30769 = n30383;
      default: n30769 = 28'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30771 = n30692;
      4'b0100: n30771 = n30384;
      4'b0010: n30771 = n30525;
      4'b0001: n30771 = n30384;
      default: n30771 = 17'bX;
    endcase
  always @*
    case (n30718)
      4'b1000: n30773 = n30715;
      4'b0100: n30773 = n30659;
      4'b0010: n30773 = n30527;
      4'b0001: n30773 = n30480;
      default: n30773 = 2'bX;
    endcase
  assign n30775 = running ? n30721 : 1'b0;
  assign n30777 = running ? n30724 : 1'b0;
  assign n30779 = running ? n30727 : 1'b0;
  assign n30781 = running ? n30730 : 1'b0;
  assign n30783 = running ? n30733 : 1'b0;
  assign n30785 = running ? n30736 : 1'b0;
  assign n30787 = running ? n30739 : 4'b0000;
  assign n30788 = n30821 ? n30741 : n30944;
  assign n30790 = running ? n30744 : 1'b0;
  assign n30791 = n30824 ? n30746 : n30946;
  assign n30792 = n30825 ? n30748 : n30947;
  assign n30794 = running ? n30751 : 1'b0;
  assign n30795 = n30828 ? n30753 : n30949;
  assign n30796 = n30829 ? n30755 : n30950;
  assign n30797 = running ? n30757 : n30441;
  assign n30798 = running ? n30759 : n30456;
  assign n30799 = running ? n30761 : n30425;
  assign n30800 = running ? n30763 : n30427;
  assign n30801 = running ? n30765 : n30458;
  assign n30802 = n30836 ? n30767 : n30381;
  assign n30803 = n30837 ? n30769 : n30383;
  assign n30804 = n30838 ? n30771 : n30384;
  assign n30805 = running ? n30773 : n30462;
  assign n30807 = n30398 ? n30775 : 1'b0;
  assign n30808 = n30398 ? n30454 : n30937;
  assign n30810 = n30398 ? n30777 : 1'b0;
  assign n30812 = n30398 ? n30779 : 1'b0;
  assign n30814 = n30398 ? n30781 : 1'b0;
  assign n30816 = n30398 ? n30783 : 1'b0;
  assign n30818 = n30398 ? n30785 : 1'b0;
  assign n30820 = n30398 ? n30787 : 4'b0000;
  assign n30821 = running & n30398;
  assign n30823 = n30398 ? n30790 : 1'b0;
  assign n30824 = running & n30398;
  assign n30825 = running & n30398;
  assign n30827 = n30398 ? n30794 : 1'b0;
  assign n30828 = running & n30398;
  assign n30829 = running & n30398;
  assign n30830 = n30398 ? n30797 : n30385;
  assign n30831 = n30398 ? n30798 : n30344;
  assign n30832 = n30398 ? n30799 : n30387;
  assign n30833 = n30398 ? n30800 : first;
  assign n30834 = n30398 ? n30801 : n30348;
  assign n30835 = n30398 ? n30466 : waitticks;
  assign n30836 = running & n30398;
  assign n30837 = running & n30398;
  assign n30838 = running & n30398;
  assign n30839 = n30435 & n30398;
  assign n30840 = n30398 ? n30805 : state;
  assign n30842 = reset ? 1'b0 : n30807;
  assign n30844 = reset ? n30937 : n30808;
  assign n30846 = reset ? 1'b0 : n30810;
  assign n30849 = reset ? 1'b0 : n30812;
  assign n30852 = reset ? 1'b0 : n30814;
  assign n30855 = reset ? 1'b0 : n30816;
  assign n30858 = reset ? 1'b0 : n30818;
  assign n30861 = reset ? 4'b0000 : n30820;
  assign n30863 = reset ? n30944 : n30788;
  assign n30865 = reset ? 1'b0 : n30823;
  assign n30867 = reset ? n30946 : n30791;
  assign n30868 = reset ? n30947 : n30792;
  assign n30870 = reset ? 1'b0 : n30827;
  assign n30872 = reset ? n30949 : n30795;
  assign n30873 = reset ? n30950 : n30796;
  assign n30874 = reset ? n30326 : n30830;
  assign n30875 = reset ? n30327 : n30831;
  assign n30876 = reset ? n30328 : n30832;
  assign n30877 = reset ? n30329 : n30833;
  assign n30878 = reset ? n30338 : n30834;
  assign n30880 = reset ? 2'b00 : n30835;
  assign n30881 = reset ? n30330 : n30375;
  assign n30882 = reset ? n30332 : n30376;
  assign n30883 = reset ? n30334 : n30377;
  assign n30884 = reset ? n30336 : n30378;
  assign n30885 = reset ? n30337 : n30379;
  assign n30886 = reset ? savestate_dmasource : n30802;
  assign n30887 = reset ? savestate_dmatarget : n30803;
  assign n30888 = reset ? n30325 : n30804;
  assign n30889 = reset ? fullcount : n30430;
  assign n30891 = reset ? 2'b00 : n30840;
  assign n30924 = {dmaon, 1'b0, transfer_type_dw, esc_repeat , start_timing, source_adr_control, dest_addr_control, first, waiting, n30311, enable, count};
  assign n30925 = n30297 | n30300;
  assign n30926 = n30925 | n30303;
  assign n30927 = n30263 | n30267;
  assign n30928 = n30927 | n30271;
  assign n30929 = n30928 | n30275;
  assign n30930 = n30929 | n30278;
  assign n30931 = n30930 | n30281;
  assign n30932 = n30931 | n30284;
  assign n30933 = n30932 | n30287;
  assign n30934 = n30933 | n30290;
  assign n30935 = n30934 | n30293;
  always @(posedge clk100)
    n30936 <= n30842;
  initial
    n30936 = 1'b0;
  always @(posedge clk100)
    n30937 <= n30844;
  initial
    n30937 = 1'b0;
  always @(posedge clk100)
    n30938 <= n30846;
  initial
    n30938 = 1'b0;
  always @(posedge clk100)
    n30939 <= n30849;
  initial
    n30939 = 1'b0;
  always @(posedge clk100)
    n30940 <= n30852;
  initial
    n30940 = 1'b0;
  always @(posedge clk100)
    n30941 <= n30855;
  initial
    n30941 = 1'b0;
  always @(posedge clk100)
    n30942 <= n30858;
  initial
    n30942 = 1'b0;
  always @(posedge clk100)
    n30943 <= n30861;
  initial
    n30943 = 4'b0000;
  always @(posedge clk100)
    n30944 <= n30863;
  initial
    n30944 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n30945 <= n30865;
  initial
    n30945 = 1'b0;
  always @(posedge clk100)
    n30946 <= n30867;
  initial
    n30946 = 28'b0000000000000000000000000000;
  always @(posedge clk100)
    n30947 <= n30868;
  initial
    n30947 = 1'b0;
  always @(posedge clk100)
    n30948 <= n30870;
  initial
    n30948 = 1'b0;
  always @(posedge clk100)
    n30949 <= n30872;
  initial
    n30949 = 2'b00;
  always @(posedge clk100)
    n30950 <= n30873;
  initial
    n30950 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n30951 <= n30874;
  initial
    n30951 = 1'b0;
  always @(posedge clk100)
    n30952 <= n30875;
  initial
    n30952 = 1'b0;
  always @(posedge clk100)
    n30953 <= n30876;
  initial
    n30953 = 1'b0;
  always @(posedge clk100)
    n30954 <= n30877;
  initial
    n30954 = 1'b0;
  always @(posedge clk100)
    n30955 <= n30878;
  initial
    n30955 = 1'b0;
  always @(posedge clk100)
    n30956 <= n30880;
  initial
    n30956 = 2'b00;
  always @(posedge clk100)
    n30957 <= n30881;
  always @(posedge clk100)
    n30958 <= n30882;
  always @(posedge clk100)
    n30959 <= n30883;
  always @(posedge clk100)
    n30960 <= n30884;
  always @(posedge clk100)
    n30961 <= n30885;
  always @(posedge clk100)
    n30962 <= n30886;
  always @(posedge clk100)
    n30963 <= n30887;
  always @(posedge clk100)
    n30964 <= n30888;
  always @(posedge clk100)
    n30965 <= n30889;
  always @(posedge clk100)
    n30966 <= n30891;
  initial
    n30966 = 2'b00;
  initial n30957 = 0;
  initial n30958 = 0;
  initial n30959 = 0;
  initial n30960 = 0;
  initial n30961 = 0;
  initial n30962 = 0;
  initial n30963 = 0;
  initial n30964 = 0;
  initial n30965 = 0;
endmodule
