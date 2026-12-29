`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_dma_Barch
  (input  clk100,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   input  loading_savestate,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   input  [7:0] new_cycles,
   input  new_cycles_valid,
   output [3:0] irp_dma,
   output [31:0] lastread_dma,
   output dma_on,
   input  cpu_bus_idle,
   input  do_step,
   output dma_soon,
   input  [1:0] sound_dma_req,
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
   output [27:0] dma_bus_adr,
   output dma_bus_rnw,
   output dma_bus_ena,
   output [1:0] dma_bus_acc,
   output [31:0] dma_bus_dout,
   input  [31:0] dma_bus_din,
   input  dma_bus_done,
   input  dma_bus_unread,
   output [31:0] debug_dma);
  wire [101:0] esc_n7456_o ;
  wire [31:0] n7457;
  wire [31:0] n7458;
  wire [27:0] n7459;
  wire n7460;
  wire n7461;
  wire n7462;
  wire [1:0] n7463;
  wire [3:0] n7464;
  wire n7465;
  wire [101:0] esc_n7467_o ;
  wire [31:0] n7468;
  wire [31:0] n7469;
  wire [27:0] n7470;
  wire n7471;
  wire n7472;
  wire n7473;
  wire [1:0] n7474;
  wire [3:0] n7475;
  wire n7476;
  wire [127:0] array_dout;
  wire [111:0] array_adr;
  wire [7:0] array_acc;
  wire [3:0] array_rnw;
  wire [3:0] array_ena;
  wire [3:0] array_done;
  wire [3:0] single_new_cycles;
  wire [3:0] single_first_cycles;
  wire [3:0] single_dword_cycles;
  wire [3:0] single_dword_torom;
  wire [3:0] single_init_cycles;
  wire [15:0] single_cycles_adrup;
  wire [3:0] single_dma_on;
  wire [3:0] single_allow_on;
  wire [3:0] single_soon;
  wire [2:0] lowprio_pending;
  wire [1:0] dma_switch;
  wire dma_idle;
  wire [31:0] last_dma_value;
  wire [31:0] last_dma0;
  wire [31:0] last_dma1;
  wire [31:0] last_dma2;
  wire [31:0] last_dma3;
  wire last_dma_valid0;
  wire last_dma_valid1;
  wire last_dma_valid2;
  wire last_dma_valid3;
  wire [3:0] single_is_idle;
  wire esc_igba_dma_module0_irp_dma ;
  wire esc_igba_dma_module0_dma_on ;
  wire esc_igba_dma_module0_dma_soon ;
  wire esc_igba_dma_module0_dma_new_cycles ;
  wire esc_igba_dma_module0_dma_first_cycles ;
  wire esc_igba_dma_module0_dma_dword_cycles ;
  wire esc_igba_dma_module0_dma_torom ;
  wire esc_igba_dma_module0_dma_init_cycles ;
  wire [3:0] esc_igba_dma_module0_dma_cycles_adrup ;
  wire [16:0] esc_igba_dma_module0_dma_eepromcount ;
  wire [27:0] esc_igba_dma_module0_dma_bus_adr ;
  wire esc_igba_dma_module0_dma_bus_rnw ;
  wire esc_igba_dma_module0_dma_bus_ena ;
  wire [1:0] esc_igba_dma_module0_dma_bus_acc ;
  wire [31:0] esc_igba_dma_module0_dma_bus_dout ;
  wire esc_igba_dma_module0_is_idle ;
  wire [101:0] n7503;
  wire [101:0] n7505;
  wire n7509;
  wire n7511;
  localparam n7512 = 1'b0;
  localparam n7513 = 1'b0;
  localparam n7514 = 1'b0;
  wire n7528;
  wire esc_igba_dma_module1_irp_dma ;
  wire esc_igba_dma_module1_dma_on ;
  wire esc_igba_dma_module1_dma_soon ;
  wire esc_igba_dma_module1_dma_new_cycles ;
  wire esc_igba_dma_module1_dma_first_cycles ;
  wire esc_igba_dma_module1_dma_dword_cycles ;
  wire esc_igba_dma_module1_dma_torom ;
  wire esc_igba_dma_module1_dma_init_cycles ;
  wire [3:0] esc_igba_dma_module1_dma_cycles_adrup ;
  wire [16:0] esc_igba_dma_module1_dma_eepromcount ;
  wire [27:0] esc_igba_dma_module1_dma_bus_adr ;
  wire esc_igba_dma_module1_dma_bus_rnw ;
  wire esc_igba_dma_module1_dma_bus_ena ;
  wire [1:0] esc_igba_dma_module1_dma_bus_acc ;
  wire [31:0] esc_igba_dma_module1_dma_bus_dout ;
  wire esc_igba_dma_module1_is_idle ;
  wire [101:0] n7530;
  wire [101:0] n7532;
  wire n7536;
  wire n7538;
  wire n7539;
  localparam n7540 = 1'b0;
  localparam n7541 = 1'b0;
  wire n7555;
  wire esc_igba_dma_module2_irp_dma ;
  wire esc_igba_dma_module2_dma_on ;
  wire esc_igba_dma_module2_dma_soon ;
  wire esc_igba_dma_module2_dma_new_cycles ;
  wire esc_igba_dma_module2_dma_first_cycles ;
  wire esc_igba_dma_module2_dma_dword_cycles ;
  wire esc_igba_dma_module2_dma_torom ;
  wire esc_igba_dma_module2_dma_init_cycles ;
  wire [3:0] esc_igba_dma_module2_dma_cycles_adrup ;
  wire [16:0] esc_igba_dma_module2_dma_eepromcount ;
  wire [27:0] esc_igba_dma_module2_dma_bus_adr ;
  wire esc_igba_dma_module2_dma_bus_rnw ;
  wire esc_igba_dma_module2_dma_bus_ena ;
  wire [1:0] esc_igba_dma_module2_dma_bus_acc ;
  wire [31:0] esc_igba_dma_module2_dma_bus_dout ;
  wire esc_igba_dma_module2_is_idle ;
  wire [101:0] n7557;
  wire [101:0] n7559;
  wire n7563;
  wire n7565;
  wire n7566;
  localparam n7567 = 1'b0;
  localparam n7568 = 1'b0;
  wire n7582;
  wire esc_igba_dma_module3_irp_dma ;
  wire esc_igba_dma_module3_dma_on ;
  wire esc_igba_dma_module3_dma_soon ;
  wire esc_igba_dma_module3_dma_new_cycles ;
  wire esc_igba_dma_module3_dma_first_cycles ;
  wire esc_igba_dma_module3_dma_dword_cycles ;
  wire esc_igba_dma_module3_dma_torom ;
  wire esc_igba_dma_module3_dma_init_cycles ;
  wire [3:0] esc_igba_dma_module3_dma_cycles_adrup ;
  wire [16:0] esc_igba_dma_module3_dma_eepromcount ;
  wire [27:0] esc_igba_dma_module3_dma_bus_adr ;
  wire esc_igba_dma_module3_dma_bus_rnw ;
  wire esc_igba_dma_module3_dma_bus_ena ;
  wire [1:0] esc_igba_dma_module3_dma_bus_acc ;
  wire [31:0] esc_igba_dma_module3_dma_bus_dout ;
  wire esc_igba_dma_module3_is_idle ;
  wire [101:0] n7584;
  wire [101:0] n7586;
  wire n7590;
  localparam n7592 = 1'b0;
  localparam n7593 = 1'b0;
  wire n7608;
  wire [31:0] n7610;
  wire [31:0] n7611;
  wire n7613;
  wire [31:0] n7614;
  wire [31:0] n7615;
  wire [31:0] n7616;
  wire n7618;
  wire [31:0] n7619;
  wire [31:0] n7620;
  wire [31:0] n7621;
  wire n7623;
  wire [31:0] n7624;
  wire [31:0] n7625;
  wire [27:0] n7626;
  wire [31:0] n7627;
  wire n7629;
  wire [27:0] n7630;
  wire [27:0] n7631;
  wire [31:0] n7632;
  wire n7634;
  wire [27:0] n7635;
  wire [27:0] n7636;
  wire [31:0] n7637;
  wire n7639;
  wire [27:0] n7640;
  wire [27:0] n7641;
  wire [1:0] n7642;
  wire [31:0] n7643;
  wire n7645;
  wire [1:0] n7646;
  wire [1:0] n7647;
  wire [31:0] n7648;
  wire n7650;
  wire [1:0] n7651;
  wire [1:0] n7652;
  wire [31:0] n7653;
  wire n7655;
  wire [1:0] n7656;
  wire [1:0] n7657;
  wire n7658;
  wire [31:0] n7659;
  wire n7661;
  wire n7662;
  wire n7663;
  wire [31:0] n7664;
  wire n7666;
  wire n7667;
  wire n7668;
  wire [31:0] n7669;
  wire n7671;
  wire n7672;
  wire n7673;
  wire n7674;
  wire [31:0] n7675;
  wire n7677;
  wire n7678;
  wire n7679;
  wire [31:0] n7680;
  wire n7682;
  wire n7683;
  wire n7684;
  wire [31:0] n7685;
  wire n7687;
  wire n7688;
  wire n7689;
  wire [31:0] n7690;
  wire n7692;
  wire n7693;
  wire [31:0] n7695;
  wire n7697;
  wire n7698;
  wire [31:0] n7700;
  wire n7702;
  wire n7703;
  wire [31:0] n7705;
  wire n7707;
  wire n7708;
  wire n7711;
  wire n7712;
  wire n7713;
  wire [31:0] n7714;
  wire n7716;
  wire n7717;
  wire n7718;
  wire n7721;
  wire n7722;
  wire n7723;
  wire [31:0] n7724;
  wire n7726;
  wire n7727;
  wire n7728;
  wire n7731;
  wire n7732;
  wire n7733;
  wire [31:0] n7734;
  wire n7736;
  wire n7737;
  wire n7738;
  wire n7741;
  wire n7742;
  wire n7743;
  wire [31:0] n7744;
  wire n7746;
  wire n7747;
  wire n7748;
  wire n7750;
  wire n7751;
  wire n7752;
  wire n7753;
  wire n7754;
  wire n7755;
  wire n7756;
  wire n7757;
  wire n7758;
  wire n7759;
  wire n7760;
  wire n7761;
  wire n7762;
  wire n7763;
  wire n7764;
  wire n7765;
  wire n7766;
  wire n7767;
  wire n7768;
  wire n7769;
  wire n7770;
  wire n7771;
  wire n7772;
  wire n7773;
  wire n7774;
  wire n7775;
  wire n7776;
  wire n7777;
  wire n7778;
  wire n7779;
  wire n7780;
  wire n7781;
  wire n7782;
  wire n7783;
  wire n7784;
  wire n7785;
  wire n7786;
  wire n7787;
  wire n7788;
  wire n7789;
  wire n7790;
  wire n7791;
  wire n7792;
  wire n7793;
  wire [3:0] n7794;
  wire [3:0] n7795;
  wire [3:0] n7796;
  wire [3:0] n7797;
  wire [3:0] n7798;
  wire [3:0] n7799;
  wire [3:0] n7800;
  wire n7801;
  wire n7802;
  wire n7803;
  wire n7804;
  wire n7805;
  wire n7806;
  wire n7807;
  wire n7808;
  wire n7809;
  wire n7810;
  wire n7811;
  wire n7812;
  wire n7813;
  wire n7814;
  wire [31:0] n7818;
  wire [31:0] n7819;
  wire [31:0] n7820;
  wire [31:0] n7821;
  wire n7822;
  wire n7823;
  wire n7824;
  wire n7825;
  wire [1:0] n7827;
  wire n7829;
  wire [1:0] n7831;
  wire n7833;
  wire [1:0] n7835;
  wire n7837;
  wire [1:0] n7839;
  wire n7841;
  wire n7842;
  wire n7843;
  wire n7845;
  wire [1:0] n7846;
  wire n7847;
  wire [1:0] n7849;
  wire n7851;
  wire n7857;
  wire n7858;
  wire n7859;
  wire n7860;
  wire n7862;
  wire n7863;
  wire n7864;
  wire n7865;
  wire n7866;
  wire n7867;
  wire n7868;
  wire n7869;
  wire [127:0] n7871;
  wire [111:0] n7872;
  wire [7:0] n7873;
  wire [3:0] n7874;
  wire [3:0] n7875;
  wire [3:0] n7876;
  wire [3:0] n7877;
  wire [3:0] n7878;
  wire [3:0] n7879;
  wire [3:0] n7880;
  wire [3:0] n7881;
  wire [15:0] n7882;
  wire [3:0] n7883;
  wire [3:0] n7884;
  wire [3:0] n7885;
  wire [2:0] n7886;
  wire [3:0] n7887;
  wire [101:0] n7888;
  wire [101:0] n7889;
  wire [101:0] n7890;
  wire [101:0] n7891;
  wire [101:0] n7892;
  wire [101:0] n7893;
  wire [3:0] n7894;
  wire [31:0] n7895;
  reg [1:0] n7896;
  reg n7897;
  reg [31:0] n7898;
  assign irp_dma = n7894; //(module output)
  assign lastread_dma = last_dma_value; //(module output)
  assign dma_on = n7807; //(module output)
  assign dma_soon = n7814; //(module output)
  assign dma_new_cycles = n7765; //(module output)
  assign dma_first_cycles = n7772; //(module output)
  assign dma_dword_cycles = n7779; //(module output)
  assign dma_torom = n7786; //(module output)
  assign dma_init_cycles = n7793; //(module output)
  assign dma_cycles_adrup = n7800; //(module output)
  assign dma_eepromcount = esc_igba_dma_module3_dma_eepromcount ; //(module output)
  assign dma_bus_adr = n7630; //(module output)
  assign dma_bus_rnw = n7662; //(module output)
  assign dma_bus_ena = n7678; //(module output)
  assign dma_bus_acc = n7646; //(module output)
  assign dma_bus_dout = n7614; //(module output)
  assign debug_dma = n7895; //(module output)
  assign tx_savestate_bus = n7890; // (inout - port)
  assign esc_n7456_o  = rx_savestate_bus; // (inout - read)
  assign tx_gb_bus = n7893; // (inout - port)
  assign esc_n7467_o  = rx_gb_bus; // (inout - read)
  assign array_dout = n7871; // (signal)
  assign array_adr = n7872; // (signal)
  assign array_acc = n7873; // (signal)
  assign array_rnw = n7874; // (signal)
  assign array_ena = n7875; // (signal)
  assign array_done = n7876; // (signal)
  assign single_new_cycles = n7877; // (signal)
  assign single_first_cycles = n7878; // (signal)
  assign single_dword_cycles = n7879; // (signal)
  assign single_dword_torom = n7880; // (signal)
  assign single_init_cycles = n7881; // (signal)
  assign single_cycles_adrup = n7882; // (signal)
  assign single_dma_on = n7883; // (signal)
  assign single_allow_on = n7884; // (signal)
  assign single_soon = n7885; // (signal)
  assign lowprio_pending = n7886; // (signal)
  assign dma_switch = n7896;
  assign dma_idle = n7897;
  assign last_dma_value = n7898;
  assign single_is_idle = n7887; // (signal)
  gba_dma_module_Barch_0_b133873af28d93d929744466c8fe163c1a87d694 igba_dma_module0 (
    .clk100(clk100),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .allow_on(n7509),
    .lowprio_pending(n7511),
    .sound_dma_req(1'b0),
    .hblank_trigger(hblank_trigger),
    .vblank_trigger(vblank_trigger),
    .videodma_start(1'b0),
    .videodma_stop(1'b0),
    .last_dma_in(last_dma_value),
    .dma_bus_din(dma_bus_din),
    .dma_bus_done(n7528),
    .dma_bus_unread(dma_bus_unread),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n7503),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n7505),
    .irp_dma(esc_igba_dma_module0_irp_dma ),
    .dma_on(esc_igba_dma_module0_dma_on ),
    .dma_soon(esc_igba_dma_module0_dma_soon ),
    .dma_new_cycles(esc_igba_dma_module0_dma_new_cycles ),
    .dma_first_cycles(esc_igba_dma_module0_dma_first_cycles ),
    .dma_dword_cycles(esc_igba_dma_module0_dma_dword_cycles ),
    .dma_torom(esc_igba_dma_module0_dma_torom ),
    .dma_init_cycles(esc_igba_dma_module0_dma_init_cycles ),
    .dma_cycles_adrup(esc_igba_dma_module0_dma_cycles_adrup ),
    .dma_eepromcount(),
    .last_dma_out(last_dma0),
    .last_dma_valid(last_dma_valid0),
    .dma_bus_adr(esc_igba_dma_module0_dma_bus_adr ),
    .dma_bus_rnw(esc_igba_dma_module0_dma_bus_rnw ),
    .dma_bus_ena(esc_igba_dma_module0_dma_bus_ena ),
    .dma_bus_acc(esc_igba_dma_module0_dma_bus_acc ),
    .dma_bus_dout(esc_igba_dma_module0_dma_bus_dout ),
    .is_idle(esc_igba_dma_module0_is_idle ));
  assign n7509 = single_allow_on[0]; // extract
  assign n7511 = lowprio_pending[0]; // extract
  assign n7528 = array_done[3]; // extract
  gba_dma_module_Barch_1_b35496a878106e2c6e5b32f586b745f625b8f1c0 igba_dma_module1 (
    .clk100(clk100),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .allow_on(n7536),
    .lowprio_pending(n7538),
    .sound_dma_req(n7539),
    .hblank_trigger(hblank_trigger),
    .vblank_trigger(vblank_trigger),
    .videodma_start(1'b0),
    .videodma_stop(1'b0),
    .last_dma_in(last_dma_value),
    .dma_bus_din(dma_bus_din),
    .dma_bus_done(n7555),
    .dma_bus_unread(dma_bus_unread),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n7530),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n7532),
    .irp_dma(esc_igba_dma_module1_irp_dma ),
    .dma_on(esc_igba_dma_module1_dma_on ),
    .dma_soon(esc_igba_dma_module1_dma_soon ),
    .dma_new_cycles(esc_igba_dma_module1_dma_new_cycles ),
    .dma_first_cycles(esc_igba_dma_module1_dma_first_cycles ),
    .dma_dword_cycles(esc_igba_dma_module1_dma_dword_cycles ),
    .dma_torom(esc_igba_dma_module1_dma_torom ),
    .dma_init_cycles(esc_igba_dma_module1_dma_init_cycles ),
    .dma_cycles_adrup(esc_igba_dma_module1_dma_cycles_adrup ),
    .dma_eepromcount(),
    .last_dma_out(last_dma1),
    .last_dma_valid(last_dma_valid1),
    .dma_bus_adr(esc_igba_dma_module1_dma_bus_adr ),
    .dma_bus_rnw(esc_igba_dma_module1_dma_bus_rnw ),
    .dma_bus_ena(esc_igba_dma_module1_dma_bus_ena ),
    .dma_bus_acc(esc_igba_dma_module1_dma_bus_acc ),
    .dma_bus_dout(esc_igba_dma_module1_dma_bus_dout ),
    .is_idle(esc_igba_dma_module1_is_idle ));
  assign n7536 = single_allow_on[1]; // extract
  assign n7538 = lowprio_pending[1]; // extract
  assign n7539 = sound_dma_req[0]; // extract
  assign n7555 = array_done[2]; // extract
  gba_dma_module_Barch_2_8212b1ea05c2aef2d058e6e5835a54c23052f29e igba_dma_module2 (
    .clk100(clk100),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .allow_on(n7563),
    .lowprio_pending(n7565),
    .sound_dma_req(n7566),
    .hblank_trigger(hblank_trigger),
    .vblank_trigger(vblank_trigger),
    .videodma_start(1'b0),
    .videodma_stop(1'b0),
    .last_dma_in(last_dma_value),
    .dma_bus_din(dma_bus_din),
    .dma_bus_done(n7582),
    .dma_bus_unread(dma_bus_unread),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n7557),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n7559),
    .irp_dma(esc_igba_dma_module2_irp_dma ),
    .dma_on(esc_igba_dma_module2_dma_on ),
    .dma_soon(esc_igba_dma_module2_dma_soon ),
    .dma_new_cycles(esc_igba_dma_module2_dma_new_cycles ),
    .dma_first_cycles(esc_igba_dma_module2_dma_first_cycles ),
    .dma_dword_cycles(esc_igba_dma_module2_dma_dword_cycles ),
    .dma_torom(esc_igba_dma_module2_dma_torom ),
    .dma_init_cycles(esc_igba_dma_module2_dma_init_cycles ),
    .dma_cycles_adrup(esc_igba_dma_module2_dma_cycles_adrup ),
    .dma_eepromcount(),
    .last_dma_out(last_dma2),
    .last_dma_valid(last_dma_valid2),
    .dma_bus_adr(esc_igba_dma_module2_dma_bus_adr ),
    .dma_bus_rnw(esc_igba_dma_module2_dma_bus_rnw ),
    .dma_bus_ena(esc_igba_dma_module2_dma_bus_ena ),
    .dma_bus_acc(esc_igba_dma_module2_dma_bus_acc ),
    .dma_bus_dout(esc_igba_dma_module2_dma_bus_dout ),
    .is_idle(esc_igba_dma_module2_is_idle ));
  assign n7563 = single_allow_on[2]; // extract
  assign n7565 = lowprio_pending[2]; // extract
  assign n7566 = sound_dma_req[1]; // extract
  assign n7582 = array_done[1]; // extract
  gba_dma_module_Barch_3_ee591ef8dd0ef5b0652b5f967b72fb1aba6ee256 igba_dma_module3 (
    .clk100(clk100),
    .reset(reset),
    .loading_savestate(loading_savestate),
    .new_cycles(new_cycles),
    .new_cycles_valid(new_cycles_valid),
    .allow_on(n7590),
    .lowprio_pending(1'b0),
    .sound_dma_req(1'b0),
    .hblank_trigger(hblank_trigger),
    .vblank_trigger(vblank_trigger),
    .videodma_start(videodma_start),
    .videodma_stop(videodma_stop),
    .last_dma_in(last_dma_value),
    .dma_bus_din(dma_bus_din),
    .dma_bus_done(n7608),
    .dma_bus_unread(dma_bus_unread),
    .rx_savestate_bus(rx_savestate_bus), .tx_savestate_bus(n7584),
    .rx_gb_bus(rx_gb_bus), .tx_gb_bus(n7586),
    .irp_dma(esc_igba_dma_module3_irp_dma ),
    .dma_on(esc_igba_dma_module3_dma_on ),
    .dma_soon(esc_igba_dma_module3_dma_soon ),
    .dma_new_cycles(esc_igba_dma_module3_dma_new_cycles ),
    .dma_first_cycles(esc_igba_dma_module3_dma_first_cycles ),
    .dma_dword_cycles(esc_igba_dma_module3_dma_dword_cycles ),
    .dma_torom(esc_igba_dma_module3_dma_torom ),
    .dma_init_cycles(esc_igba_dma_module3_dma_init_cycles ),
    .dma_cycles_adrup(esc_igba_dma_module3_dma_cycles_adrup ),
    .dma_eepromcount(esc_igba_dma_module3_dma_eepromcount ),
    .last_dma_out(last_dma3),
    .last_dma_valid(last_dma_valid3),
    .dma_bus_adr(esc_igba_dma_module3_dma_bus_adr ),
    .dma_bus_rnw(esc_igba_dma_module3_dma_bus_rnw ),
    .dma_bus_ena(esc_igba_dma_module3_dma_bus_ena ),
    .dma_bus_acc(esc_igba_dma_module3_dma_bus_acc ),
    .dma_bus_dout(esc_igba_dma_module3_dma_bus_dout ),
    .is_idle(esc_igba_dma_module3_is_idle ));
  assign n7590 = single_allow_on[3]; // extract
  assign n7608 = array_done[0]; // extract
  assign n7610 = array_dout[127:96]; // extract
  assign n7611 = {30'b0, dma_switch};  // uext
  assign n7613 = n7611 == 32'b00000000000000000000000000000000;
  assign n7614 = n7613 ? n7610 : n7619;
  assign n7615 = array_dout[95:64]; // extract
  assign n7616 = {30'b0, dma_switch};  // uext
  assign n7618 = n7616 == 32'b00000000000000000000000000000001;
  assign n7619 = n7618 ? n7615 : n7624;
  assign n7620 = array_dout[63:32]; // extract
  assign n7621 = {30'b0, dma_switch};  // uext
  assign n7623 = n7621 == 32'b00000000000000000000000000000010;
  assign n7624 = n7623 ? n7620 : n7625;
  assign n7625 = array_dout[31:0]; // extract
  assign n7626 = array_adr[111:84]; // extract
  assign n7627 = {30'b0, dma_switch};  // uext
  assign n7629 = n7627 == 32'b00000000000000000000000000000000;
  assign n7630 = n7629 ? n7626 : n7635;
  assign n7631 = array_adr[83:56]; // extract
  assign n7632 = {30'b0, dma_switch};  // uext
  assign n7634 = n7632 == 32'b00000000000000000000000000000001;
  assign n7635 = n7634 ? n7631 : n7640;
  assign n7636 = array_adr[55:28]; // extract
  assign n7637 = {30'b0, dma_switch};  // uext
  assign n7639 = n7637 == 32'b00000000000000000000000000000010;
  assign n7640 = n7639 ? n7636 : n7641;
  assign n7641 = array_adr[27:0]; // extract
  assign n7642 = array_acc[7:6]; // extract
  assign n7643 = {30'b0, dma_switch};  // uext
  assign n7645 = n7643 == 32'b00000000000000000000000000000000;
  assign n7646 = n7645 ? n7642 : n7651;
  assign n7647 = array_acc[5:4]; // extract
  assign n7648 = {30'b0, dma_switch};  // uext
  assign n7650 = n7648 == 32'b00000000000000000000000000000001;
  assign n7651 = n7650 ? n7647 : n7656;
  assign n7652 = array_acc[3:2]; // extract
  assign n7653 = {30'b0, dma_switch};  // uext
  assign n7655 = n7653 == 32'b00000000000000000000000000000010;
  assign n7656 = n7655 ? n7652 : n7657;
  assign n7657 = array_acc[1:0]; // extract
  assign n7658 = array_rnw[3]; // extract
  assign n7659 = {30'b0, dma_switch};  // uext
  assign n7661 = n7659 == 32'b00000000000000000000000000000000;
  assign n7662 = n7661 ? n7658 : n7667;
  assign n7663 = array_rnw[2]; // extract
  assign n7664 = {30'b0, dma_switch};  // uext
  assign n7666 = n7664 == 32'b00000000000000000000000000000001;
  assign n7667 = n7666 ? n7663 : n7672;
  assign n7668 = array_rnw[1]; // extract
  assign n7669 = {30'b0, dma_switch};  // uext
  assign n7671 = n7669 == 32'b00000000000000000000000000000010;
  assign n7672 = n7671 ? n7668 : n7673;
  assign n7673 = array_rnw[0]; // extract
  assign n7674 = array_ena[3]; // extract
  assign n7675 = {30'b0, dma_switch};  // uext
  assign n7677 = n7675 == 32'b00000000000000000000000000000000;
  assign n7678 = n7677 ? n7674 : n7683;
  assign n7679 = array_ena[2]; // extract
  assign n7680 = {30'b0, dma_switch};  // uext
  assign n7682 = n7680 == 32'b00000000000000000000000000000001;
  assign n7683 = n7682 ? n7679 : n7688;
  assign n7684 = array_ena[1]; // extract
  assign n7685 = {30'b0, dma_switch};  // uext
  assign n7687 = n7685 == 32'b00000000000000000000000000000010;
  assign n7688 = n7687 ? n7684 : n7689;
  assign n7689 = array_ena[0]; // extract
  assign n7690 = {30'b0, dma_switch};  // uext
  assign n7692 = n7690 == 32'b00000000000000000000000000000000;
  assign n7693 = n7692 ? dma_bus_done : 1'b0;
  assign n7695 = {30'b0, dma_switch};  // uext
  assign n7697 = n7695 == 32'b00000000000000000000000000000001;
  assign n7698 = n7697 ? dma_bus_done : 1'b0;
  assign n7700 = {30'b0, dma_switch};  // uext
  assign n7702 = n7700 == 32'b00000000000000000000000000000010;
  assign n7703 = n7702 ? dma_bus_done : 1'b0;
  assign n7705 = {30'b0, dma_switch};  // uext
  assign n7707 = n7705 == 32'b00000000000000000000000000000011;
  assign n7708 = n7707 ? dma_bus_done : 1'b0;
  assign n7711 = ~dma_idle;
  assign n7712 = n7711 & do_step;
  assign n7713 = cpu_bus_idle & n7712;
  assign n7714 = {30'b0, dma_switch};  // uext
  assign n7716 = n7714 == 32'b00000000000000000000000000000000;
  assign n7717 = n7716 & n7713;
  assign n7718 = n7717 ? 1'b1 : 1'b0;
  assign n7721 = ~dma_idle;
  assign n7722 = n7721 & do_step;
  assign n7723 = cpu_bus_idle & n7722;
  assign n7724 = {30'b0, dma_switch};  // uext
  assign n7726 = n7724 == 32'b00000000000000000000000000000001;
  assign n7727 = n7726 & n7723;
  assign n7728 = n7727 ? 1'b1 : 1'b0;
  assign n7731 = ~dma_idle;
  assign n7732 = n7731 & do_step;
  assign n7733 = cpu_bus_idle & n7732;
  assign n7734 = {30'b0, dma_switch};  // uext
  assign n7736 = n7734 == 32'b00000000000000000000000000000010;
  assign n7737 = n7736 & n7733;
  assign n7738 = n7737 ? 1'b1 : 1'b0;
  assign n7741 = ~dma_idle;
  assign n7742 = n7741 & do_step;
  assign n7743 = cpu_bus_idle & n7742;
  assign n7744 = {30'b0, dma_switch};  // uext
  assign n7746 = n7744 == 32'b00000000000000000000000000000011;
  assign n7747 = n7746 & n7743;
  assign n7748 = n7747 ? 1'b1 : 1'b0;
  assign n7750 = single_dma_on[1]; // extract
  assign n7751 = single_dma_on[2]; // extract
  assign n7752 = n7750 | n7751;
  assign n7753 = single_dma_on[3]; // extract
  assign n7754 = n7752 | n7753;
  assign n7755 = single_dma_on[2]; // extract
  assign n7756 = single_dma_on[3]; // extract
  assign n7757 = n7755 | n7756;
  assign n7758 = single_dma_on[3]; // extract
  assign n7759 = single_new_cycles[0]; // extract
  assign n7760 = single_new_cycles[1]; // extract
  assign n7761 = n7759 | n7760;
  assign n7762 = single_new_cycles[2]; // extract
  assign n7763 = n7761 | n7762;
  assign n7764 = single_new_cycles[3]; // extract
  assign n7765 = n7763 | n7764;
  assign n7766 = single_first_cycles[0]; // extract
  assign n7767 = single_first_cycles[1]; // extract
  assign n7768 = n7766 | n7767;
  assign n7769 = single_first_cycles[2]; // extract
  assign n7770 = n7768 | n7769;
  assign n7771 = single_first_cycles[3]; // extract
  assign n7772 = n7770 | n7771;
  assign n7773 = single_dword_cycles[0]; // extract
  assign n7774 = single_dword_cycles[1]; // extract
  assign n7775 = n7773 | n7774;
  assign n7776 = single_dword_cycles[2]; // extract
  assign n7777 = n7775 | n7776;
  assign n7778 = single_dword_cycles[3]; // extract
  assign n7779 = n7777 | n7778;
  assign n7780 = single_dword_torom[0]; // extract
  assign n7781 = single_dword_torom[1]; // extract
  assign n7782 = n7780 | n7781;
  assign n7783 = single_dword_torom[2]; // extract
  assign n7784 = n7782 | n7783;
  assign n7785 = single_dword_torom[3]; // extract
  assign n7786 = n7784 | n7785;
  assign n7787 = single_init_cycles[0]; // extract
  assign n7788 = single_init_cycles[1]; // extract
  assign n7789 = n7787 | n7788;
  assign n7790 = single_init_cycles[2]; // extract
  assign n7791 = n7789 | n7790;
  assign n7792 = single_init_cycles[3]; // extract
  assign n7793 = n7791 | n7792;
  assign n7794 = single_cycles_adrup[3:0]; // extract
  assign n7795 = single_cycles_adrup[7:4]; // extract
  assign n7796 = n7794 | n7795;
  assign n7797 = single_cycles_adrup[11:8]; // extract
  assign n7798 = n7796 | n7797;
  assign n7799 = single_cycles_adrup[15:12]; // extract
  assign n7800 = n7798 | n7799;
  assign n7801 = single_dma_on[0]; // extract
  assign n7802 = single_dma_on[1]; // extract
  assign n7803 = n7801 | n7802;
  assign n7804 = single_dma_on[2]; // extract
  assign n7805 = n7803 | n7804;
  assign n7806 = single_dma_on[3]; // extract
  assign n7807 = n7805 | n7806;
  assign n7808 = single_soon[0]; // extract
  assign n7809 = single_soon[1]; // extract
  assign n7810 = n7808 | n7809;
  assign n7811 = single_soon[2]; // extract
  assign n7812 = n7810 | n7811;
  assign n7813 = single_soon[3]; // extract
  assign n7814 = n7812 | n7813;
  assign n7818 = last_dma_valid3 ? last_dma3 : last_dma_value;
  assign n7819 = last_dma_valid2 ? last_dma2 : n7818;
  assign n7820 = last_dma_valid1 ? last_dma1 : n7819;
  assign n7821 = last_dma_valid0 ? last_dma0 : n7820;
  assign n7822 = single_dma_on[0]; // extract
  assign n7823 = single_dma_on[1]; // extract
  assign n7824 = single_dma_on[2]; // extract
  assign n7825 = single_dma_on[3]; // extract
  assign n7827 = n7825 ? 2'b11 : dma_switch;
  assign n7829 = n7825 ? 1'b0 : dma_idle;
  assign n7831 = n7824 ? 2'b10 : n7827;
  assign n7833 = n7824 ? 1'b0 : n7829;
  assign n7835 = n7823 ? 2'b01 : n7831;
  assign n7837 = n7823 ? 1'b0 : n7833;
  assign n7839 = n7822 ? 2'b00 : n7835;
  assign n7841 = n7822 ? 1'b0 : n7837;
  assign n7842 = ~n7662;
  assign n7843 = n7842 & dma_bus_done;
  assign n7845 = n7843 ? 1'b1 : dma_idle;
  assign n7846 = dma_idle ? n7839 : dma_switch;
  assign n7847 = dma_idle ? n7841 : n7845;
  assign n7849 = reset ? 2'b00 : n7846;
  assign n7851 = reset ? 1'b1 : n7847;
  assign n7857 = single_dma_on[0]; // extract
  assign n7858 = single_dma_on[1]; // extract
  assign n7859 = single_dma_on[2]; // extract
  assign n7860 = single_dma_on[3]; // extract
  assign n7862 = single_allow_on[0]; // extract
  assign n7863 = single_allow_on[1]; // extract
  assign n7864 = single_allow_on[2]; // extract
  assign n7865 = single_allow_on[3]; // extract
  assign n7866 = single_is_idle[0]; // extract
  assign n7867 = single_is_idle[1]; // extract
  assign n7868 = single_is_idle[2]; // extract
  assign n7869 = single_is_idle[3]; // extract
  assign n7871 = {esc_igba_dma_module0_dma_bus_dout , esc_igba_dma_module1_dma_bus_dout , esc_igba_dma_module2_dma_bus_dout , esc_igba_dma_module3_dma_bus_dout };
  assign n7872 = {esc_igba_dma_module0_dma_bus_adr , esc_igba_dma_module1_dma_bus_adr , esc_igba_dma_module2_dma_bus_adr , esc_igba_dma_module3_dma_bus_adr };
  assign n7873 = {esc_igba_dma_module0_dma_bus_acc , esc_igba_dma_module1_dma_bus_acc , esc_igba_dma_module2_dma_bus_acc , esc_igba_dma_module3_dma_bus_acc };
  assign n7874 = {esc_igba_dma_module0_dma_bus_rnw , esc_igba_dma_module1_dma_bus_rnw , esc_igba_dma_module2_dma_bus_rnw , esc_igba_dma_module3_dma_bus_rnw };
  assign n7875 = {esc_igba_dma_module0_dma_bus_ena , esc_igba_dma_module1_dma_bus_ena , esc_igba_dma_module2_dma_bus_ena , esc_igba_dma_module3_dma_bus_ena };
  assign n7876 = {n7693, n7698, n7703, n7708};
  assign n7877 = {esc_igba_dma_module3_dma_new_cycles , esc_igba_dma_module2_dma_new_cycles , esc_igba_dma_module1_dma_new_cycles , esc_igba_dma_module0_dma_new_cycles };
  assign n7878 = {esc_igba_dma_module3_dma_first_cycles , esc_igba_dma_module2_dma_first_cycles , esc_igba_dma_module1_dma_first_cycles , esc_igba_dma_module0_dma_first_cycles };
  assign n7879 = {esc_igba_dma_module3_dma_dword_cycles , esc_igba_dma_module2_dma_dword_cycles , esc_igba_dma_module1_dma_dword_cycles , esc_igba_dma_module0_dma_dword_cycles };
  assign n7880 = {esc_igba_dma_module3_dma_torom , esc_igba_dma_module2_dma_torom , esc_igba_dma_module1_dma_torom , esc_igba_dma_module0_dma_torom };
  assign n7881 = {esc_igba_dma_module3_dma_init_cycles , esc_igba_dma_module2_dma_init_cycles , esc_igba_dma_module1_dma_init_cycles , esc_igba_dma_module0_dma_init_cycles };
  assign n7882 = {esc_igba_dma_module3_dma_cycles_adrup , esc_igba_dma_module2_dma_cycles_adrup , esc_igba_dma_module1_dma_cycles_adrup , esc_igba_dma_module0_dma_cycles_adrup };
  assign n7883 = {esc_igba_dma_module3_dma_on , esc_igba_dma_module2_dma_on , esc_igba_dma_module1_dma_on , esc_igba_dma_module0_dma_on };
  assign n7884 = {n7748, n7738, n7728, n7718};
  assign n7885 = {esc_igba_dma_module3_dma_soon , esc_igba_dma_module2_dma_soon , esc_igba_dma_module1_dma_soon , esc_igba_dma_module0_dma_soon };
  assign n7886 = {n7758, n7757, n7754};
  assign n7887 = {esc_igba_dma_module3_is_idle , esc_igba_dma_module2_is_idle , esc_igba_dma_module1_is_idle , esc_igba_dma_module0_is_idle };
  assign n7888 = n7503 | n7530;
  assign n7889 = n7888 | n7557;
  assign n7890 = n7889 | n7584;
  assign n7891 = n7505 | n7532;
  assign n7892 = n7891 | n7559;
  assign n7893 = n7892 | n7586;
  assign n7894 = {esc_igba_dma_module3_irp_dma , esc_igba_dma_module2_irp_dma , esc_igba_dma_module1_irp_dma , esc_igba_dma_module0_irp_dma };
  assign n7895 = {16'b0000000000000000, n7869, n7868, n7867, n7866, n7865, n7864, n7863, n7862, 1'b0, n7860, n7859, n7858, n7857, dma_switch, dma_idle};
  always @(posedge clk100)
    n7896 <= n7849;
  initial
    n7896 = 2'b00;
  always @(posedge clk100)
    n7897 <= n7851;
  initial
    n7897 = 1'b1;
  always @(posedge clk100)
    n7898 <= n7821;
  initial
    n7898 = 32'b00000000000000000000000000000000;
endmodule
