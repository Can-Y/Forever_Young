// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_memorymux
  (input  ws_step,
   input  clk,
   input  clk_ram,
   input  ce,
   input  reset,
   input  iscolor,
   input  [23:0] maskaddr,
   input  [7:0] romtype,
   input  [7:0] ramtype,
   output eepromwrite,
   input  [9:0] eeprom_addr,
   input  [15:0] eeprom_din,
   output [15:0] eeprom_dout,
   input  eeprom_req,
   input  eeprom_rnw,
   input  cpu_read,
   input  cpu_write,
   input  [1:0] cpu_be,
   input  [19:0] cpu_addr,
   input  [15:0] cpu_datawrite,
   output [15:0] cpu_dataread,
   input  [15:0] gpu_addr,
   output [15:0] gpu_dataread,
   input  [7:0] color_addr,
   output [15:0] color_dataread,
   input  [12:0] bios_wraddr,
   input  [15:0] bios_wrdata,
   input  bios_wr,
   input  bios_wrcolor,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   output extram_read,
   output extram_write,
   output [1:0] extram_be,
   output [24:0] extram_addr,
   output [15:0] extram_datawrite,
   input  [15:0] extram_dataread,
   input  sleep_savestate,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout,
   input  [18:0] ssmem_addr,
   input  [2:0] ssmem_rden,
   input  [2:0] ssmem_wren,
   input  [15:0] ssmem_writedata,
   output [15:0] ssmem_readdata_reg,
   output [15:0] ssmem_readdata_ram,
   output [15:0] ssmem_readdata_sram);
  wire [7:0] bank_rom2;
  wire [7:0] bank_sram;
  wire [7:0] bank_rom0;
  wire [7:0] bank_rom1;
  wire [7:0] hw_flags_read;
  wire hw_flags_written;
  wire hw_flags_set;
  wire [55:0] reg_wired_or;
  wire [23:0] rommask;
  wire [23:0] srammask;
  wire [2:0] memaccesstype;
  wire [2:0] memaccesstypenew;
  wire [15:0] cpu_dataread_16;
  wire cpu_unaligned;
  wire [10:0] bios_address;
  wire [15:0] bios_data;
  wire [11:0] bios_addresscolor;
  wire [15:0] bios_datacolor;
  wire [14:0] ram_addresscpu;
  wire [15:0] ram_datareadcpu;
  wire [15:0] ram_datawritecpu;
  wire [1:0] ram_datawriteenable;
  wire [1:0] palette_writeenable;
  wire [127:0] ss_wired_or;
  wire [7:0] gh_ireg_bank_rom2__bus_dout ;
  wire gh_ireg_bank_rom2__written ;
  wire [7:0] gh_ireg_bank_sram__bus_dout ;
  wire gh_ireg_bank_sram__written ;
  wire [7:0] gh_ireg_bank_rom0__bus_dout ;
  wire gh_ireg_bank_rom0__written ;
  wire [7:0] gh_ireg_bank_rom1__bus_dout ;
  wire gh_ireg_bank_rom1__written ;
  wire [7:0] gh_ireg_hw_flags__bus_dout ;
  wire [7:0] gh_ireg_hw_flags__dout ;
  wire [7:0] n3490;
  wire [7:0] n3491;
  wire [7:0] n3492;
  wire [7:0] n3493;
  wire [7:0] n3494;
  wire [7:0] n3495;
  wire [7:0] n3496;
  wire [7:0] n3497;
  wire [7:0] n3498;
  wire [7:0] n3499;
  wire [7:0] n3500;
  wire [7:0] n3501;
  wire [7:0] n3502;
  wire [63:0] n3507;
  wire [63:0] n3508;
  wire [63:0] n3509;
  wire n3513;
  wire [23:0] n3514;
  wire n3517;
  wire [23:0] n3518;
  wire n3521;
  wire [23:0] n3522;
  wire n3525;
  wire [23:0] n3526;
  wire n3529;
  wire [23:0] n3530;
  wire [6:0] n3533;
  wire [7:0] n3534;
  wire n3538;
  wire n3539;
  wire n3541;
  wire n3543;
  wire [14:0] n3548;
  wire [14:0] n3549;
  wire [14:0] n3550;
  wire [15:0] n3551;
  wire n3552;
  wire n3553;
  wire [15:0] n3554;
  wire [7:0] n3555;
  wire [7:0] n3556;
  wire [15:0] n3557;
  wire [7:0] gh_iramcpua__q_a ;
  wire [7:0] gh_iramcpua__q_b ;
  wire [7:0] n3558;
  wire n3559;
  wire [14:0] n3561;
  localparam [7:0] n3562 = 8'b00000000;
  localparam n3563 = 1'b0;
  wire [7:0] gh_iramcpub__q_a ;
  wire [7:0] gh_iramcpub__q_b ;
  wire [7:0] n3565;
  wire n3566;
  wire [14:0] n3568;
  localparam [7:0] n3569 = 8'b00000000;
  localparam n3570 = 1'b0;
  wire [6:0] n3572;
  wire n3574;
  wire [1:0] n3575;
  wire [7:0] gh_irampala__q_a ;
  wire [7:0] gh_irampala__q_b ;
  wire [7:0] n3577;
  wire [7:0] n3578;
  wire n3579;
  localparam [7:0] n3580 = 8'b00000000;
  localparam n3581 = 1'b0;
  wire [7:0] gh_irampalb__q_a ;
  wire [7:0] gh_irampalb__q_b ;
  wire [7:0] n3583;
  wire [7:0] n3584;
  wire n3585;
  localparam [7:0] n3586 = 8'b00000000;
  localparam n3587 = 1'b0;
  wire [7:0] gh_ireg_shadow__q_a ;
  wire [7:0] gh_ireg_shadow__q_b ;
  wire [7:0] n3589;
  localparam [7:0] n3590 = 8'b00000000;
  localparam n3591 = 1'b0;
  wire [10:0] n3594;
  wire [10:0] n3596;
  wire [11:0] n3597;
  wire [11:0] n3599;
  wire n3600;
  wire [15:0] n3601;
  wire [7:0] n3602;
  wire [15:0] n3604;
  wire n3609;
  wire n3611;
  wire n3613;
  wire n3615;
  wire n3617;
  wire n3619;
  wire [5:0] n3620;
  reg [15:0] n3624;
  wire n3626;
  wire [30:0] n3627;
  wire n3629;
  wire n3630;
  wire [2:0] n3633;
  wire n3636;
  wire n3637;
  wire [30:0] n3638;
  wire n3640;
  wire n3641;
  wire [2:0] n3644;
  wire n3647;
  wire [2:0] n3648;
  wire n3650;
  wire [3:0] n3652;
  wire [23:0] n3653;
  wire [23:0] n3654;
  wire [24:0] n3656;
  wire n3657;
  wire [3:0] n3658;
  wire n3659;
  wire n3660;
  wire [1:0] n3661;
  wire [1:0] n3662;
  wire n3663;
  wire n3664;
  wire [1:0] n3665;
  wire [1:0] n3666;
  wire [1:0] n3667;
  wire [1:0] n3668;
  wire n3669;
  wire [1:0] n3670;
  wire n3672;
  wire n3673;
  wire [2:0] n3676;
  wire n3679;
  wire n3681;
  wire [15:0] n3682;
  wire [23:0] n3683;
  wire [23:0] n3684;
  wire [24:0] n3686;
  wire n3687;
  wire n3688;
  wire n3689;
  wire [1:0] n3691;
  wire [7:0] n3692;
  wire [15:0] n3694;
  wire [1:0] n3695;
  wire [15:0] n3696;
  wire n3698;
  wire n3700;
  wire [1:0] n3702;
  wire [24:0] n3703;
  wire [15:0] n3704;
  wire [2:0] n3706;
  wire n3708;
  wire [15:0] n3709;
  wire [23:0] n3710;
  wire [23:0] n3711;
  wire [24:0] n3713;
  wire n3715;
  wire [15:0] n3716;
  wire [23:0] n3717;
  wire [23:0] n3718;
  wire [24:0] n3720;
  wire n3722;
  wire [3:0] n3723;
  wire [23:0] n3724;
  wire [23:0] n3725;
  wire [24:0] n3727;
  wire [3:0] n3728;
  reg n3730;
  reg n3735;
  reg [1:0] n3737;
  reg [24:0] n3738;
  reg [15:0] n3739;
  reg [2:0] n3740;
  reg [1:0] n3742;
  wire n3744;
  wire n3747;
  wire [1:0] n3750;
  wire [24:0] n3752;
  wire [15:0] n3753;
  wire [2:0] n3754;
  wire [1:0] n3756;
  wire n3758;
  wire [1:0] n3760;
  wire [24:0] n3762;
  wire [24:0] n3763;
  wire n3764;
  wire n3766;
  wire n3768;
  wire [1:0] n3770;
  wire [15:0] n3771;
  wire n3772;
  wire n3774;
  wire n3776;
  wire n3781;
  wire [2:0] n3782;
  wire n3784;
  wire gh_ieeprom_int__written ;
  wire [15:0] gh_ieeprom_int__eeprom_dout ;
  wire [7:0] gh_ieeprom_int__regbus_dout ;
  wire [63:0] gh_ieeprom_int__ssbus_dout ;
  localparam [7:0] n3792 = 8'b00000000;
  localparam [9:0] n3793 = 10'b0000000000;
  localparam [15:0] n3794 = 16'b0000000000000000;
  localparam n3795 = 1'b0;
  localparam n3796 = 1'b1;
  wire [7:0] gh_ieeprom_ext__regbus_dout ;
  wire [63:0] gh_ieeprom_ext__ssbus_dout ;
  wire [55:0] n3803;
  wire [15:0] n3804;
  wire [127:0] n3805;
  wire [15:0] n3806;
  wire [15:0] n3807;
  wire [15:0] n3808;
  wire n3809;
  reg n3810;
  wire [2:0] n3811;
  reg [2:0] n3812;
  wire n3813;
  reg n3814;
  assign cpu_dataread = n3601;
  assign gpu_dataread = n3806;
  assign color_dataread = n3807;
  assign regbus_dout = n3502;
  assign extram_read = n3774;
  assign extram_write = n3776;
  assign extram_be = n3770;
  assign extram_addr = n3763;
  assign extram_datawrite = n3771;
  assign ssbus_dout = n3509;
  assign ssmem_readdata_reg = n3808;
  assign ssmem_readdata_ram = ram_datareadcpu;
  assign ssmem_readdata_sram = extram_dataread;
  assign hw_flags_read = n3534;
  assign hw_flags_set = n3810;
  assign reg_wired_or = n3803;
  assign rommask = maskaddr;
  assign srammask = n3514;
  assign memaccesstype = n3812;
  assign memaccesstypenew = n3754;
  assign cpu_dataread_16 = n3624;
  assign cpu_unaligned = n3814;
  assign bios_address = n3594;
  assign bios_addresscolor = n3597;
  assign ram_addresscpu = n3549;
  assign ram_datareadcpu = n3804;
  assign ram_datawritecpu = n3551;
  assign ram_datawriteenable = n3760;
  assign palette_writeenable = n3575;
  assign ss_wired_or = n3805;
  wsu_ereg_131 ireg_bank_rom2 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(bank_rom2),
    .bus_dout(gh_ireg_bank_rom2__bus_dout ),
    .dout(bank_rom2),
    .written());
  wsu_ereg_130 ireg_bank_sram (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(bank_sram),
    .bus_dout(gh_ireg_bank_sram__bus_dout ),
    .dout(bank_sram),
    .written());
  wsu_ereg_129 ireg_bank_rom0 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(bank_rom0),
    .bus_dout(gh_ireg_bank_rom0__bus_dout ),
    .dout(bank_rom0),
    .written());
  wsu_ereg_128 ireg_bank_rom1 (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(bank_rom1),
    .bus_dout(gh_ireg_bank_rom1__bus_dout ),
    .dout(bank_rom1),
    .written());
  wsu_ereg_127 ireg_hw_flags (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(hw_flags_read),
    .bus_dout(gh_ireg_hw_flags__bus_dout ),
    .dout(),
    .written(hw_flags_written));
  assign n3490 = reg_wired_or[55:48];
  assign n3491 = reg_wired_or[47:40];
  assign n3492 = n3490 | n3491;
  assign n3493 = reg_wired_or[39:32];
  assign n3494 = n3492 | n3493;
  assign n3495 = reg_wired_or[31:24];
  assign n3496 = n3494 | n3495;
  assign n3497 = reg_wired_or[23:16];
  assign n3498 = n3496 | n3497;
  assign n3499 = reg_wired_or[15:8];
  assign n3500 = n3498 | n3499;
  assign n3501 = reg_wired_or[7:0];
  assign n3502 = n3500 | n3501;
  assign n3507 = ss_wired_or[127:64];
  assign n3508 = ss_wired_or[63:0];
  assign n3509 = n3507 | n3508;
  assign n3513 = ramtype == 8'b00000001;
  assign n3514 = n3513 ? 24'b000000000001111111111111 : n3518;
  assign n3517 = ramtype == 8'b00000010;
  assign n3518 = n3517 ? 24'b000000000111111111111111 : n3522;
  assign n3521 = ramtype == 8'b00000011;
  assign n3522 = n3521 ? 24'b000000011111111111111111 : n3526;
  assign n3525 = ramtype == 8'b00000100;
  assign n3526 = n3525 ? 24'b000000111111111111111111 : n3530;
  assign n3529 = ramtype == 8'b00000101;
  assign n3530 = n3529 ? 24'b000001111111111111111111 : 24'b000000000000000000000000;
  assign n3533 = {6'b100001, iscolor};
  assign n3534 = {n3533, hw_flags_set};
  assign n3538 = regbus_din[0];
  assign n3539 = n3538 & hw_flags_written;
  assign n3541 = n3539 ? 1'b1 : hw_flags_set;
  assign n3543 = ssbus_rst ? 1'b0 : n3541;
  assign n3548 = ssmem_addr[15:1];
  assign n3549 = sleep_savestate ? n3548 : n3550;
  assign n3550 = cpu_addr[15:1];
  assign n3551 = sleep_savestate ? ssmem_writedata : n3554;
  assign n3552 = cpu_addr[0];
  assign n3553 = ~n3552;
  assign n3554 = n3553 ? cpu_datawrite : n3557;
  assign n3555 = cpu_datawrite[7:0];
  assign n3556 = cpu_datawrite[15:8];
  assign n3557 = {n3555, n3556};
  wsu_ram #(15,8) iramcpua (
    .ws_step(ws_step),
    .clock_a(clk),
    .address_a(ram_addresscpu),
    .data_a(n3558),
    .wren_a(n3559),
    .clock_b(clk),
    .address_b(n3561),
    .data_b(8'b00000000),
    .wren_b(1'b0),
    .q_a(gh_iramcpua__q_a ),
    .q_b(gh_iramcpua__q_b ));
  assign n3558 = ram_datawritecpu[7:0];
  assign n3559 = ram_datawriteenable[0];
  assign n3561 = gpu_addr[15:1];
  wsu_ram #(15,8) iramcpub (
    .ws_step(ws_step),
    .clock_a(clk),
    .address_a(ram_addresscpu),
    .data_a(n3565),
    .wren_a(n3566),
    .clock_b(clk),
    .address_b(n3568),
    .data_b(8'b00000000),
    .wren_b(1'b0),
    .q_a(gh_iramcpub__q_a ),
    .q_b(gh_iramcpub__q_b ));
  assign n3565 = ram_datawritecpu[15:8];
  assign n3566 = ram_datawriteenable[1];
  assign n3568 = gpu_addr[15:1];
  assign n3572 = ram_addresscpu[14:8];
  assign n3574 = n3572 == 7'b1111111;
  assign n3575 = n3574 ? ram_datawriteenable : 2'b00;
  wsu_ram #(8,8) irampala (
    .ws_step(ws_step),
    .clock_a(clk),
    .address_a(n3577),
    .data_a(n3578),
    .wren_a(n3579),
    .clock_b(clk),
    .address_b(color_addr),
    .data_b(8'b00000000),
    .wren_b(1'b0),
    .q_a(),
    .q_b(gh_irampala__q_b ));
  assign n3577 = ram_addresscpu[7:0];
  assign n3578 = ram_datawritecpu[7:0];
  assign n3579 = palette_writeenable[0];
  wsu_ram #(8,8) irampalb (
    .ws_step(ws_step),
    .clock_a(clk),
    .address_a(n3583),
    .data_a(n3584),
    .wren_a(n3585),
    .clock_b(clk),
    .address_b(color_addr),
    .data_b(8'b00000000),
    .wren_b(1'b0),
    .q_a(),
    .q_b(gh_irampalb__q_b ));
  assign n3583 = ram_addresscpu[7:0];
  assign n3584 = ram_datawritecpu[15:8];
  assign n3585 = palette_writeenable[1];
  wsu_ram #(8,8) ireg_shadow (
    .ws_step(ws_step),
    .clock_a(clk),
    .address_a(regbus_adr),
    .data_a(regbus_din),
    .wren_a(regbus_wren),
    .clock_b(clk),
    .address_b(n3589),
    .data_b(8'b00000000),
    .wren_b(1'b0),
    .q_a(),
    .q_b(gh_ireg_shadow__q_b ));
  assign n3589 = ssmem_addr[7:0];
  assign n3594 = cpu_addr[11:1];
  wsu_boot #(11) iswanbios (
    .ws_step(ws_step),
    .clk(clk),
    .address(bios_address),
    .bios_wraddr(n3596),
    .bios_wrdata(bios_wrdata),
    .bios_wr(bios_wr),
    .data(bios_data));
  assign n3596 = bios_wraddr[11:1];
  assign n3597 = cpu_addr[12:1];
  wsu_boot #(12) iswanbioscolor (
    .ws_step(ws_step),
    .clk(clk),
    .address(bios_addresscolor),
    .bios_wraddr(n3599),
    .bios_wrdata(bios_wrdata),
    .bios_wr(bios_wrcolor),
    .data(bios_datacolor));
  assign n3599 = bios_wraddr[12:1];
  assign n3600 = ~cpu_unaligned;
  assign n3601 = n3600 ? cpu_dataread_16 : n3604;
  assign n3602 = cpu_dataread_16[15:8];
  assign n3604 = {8'b00000000, n3602};
  assign n3609 = memaccesstype == 3'b000;
  assign n3611 = memaccesstype == 3'b001;
  assign n3613 = memaccesstype == 3'b010;
  assign n3615 = memaccesstype == 3'b011;
  assign n3617 = memaccesstype == 3'b100;
  assign n3619 = memaccesstype == 3'b101;
  assign n3620 = {n3619, n3617, n3615, n3613, n3611, n3609};
  always @*
    case (n3620)
      6'b100000: n3624 = 16'b0000000000000000;
      6'b010000: n3624 = 16'b1001000010010000;
      6'b001000: n3624 = ram_datareadcpu;
      6'b000100: n3624 = extram_dataread;
      6'b000010: n3624 = bios_datacolor;
      6'b000001: n3624 = bios_data;
      default: n3624 = 16'bX;
    endcase
  assign n3626 = ~hw_flags_set;
  assign n3627 = {11'b0, cpu_addr};  // uext
  assign n3629 = $unsigned(n3627) >= $unsigned(31'b0000000000011111110000000000000);
  assign n3630 = n3629 & n3626;
  assign n3633 = n3630 ? 3'b001 : 3'b010;
  assign n3636 = n3630 ? 1'b1 : 1'b0;
  assign n3637 = ~hw_flags_set;
  assign n3638 = {11'b0, cpu_addr};  // uext
  assign n3640 = $unsigned(n3638) >= $unsigned(31'b0000000000011111111000000000000);
  assign n3641 = n3640 & n3637;
  assign n3644 = n3641 ? 3'b000 : 3'b010;
  assign n3647 = n3641 ? 1'b1 : 1'b0;
  assign n3648 = iscolor ? n3633 : n3644;
  assign n3650 = iscolor ? n3636 : n3647;
  assign n3652 = bank_rom2[3:0];
  assign n3653 = {n3652, cpu_addr};
  assign n3654 = n3653 & rommask;
  assign n3656 = {1'b0, n3654};
  assign n3657 = ~n3650;
  assign n3658 = cpu_addr[19:16];
  assign n3659 = cpu_addr[0];
  assign n3660 = ~n3659;
  assign n3661 = {cpu_write, cpu_write};
  assign n3662 = cpu_be & n3661;
  assign n3663 = cpu_be[0];
  assign n3664 = cpu_be[1];
  assign n3665 = {n3663, n3664};
  assign n3666 = {cpu_write, cpu_write};
  assign n3667 = n3665 & n3666;
  assign n3668 = n3660 ? n3662 : n3667;
  assign n3669 = ~iscolor;
  assign n3670 = cpu_addr[15:14];
  assign n3672 = n3670 != 2'b00;
  assign n3673 = n3672 & n3669;
  assign n3676 = n3673 ? 3'b100 : 3'b011;
  assign n3679 = n3658 == 4'b0000;
  assign n3681 = srammask == 24'b000000000000000000000000;
  assign n3682 = cpu_addr[15:0];
  assign n3683 = {bank_sram, n3682};
  assign n3684 = n3683 & srammask;
  assign n3686 = {1'b1, n3684};
  assign n3687 = cpu_addr[0];
  assign n3688 = ~n3687;
  assign n3689 = cpu_be[0];
  assign n3691 = {n3689, 1'b0};
  assign n3692 = cpu_datawrite[7:0];
  assign n3694 = {n3692, 8'b00000000};
  assign n3695 = n3688 ? cpu_be : n3691;
  assign n3696 = n3688 ? cpu_datawrite : n3694;
  assign n3698 = n3681 ? 1'b0 : cpu_read;
  assign n3700 = n3681 ? 1'b0 : cpu_write;
  assign n3702 = n3681 ? 2'b00 : n3695;
  assign n3703 = n3681 ? n3656 : n3686;
  assign n3704 = n3681 ? cpu_datawrite : n3696;
  assign n3706 = n3681 ? 3'b101 : n3648;
  assign n3708 = n3658 == 4'b0001;
  assign n3709 = cpu_addr[15:0];
  assign n3710 = {bank_rom0, n3709};
  assign n3711 = n3710 & rommask;
  assign n3713 = {1'b0, n3711};
  assign n3715 = n3658 == 4'b0010;
  assign n3716 = cpu_addr[15:0];
  assign n3717 = {bank_rom1, n3716};
  assign n3718 = n3717 & rommask;
  assign n3720 = {1'b0, n3718};
  assign n3722 = n3658 == 4'b0011;
  assign n3723 = bank_rom2[3:0];
  assign n3724 = {n3723, cpu_addr};
  assign n3725 = n3724 & rommask;
  assign n3727 = {1'b0, n3725};
  assign n3728 = {n3722, n3715, n3708, n3679};
  always @*
    case (n3728)
      4'b1000: n3730 = cpu_read;
      4'b0100: n3730 = cpu_read;
      4'b0010: n3730 = n3698;
      4'b0001: n3730 = 1'b0;
      default: n3730 = cpu_read;
    endcase
  always @*
    case (n3728)
      4'b1000: n3735 = 1'b0;
      4'b0100: n3735 = 1'b0;
      4'b0010: n3735 = n3700;
      4'b0001: n3735 = 1'b0;
      default: n3735 = 1'b0;
    endcase
  always @*
    case (n3728)
      4'b1000: n3737 = 2'b00;
      4'b0100: n3737 = 2'b00;
      4'b0010: n3737 = n3702;
      4'b0001: n3737 = 2'b00;
      default: n3737 = 2'b00;
    endcase
  always @*
    case (n3728)
      4'b1000: n3738 = n3720;
      4'b0100: n3738 = n3713;
      4'b0010: n3738 = n3703;
      4'b0001: n3738 = n3656;
      default: n3738 = n3727;
    endcase
  always @*
    case (n3728)
      4'b1000: n3739 = cpu_datawrite;
      4'b0100: n3739 = cpu_datawrite;
      4'b0010: n3739 = n3704;
      4'b0001: n3739 = cpu_datawrite;
      default: n3739 = cpu_datawrite;
    endcase
  always @*
    case (n3728)
      4'b1000: n3740 = n3648;
      4'b0100: n3740 = n3648;
      4'b0010: n3740 = n3706;
      4'b0001: n3740 = n3676;
      default: n3740 = n3648;
    endcase
  always @*
    case (n3728)
      4'b1000: n3742 = 2'b00;
      4'b0100: n3742 = 2'b00;
      4'b0010: n3742 = 2'b00;
      4'b0001: n3742 = n3668;
      default: n3742 = 2'b00;
    endcase
  assign n3744 = n3657 ? n3730 : 1'b0;
  assign n3747 = n3657 ? n3735 : 1'b0;
  assign n3750 = n3657 ? n3737 : 2'b00;
  assign n3752 = n3657 ? n3738 : n3656;
  assign n3753 = n3657 ? n3739 : cpu_datawrite;
  assign n3754 = n3657 ? n3740 : n3648;
  assign n3756 = n3657 ? n3742 : 2'b00;
  assign n3758 = ssmem_wren[1];
  assign n3760 = n3758 ? 2'b11 : n3756;
  assign n3762 = {6'b100000, ssmem_addr};
  assign n3763 = sleep_savestate ? n3762 : n3752;
  assign n3764 = ssmem_wren[2];
  assign n3766 = n3764 ? 1'b0 : n3744;
  assign n3768 = n3764 ? 1'b1 : n3747;
  assign n3770 = n3764 ? 2'b11 : n3750;
  assign n3771 = n3764 ? ssmem_writedata : n3753;
  assign n3772 = ssmem_rden[2];
  assign n3774 = n3772 ? 1'b1 : n3766;
  assign n3776 = n3772 ? 1'b0 : n3768;
  assign n3781 = cpu_addr[0];
  assign n3782 = reset ? memaccesstype : memaccesstypenew;
  assign n3784 = reset ? 1'b0 : n3781;
  wsu_eeprom_2 ieeprom_int (
    .ws_step(ws_step),
    .clk(clk),
    .clk_ram(clk_ram),
    .ce(ce),
    .reset(reset),
    .iscolor(iscolor),
    .ramtype(8'b00000000),
    .eeprom_addr(10'b0000000000),
    .eeprom_din(16'b0000000000000000),
    .eeprom_req(1'b0),
    .eeprom_rnw(1'b1),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .written(),
    .eeprom_dout(),
    .regbus_dout(gh_ieeprom_int__regbus_dout ),
    .ssbus_dout(gh_ieeprom_int__ssbus_dout ));
  wsu_eeprom_1 ieeprom_ext (
    .ws_step(ws_step),
    .clk(clk),
    .clk_ram(clk_ram),
    .ce(ce),
    .reset(reset),
    .iscolor(iscolor),
    .ramtype(ramtype),
    .eeprom_addr(eeprom_addr),
    .eeprom_din(eeprom_din),
    .eeprom_req(eeprom_req),
    .eeprom_rnw(eeprom_rnw),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(ssbus_wren),
    .ssbus_rst(ssbus_rst),
    .written(eepromwrite),
    .eeprom_dout(eeprom_dout),
    .regbus_dout(gh_ieeprom_ext__regbus_dout ),
    .ssbus_dout(gh_ieeprom_ext__ssbus_dout ));
  assign n3803 = {gh_ireg_bank_rom2__bus_dout , gh_ireg_bank_sram__bus_dout , gh_ireg_bank_rom0__bus_dout , gh_ireg_bank_rom1__bus_dout , gh_ireg_hw_flags__bus_dout , gh_ieeprom_int__regbus_dout , gh_ieeprom_ext__regbus_dout };
  assign n3804 = {gh_iramcpub__q_a , gh_iramcpua__q_a };
  assign n3805 = {gh_ieeprom_int__ssbus_dout , gh_ieeprom_ext__ssbus_dout };
  assign n3806 = {gh_iramcpub__q_b , gh_iramcpua__q_b };
  assign n3807 = {gh_irampalb__q_b , gh_irampala__q_b };
  assign n3808 = {8'b00000000, gh_ireg_shadow__q_b };
  assign n3809 = ws_step ? n3543 : hw_flags_set;
  always @(posedge clk)
    n3810 <= n3809;
  assign n3811 = ws_step ? n3782 : memaccesstype;
  always @(posedge clk)
    n3812 <= n3811;
  assign n3813 = ws_step ? n3784 : cpu_unaligned;
  always @(posedge clk)
    n3814 <= n3813;
endmodule
