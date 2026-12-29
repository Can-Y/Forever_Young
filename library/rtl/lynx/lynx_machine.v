// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_machine
  (input  clk,
   input  run,
   input  [8:0] keys,
   output [15:0] boot_addr,
   output [3:0] mapctl,
   input  [7:0] boot_data,
   input  boot_hit,
   output sysctl_wr,
   output sysctl0,
   output iodat1,
   output cart_valid,
   output cart_bank,
   input  cart_ready,
   input  cart_done,
   input  [7:0] cart_data,
   output [15:0] audio_l,
   output [15:0] audio_r,
   output [13:0] pixel_addr,
   output [11:0] pixel_data,
   output pixel_we,
   output trace_req,
   output trace_read,
   output trace_done,
   output trace_sleep,
   output [15:0] trace_addr,
   output [7:0] trace_data,
   output trace_gpu_we,
   output [15:0] trace_gpu_addr,
   output [7:0] trace_gpu_data);
  wire [7:0] regbus_din;
  wire [8:0] regbus_adr;
  wire regbus_wren;
  wire regbus_rst;
  wire [7:0] regbus_dout;
  wire [71:0] reg_wired_or;
  wire cart_strobe0;
  wire cart_strobe1;
  wire cart_wait;
  wire irq_request;
  wire irq_clear;
  wire countup7;
  wire displayline;
  wire frameend;
  wire dma_active;
  wire [15:0] dma_ram_address;
  wire [7:0] dmagpu_ram_dataread;
  wire [13:0] pixel_dma_addr;
  wire [11:0] pixel_dma_data;
  wire pixel_dma_we;
  wire cheatoverwrite;
  wire [7:0] cheatdata;
  wire bus_request;
  wire bus_rnw;
  wire [15:0] bus_addr;
  wire [7:0] bus_datawrite;
  wire [7:0] bus_dataread;
  wire bus_done;
  wire cpu_idle;
  wire cpu_bus_request;
  wire cpu_bus_rnw;
  wire [15:0] cpu_bus_addr;
  wire [7:0] cpu_bus_datawrite;
  wire [7:0] cpu_bus_dataread;
  wire cpu_bus_done;
  wire irqdisabled;
  wire irqpending;
  wire irqfinish;
  wire serdat_read;
  wire serialnewtx;
  wire irq_serial;
  wire [15:0] gpu_ram_address;
  wire [7:0] gpuram_datawrite;
  wire gpuram_wren;
  wire cpu_sleep;
  wire reset;
  wire ce;
  wire ssbus_rst;
  wire [63:0] ssbus_din;
  wire [6:0] ssbus_adr;
  wire [15:0] custom_pcaddr;
  wire joyup;
  wire joydown;
  wire joyleft;
  wire joyright;
  wire option1;
  wire option2;
  wire keyb;
  wire keya;
  wire keypause;
  wire [3:0] mapped;
  wire [1:0] divider;
  wire [2:0] phase;
  wire [7:0] iodir;
  wire [7:0] iodat;
  wire [7:0] sysctl;
  wire [7:0] readback;
  wire [7:0] result;
  wire queued;
  wire bank;
  wire waiting;
  wire n41;
  wire n42;
  wire n43;
  wire n44;
  wire n45;
  wire n46;
  wire n47;
  wire n48;
  wire n49;
  wire n51;
  wire n52;
  wire n57;
  wire n58;
  wire n59;
  wire n62;
  wire n64;
  wire n65;
  wire n66;
  wire n70;
  wire [15:0] n71;
  wire n74;
  wire [15:0] n75;
  wire n77;
  wire [3:0] n78;
  wire n83;
  wire n85;
  wire [7:0] n86;
  wire [7:0] n87;
  wire [2:0] n90;
  wire n92;
  wire [7:0] n93;
  wire [7:0] n94;
  wire [2:0] n97;
  wire n99;
  wire n101;
  wire n103;
  wire [4:0] n104;
  wire [7:0] n105;
  reg [7:0] n107;
  wire [7:0] n108;
  reg [7:0] n110;
  reg [2:0] n114;
  wire [15:0] n115;
  wire [15:0] n116;
  wire [2:0] n118;
  wire [1:0] n120;
  wire [1:0] n122;
  wire n127;
  wire n129;
  wire n130;
  wire n132;
  wire n133;
  wire [4:0] n134;
  wire [4:0] n135;
  wire [4:0] n136;
  wire [4:0] n137;
  wire [4:0] n138;
  wire [4:0] n140;
  wire [4:0] n141;
  wire [7:0] n143;
  wire [30:0] n144;
  wire n146;
  wire n148;
  wire n150;
  wire n152;
  wire n154;
  wire n155;
  wire [3:0] n157;
  reg [7:0] n158;
  wire n159;
  wire n160;
  wire n164;
  wire [30:0] n165;
  wire n167;
  wire n169;
  wire n171;
  wire [2:0] n172;
  reg [7:0] n173;
  reg [7:0] n174;
  reg [7:0] n175;
  wire [7:0] n176;
  wire [7:0] n177;
  wire [7:0] n178;
  wire n179;
  wire n180;
  wire n182;
  wire n183;
  wire n185;
  wire n186;
  wire n188;
  wire n189;
  wire [7:0] n190;
  wire n192;
  wire [7:0] n194;
  wire [7:0] n196;
  wire [7:0] n198;
  wire [7:0] n200;
  wire n202;
  wire n204;
  wire n206;
  wire n215;
  wire n216;
  wire [7:0] n217;
  wire n218;
  wire n219;
  wire n220;
  wire n221;
  wire [7:0] n226;
  wire [7:0] n227;
  wire [7:0] n228;
  wire [7:0] n229;
  wire [7:0] n230;
  wire [7:0] n231;
  wire [7:0] n232;
  wire [7:0] n233;
  wire [7:0] n234;
  wire [7:0] n235;
  wire [7:0] n236;
  wire [7:0] n237;
  wire [7:0] n238;
  wire [7:0] n239;
  wire [7:0] n240;
  wire [7:0] n241;
  wire [7:0] n242;
  wire [7:0] \idummyregs.regbus_dout ;
  wire [7:0] \itimer.regbus_dout ;
  wire [63:0] \itimer.debugout ;
  wire [15:0] \itimer.debugout16 ;
  wire [63:0] \itimer.ssbus_dout ;
  localparam n245 = 1'b0;
  localparam n246 = 1'b0;
  localparam n254 = 1'b0;
  wire [7:0] \idisplay_dma.regbus_dout ;
  wire \idisplay_dma.dma_done ;
  wire [7:0] \idisplay_dma.pixel_out_x ;
  wire [6:0] \idisplay_dma.pixel_out_y ;
  wire [7:0] \idisplay_dma.hzcountbcdout ;
  wire [63:0] \idisplay_dma.ssbus_dout ;
  localparam n265 = 1'b0;
  wire \imemorymux.ramaccess ;
  wire [63:0] \imemorymux.ssbus_dout ;
  localparam n278 = 1'b0;
  wire \icpu.cpu_done ;
  wire [15:0] \icpu.cpu_export[pc] ;
  wire [7:0] \icpu.cpu_export[rega] ;
  wire [7:0] \icpu.cpu_export[regx] ;
  wire [7:0] \icpu.cpu_export[regy] ;
  wire [7:0] \icpu.cpu_export[regs] ;
  wire [7:0] \icpu.cpu_export[regp] ;
  wire \icpu.cpu_export[flagneg] ;
  wire \icpu.cpu_export[flagovf] ;
  wire \icpu.cpu_export[flagbrk] ;
  wire \icpu.cpu_export[flagdez] ;
  wire \icpu.cpu_export[flagirq] ;
  wire \icpu.cpu_export[flagzer] ;
  wire \icpu.cpu_export[flagcar] ;
  wire \icpu.cpu_export[sleep] ;
  wire \icpu.cpu_export[irqrequest] ;
  wire [7:0] \icpu.cpu_export[opcodebyte_last] ;
  wire [63:0] \icpu.ssbus_dout ;
  localparam n288 = 1'b0;
  localparam n289 = 1'b1;
  localparam n291 = 1'b0;
  wire [7:0] \imath.regbus_dout ;
  wire [63:0] \imath.ssbus_dout ;
  localparam n294 = 1'b0;
  wire [7:0] \ijoypad.regbus_dout ;
  wire [7:0] \iserial.regbus_dout ;
  wire \iserial.comm_tx ;
  wire \iserial.comm_tx_drive ;
  wire [63:0] \iserial.ssbus_dout ;
  localparam n298 = 1'b1;
  localparam n301 = 1'b0;
  wire [7:0] \igpu.regbus_dout ;
  wire \igpu.gpu_idle ;
  wire [7:0] \igpu.fpscountbcdout ;
  wire [63:0] \igpu.ssbus_dout ;
  localparam n305 = 1'b0;
  localparam n311 = 1'b0;
  wire [7:0] \isound.regbus_dout ;
  wire [15:0] \isound.audio_l ;
  wire [15:0] \isound.audio_r ;
  wire [63:0] \isound.ssbus_dout ;
  localparam n313 = 1'b0;
  localparam n317 = 1'b0;
  wire [71:0] n319;
  reg [15:0] n323;
  reg [1:0] n324;
  reg [2:0] n325;
  reg [7:0] n326;
  reg [7:0] n327;
  reg [7:0] n328;
  reg [7:0] n329;
  reg n330;
  reg n331;
  reg n332;
  assign boot_addr = n71; //(module output)
  assign mapctl = n78; //(module output)
  assign sysctl_wr = n130; //(module output)
  assign sysctl0 = n132; //(module output)
  assign iodat1 = n133; //(module output)
  assign cart_valid = n160; //(module output)
  assign cart_bank = bank; //(module output)
  assign audio_l = \isound.audio_l ; //(module output)
  assign audio_r = \isound.audio_r ; //(module output)
  assign pixel_addr = pixel_dma_addr; //(module output)
  assign pixel_data = pixel_dma_data; //(module output)
  assign pixel_we = n52; //(module output)
  assign trace_req = n215; //(module output)
  assign trace_read = bus_rnw; //(module output)
  assign trace_done = n216; //(module output)
  assign trace_sleep = cpu_sleep; //(module output)
  assign trace_addr = bus_addr; //(module output)
  assign trace_data = n217; //(module output)
  assign trace_gpu_we = n221; //(module output)
  assign trace_gpu_addr = gpu_ram_address; //(module output)
  assign trace_gpu_data = gpuram_datawrite; //(module output)
  // lynx_machine:38
  assign regbus_rst = reset;
  // lynx_machine:39
  assign regbus_dout = n242;
  // lynx_machine:42
  assign reg_wired_or = n319;
  // lynx_machine:47
  assign cart_wait = waiting;
  // lynx_machine:73
  assign cheatoverwrite = 1'b0;
  // lynx_machine:74
  assign cheatdata = 8'b00000000;
  // lynx_machine:77
  assign bus_request = cpu_bus_request;
  // lynx_machine:78
  assign bus_rnw = cpu_bus_rnw;
  // lynx_machine:79
  assign bus_addr = cpu_bus_addr;
  // lynx_machine:80
  assign bus_datawrite = cpu_bus_datawrite;
  // lynx_machine:91
  assign cpu_bus_dataread = bus_dataread;
  // lynx_machine:92
  assign cpu_bus_done = bus_done;
  // lynx_machine:114
  assign reset = n59;
  // lynx_machine:114
  assign ce = n66;
  // lynx_machine:114
  assign ssbus_rst = reset;
  // lynx_machine:115
  assign ssbus_din = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  // lynx_machine:116
  assign ssbus_adr = 7'b0000000;
  // lynx_machine:122
  assign custom_pcaddr = n323;
  // lynx_machine:123
  assign joyup = n46;
  // lynx_machine:123
  assign joydown = n47;
  // lynx_machine:123
  assign joyleft = n48;
  // lynx_machine:123
  assign joyright = n49;
  // lynx_machine:123
  assign option1 = n43;
  // lynx_machine:123
  assign option2 = n42;
  // lynx_machine:123
  assign keyb = n44;
  // lynx_machine:123
  assign keya = n45;
  // lynx_machine:123
  assign keypause = n41;
  // lynx_machine:125
  assign divider = n324;
  // lynx_machine:127
  assign phase = n325;
  // lynx_machine:128
  assign iodir = n326;
  // lynx_machine:128
  assign iodat = n327;
  // lynx_machine:128
  assign sysctl = n328;
  // lynx_machine:128
  assign readback = n143;
  // lynx_machine:128
  assign result = n329;
  // lynx_machine:129
  assign queued = n330;
  // lynx_machine:129
  assign bank = n331;
  // lynx_machine:129
  assign waiting = n332;
  // lynx_machine:131
  assign n41 = keys[8];
  // lynx_machine:131
  assign n42 = keys[7];
  // lynx_machine:131
  assign n43 = keys[6];
  // lynx_machine:131
  assign n44 = keys[5];
  // lynx_machine:131
  assign n45 = keys[4];
  // lynx_machine:131
  assign n46 = keys[3];
  // lynx_machine:131
  assign n47 = keys[2];
  // lynx_machine:131
  assign n48 = keys[1];
  // lynx_machine:131
  assign n49 = keys[0];
  // lynx_machine:134
  assign n51 = ~reset;
  // lynx_machine:134
  assign n52 = pixel_dma_we & n51;
  // lynx_machine:139
  assign n57 = phase == 3'b100;
  // lynx_machine:139
  assign n58 = n57 & run;
  // lynx_machine:139
  assign n59 = n58 ? 1'b0 : 1'b1;
  // lynx_machine:140
  assign n62 = ~reset;
  // lynx_machine:140
  assign n64 = divider == 2'b11;
  // lynx_machine:140
  assign n65 = n64 & n62;
  // lynx_machine:140
  assign n66 = n65 ? 1'b1 : 1'b0;
  // lynx_machine:143
  assign n70 = phase == 3'b000;
  // lynx_machine:143
  assign n71 = n70 ? 16'b1111111111111100 : n75;
  // lynx_machine:144
  assign n74 = phase != 3'b100;
  // lynx_machine:143
  assign n75 = n74 ? 16'b1111111111111101 : bus_addr;
  // lynx_machine:145
  assign n77 = phase == 3'b100;
  // lynx_machine:145
  assign n78 = n77 ? mapped : 4'b0000;
  // lynx_machine:149
  assign n83 = ~run;
  // lynx_machine:153
  assign n85 = phase == 3'b000;
  // lynx_machine:122
  assign n86 = custom_pcaddr[7:0];
  // lynx_machine:155
  assign n87 = boot_hit ? boot_data : n86;
  // lynx_machine:155
  assign n90 = boot_hit ? 3'b010 : 3'b000;
  // lynx_machine:154
  assign n92 = phase == 3'b001;
  // lynx_machine:122
  assign n93 = custom_pcaddr[15:8];
  // lynx_machine:162
  assign n94 = boot_hit ? boot_data : n93;
  // lynx_machine:162
  assign n97 = boot_hit ? 3'b011 : 3'b000;
  // lynx_machine:161
  assign n99 = phase == 3'b010;
  // lynx_machine:168
  assign n101 = phase == 3'b011;
  // lynx_machine:169
  assign n103 = phase == 3'b100;
  // lynx_machine:152
  assign n104 = {n103, n101, n99, n92, n85};
  // lynx_machine:122
  assign n105 = custom_pcaddr[7:0];
  // lynx_machine:152
  always @*
    case (n104)
      5'b10000: n107 = n105;
      5'b01000: n107 = n105;
      5'b00100: n107 = n105;
      5'b00010: n107 = n87;
      5'b00001: n107 = n105;
      default: n107 = 8'bX;
    endcase
  // lynx_machine:122
  assign n108 = custom_pcaddr[15:8];
  // lynx_machine:152
  always @*
    case (n104)
      5'b10000: n110 = n108;
      5'b01000: n110 = n108;
      5'b00100: n110 = n94;
      5'b00010: n110 = n108;
      5'b00001: n110 = n108;
      default: n110 = 8'bX;
    endcase
  // lynx_machine:152
  always @*
    case (n104)
      5'b10000: n114 = phase;
      5'b01000: n114 = 3'b100;
      5'b00100: n114 = n97;
      5'b00010: n114 = n90;
      5'b00001: n114 = 3'b001;
      default: n114 = 3'bX;
    endcase
  // lynx_machine:149
  assign n115 = {n110, n107};
  // lynx_machine:149
  assign n116 = n83 ? custom_pcaddr : n115;
  // lynx_machine:149
  assign n118 = n83 ? 3'b000 : n114;
  // lynx_machine:172
  assign n120 = divider + 2'b01;
  // lynx_machine:172
  assign n122 = reset ? 2'b00 : n120;
  // lynx_machine:177
  assign n127 = ce & regbus_wren;
  // lynx_machine:177
  assign n129 = regbus_adr == 9'b110000111;
  // lynx_machine:177
  assign n130 = n129 ? n127 : 1'b0;
  // lynx_machine:178
  assign n132 = regbus_din[0];
  // lynx_machine:179
  assign n133 = iodat[1];
  // lynx_machine:180
  assign n134 = iodat[4:0];
  // lynx_machine:180
  assign n135 = iodir[4:0];
  // lynx_machine:180
  assign n136 = n134 & n135;
  // lynx_machine:181
  assign n137 = iodir[4:0];
  // lynx_machine:181
  assign n138 = ~n137;
  // lynx_machine:181
  assign n140 = 5'b11011 & n138;
  // lynx_machine:180
  assign n141 = n136 | n140;
  // lynx_machine:180
  assign n143 = {3'b000, n141};
  // lynx_machine:182
  assign n144 = {22'b0, regbus_adr};  // uext
  // lynx_machine:183
  assign n146 = n144 == 31'b0000000000000000000000110000111;
  // lynx_machine:183
  assign n148 = n144 == 31'b0000000000000000000000110001010;
  // lynx_machine:183
  assign n150 = n144 == 31'b0000000000000000000000110001011;
  // lynx_machine:184
  assign n152 = n144 == 31'b0000000000000000000000010110010;
  // lynx_machine:184
  assign n154 = n144 == 31'b0000000000000000000000010110011;
  // lynx_machine:184
  assign n155 = n152 | n154;
  // lynx_machine:182
  assign n157 = {n155, n150, n148, n146};
  // lynx_machine:182
  always @*
    case (n157)
      4'b1000: n158 = result;
      4'b0100: n158 = readback;
      4'b0010: n158 = iodir;
      4'b0001: n158 = sysctl;
      default: n158 = 8'b00000000;
    endcase
  // lynx_machine:185
  assign n159 = ~reset;
  // lynx_machine:185
  assign n160 = queued & n159;
  // lynx_machine:195
  assign n164 = regbus_wren & ce;
  // lynx_machine:196
  assign n165 = {22'b0, regbus_adr};  // uext
  // lynx_machine:197
  assign n167 = n165 == 31'b0000000000000000000000110000111;
  // lynx_machine:198
  assign n169 = n165 == 31'b0000000000000000000000110001010;
  // lynx_machine:199
  assign n171 = n165 == 31'b0000000000000000000000110001011;
  // lynx_machine:196
  assign n172 = {n171, n169, n167};
  // lynx_machine:196
  always @*
    case (n172)
      3'b100: n173 = iodir;
      3'b010: n173 = regbus_din;
      3'b001: n173 = iodir;
      default: n173 = iodir;
    endcase
  // lynx_machine:196
  always @*
    case (n172)
      3'b100: n174 = regbus_din;
      3'b010: n174 = iodat;
      3'b001: n174 = iodat;
      default: n174 = iodat;
    endcase
  // lynx_machine:196
  always @*
    case (n172)
      3'b100: n175 = sysctl;
      3'b010: n175 = sysctl;
      3'b001: n175 = regbus_din;
      default: n175 = sysctl;
    endcase
  // lynx_machine:195
  assign n176 = n164 ? n173 : iodir;
  // lynx_machine:195
  assign n177 = n164 ? n174 : iodat;
  // lynx_machine:195
  assign n178 = n164 ? n175 : sysctl;
  // lynx_machine:203
  assign n179 = cart_strobe0 | cart_strobe1;
  // lynx_machine:203
  assign n180 = n179 & ce;
  // lynx_machine:203
  assign n182 = n180 ? 1'b1 : queued;
  // lynx_machine:203
  assign n183 = n180 ? cart_strobe1 : bank;
  // lynx_machine:203
  assign n185 = n180 ? 1'b1 : waiting;
  // lynx_machine:206
  assign n186 = cart_ready & queued;
  // lynx_machine:206
  assign n188 = n186 ? 1'b0 : n182;
  // lynx_machine:207
  assign n189 = cart_done & waiting;
  // lynx_machine:207
  assign n190 = n189 ? cart_data : result;
  // lynx_machine:207
  assign n192 = n189 ? 1'b0 : n185;
  // lynx_machine:191
  assign n194 = reset ? 8'b00000000 : n176;
  // lynx_machine:191
  assign n196 = reset ? 8'b00000000 : n177;
  // lynx_machine:191
  assign n198 = reset ? 8'b00000000 : n178;
  // lynx_machine:191
  assign n200 = reset ? 8'b00000000 : n190;
  // lynx_machine:191
  assign n202 = reset ? 1'b0 : n188;
  // lynx_machine:191
  assign n204 = reset ? 1'b0 : n183;
  // lynx_machine:191
  assign n206 = reset ? 1'b0 : n192;
  // lynx_machine:214
  assign n215 = ce & bus_request;
  // lynx_machine:216
  assign n216 = ce & bus_done;
  // lynx_machine:219
  assign n217 = bus_rnw ? bus_dataread : bus_datawrite;
  // lynx_machine:220
  assign n218 = ce & cpu_idle;
  // lynx_machine:220
  assign n219 = ~dma_active;
  // lynx_machine:220
  assign n220 = n218 & n219;
  // lynx_machine:220
  assign n221 = n220 & gpuram_wren;
  // lynx_machine:226
  assign n226 = reg_wired_or[71:64];
  // lynx_machine:228
  assign n227 = reg_wired_or[63:56];
  // lynx_machine:228
  assign n228 = n226 | n227;
  // lynx_machine:228
  assign n229 = reg_wired_or[55:48];
  // lynx_machine:228
  assign n230 = n228 | n229;
  // lynx_machine:228
  assign n231 = reg_wired_or[47:40];
  // lynx_machine:228
  assign n232 = n230 | n231;
  // lynx_machine:228
  assign n233 = reg_wired_or[39:32];
  // lynx_machine:228
  assign n234 = n232 | n233;
  // lynx_machine:228
  assign n235 = reg_wired_or[31:24];
  // lynx_machine:228
  assign n236 = n234 | n235;
  // lynx_machine:228
  assign n237 = reg_wired_or[23:16];
  // lynx_machine:228
  assign n238 = n236 | n237;
  // lynx_machine:228
  assign n239 = reg_wired_or[15:8];
  // lynx_machine:228
  assign n240 = n238 | n239;
  // lynx_machine:228
  assign n241 = reg_wired_or[7:0];
  // lynx_machine:228
  assign n242 = n240 | n241;
  // lynx_machine:233
  lynx_dummyregs idummyregs (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .regbus_dout(\idummyregs.regbus_dout ));
  // lynx_machine:248
  lynx_timer itimer (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .fastforward(1'b0),
    .turbo(1'b0),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .irq_serial(irq_serial),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(1'b0),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\itimer.regbus_dout ),
    .irq_out(irq_request),
    .irq_clr(irq_clear),
    .displayline(displayline),
    .frameend(frameend),
    .serialnewtx(serialnewtx),
    .countup7(countup7),
    .debugout(),
    .debugout16(),
    .ssbus_dout());
  // lynx_machine:283
  lynx_display_dma idisplay_dma (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .cpu_idle(cpu_idle),
    .displayline(displayline),
    .frameend(frameend),
    .ram_dataread(dmagpu_ram_dataread),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(1'b0),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\idisplay_dma.regbus_dout ),
    .dma_active(dma_active),
    .dma_done(),
    .ram_address(dma_ram_address),
    .pixel_out_addr(pixel_dma_addr),
    .pixel_out_data(pixel_dma_data),
    .pixel_out_we(pixel_dma_we),
    .pixel_out_x(),
    .pixel_out_y(),
    .hzcountbcdout(),
    .ssbus_dout());
  // lynx_machine:331
  lynx_memorymux imemorymux (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .bus_request(bus_request),
    .bus_rnw(bus_rnw),
    .bus_addr(bus_addr),
    .bus_datawrite(bus_datawrite),
    .cheatoverwrite(cheatoverwrite),
    .cheatdata(cheatdata),
    .regbus_dout(regbus_dout),
    .cpu_idle(cpu_idle),
    .dma_active(dma_active),
    .dma_ram_address(dma_ram_address),
    .gpu_ram_address(gpu_ram_address),
    .gpuram_datawrite(gpuram_datawrite),
    .gpuram_wren(gpuram_wren),
    .cart_wait(cart_wait),
    .rom_data(boot_data),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(1'b0),
    .ssbus_rst(ssbus_rst),
    .bus_dataread(bus_dataread),
    .bus_done(bus_done),
    .ramaccess(),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .dmagpuram_dataread(dmagpu_ram_dataread),
    .cart_strobe0(cart_strobe0),
    .cart_strobe1(cart_strobe1),
    .serdat_read(serdat_read),
    .mapctl(mapped),
    .ssbus_dout());
  // lynx_machine:377
  lynx_cpu icpu (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .dma_active(dma_active),
    .cpu_sleep(cpu_sleep),
    .bus_dataread(cpu_bus_dataread),
    .bus_done(cpu_bus_done),
    .irqrequest_in(irq_request),
    .irqclear_in(irq_clear),
    .load_savestate(1'b0),
    .custom_pcaddr(custom_pcaddr),
    .custom_pcuse(1'b1),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(1'b0),
    .ssbus_rst(ssbus_rst),
    .cpu_idle(cpu_idle),
    .bus_request(cpu_bus_request),
    .bus_rnw(cpu_bus_rnw),
    .bus_addr(cpu_bus_addr),
    .bus_datawrite(cpu_bus_datawrite),
    .irqdisabled(irqdisabled),
    .irqpending(irqpending),
    .irqfinish(irqfinish),
    .cpu_done(),
    .\cpu_export[pc] (),
    .\cpu_export[rega] (),
    .\cpu_export[regx] (),
    .\cpu_export[regy] (),
    .\cpu_export[regs] (),
    .\cpu_export[regp] (),
    .\cpu_export[flagneg] (),
    .\cpu_export[flagovf] (),
    .\cpu_export[flagbrk] (),
    .\cpu_export[flagdez] (),
    .\cpu_export[flagirq] (),
    .\cpu_export[flagzer] (),
    .\cpu_export[flagcar] (),
    .\cpu_export[sleep] (),
    .\cpu_export[irqrequest] (),
    .\cpu_export[opcodebyte_last] (),
    .ssbus_dout());
  // lynx_machine:416
  lynx_math imath (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(1'b0),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\imath.regbus_dout ),
    .ssbus_dout());
  // lynx_machine:437
  lynx_joypad ijoypad (
    .clk(clk),
    .joyup(joyup),
    .joydown(joydown),
    .joyleft(joyleft),
    .joyright(joyright),
    .option1(option1),
    .option2(option2),
    .keyb(keyb),
    .keya(keya),
    .keypause(keypause),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .regbus_dout(\ijoypad.regbus_dout ));
  // lynx_machine:460
  lynx_serial iserial (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .serdat_read(serdat_read),
    .serialnewtx(serialnewtx),
    .comm_rx(1'b1),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(1'b0),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\iserial.regbus_dout ),
    .comm_tx(),
    .comm_tx_drive(),
    .irq_serial(irq_serial),
    .ssbus_dout());
  // lynx_machine:489
  lynx_gpu_c4ea21bb36 igpu (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .cpu_idle(cpu_idle),
    .dma_active(dma_active),
    .load_savestate(1'b0),
    .irqrequest_in(irq_request),
    .irqdisabled(irqdisabled),
    .irqpending(irqpending),
    .irqfinish(irqfinish),
    .ram_dataread(dmagpu_ram_dataread),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(1'b0),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\igpu.regbus_dout ),
    .cpu_sleep(cpu_sleep),
    .gpu_idle(),
    .ram_address(gpu_ram_address),
    .ram_datawrite(gpuram_datawrite),
    .ram_wren(gpuram_wren),
    .fpscountbcdout(),
    .ssbus_dout());
  // lynx_machine:533
  lynx_sound isound (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .turbo(1'b0),
    .regbus_din(regbus_din),
    .regbus_adr(regbus_adr),
    .regbus_wren(regbus_wren),
    .regbus_rst(regbus_rst),
    .countup7(countup7),
    .ssbus_din(ssbus_din),
    .ssbus_adr(ssbus_adr),
    .ssbus_wren(1'b0),
    .ssbus_rst(ssbus_rst),
    .regbus_dout(\isound.regbus_dout ),
    .audio_l(\isound.audio_l ),
    .audio_r(\isound.audio_r ),
    .ssbus_dout());
  // lynx_machine:42
  assign n319 = {\idummyregs.regbus_dout , n158, \itimer.regbus_dout , \idisplay_dma.regbus_dout , \imath.regbus_dout , \ijoypad.regbus_dout , \iserial.regbus_dout , \igpu.regbus_dout , \isound.regbus_dout };
  // lynx_machine:148
  always @(posedge clk)
    n323 <= n116;
  initial
    n323 = 16'b0000000000000000;
  // lynx_machine:148
  always @(posedge clk)
    n324 <= n122;
  initial
    n324 = 2'b00;
  // lynx_machine:148
  always @(posedge clk)
    n325 <= n118;
  initial
    n325 = 3'b000;
  // lynx_machine:190
  always @(posedge clk)
    n326 <= n194;
  initial
    n326 = 8'b00000000;
  // lynx_machine:190
  always @(posedge clk)
    n327 <= n196;
  initial
    n327 = 8'b00000000;
  // lynx_machine:190
  always @(posedge clk)
    n328 <= n198;
  initial
    n328 = 8'b00000000;
  // lynx_machine:190
  always @(posedge clk)
    n329 <= n200;
  initial
    n329 = 8'b00000000;
  // lynx_machine:190
  always @(posedge clk)
    n330 <= n202;
  initial
    n330 = 1'b0;
  // lynx_machine:190
  always @(posedge clk)
    n331 <= n204;
  initial
    n331 = 1'b0;
  // lynx_machine:190
  always @(posedge clk)
    n332 <= n206;
  initial
    n332 = 1'b0;
endmodule
