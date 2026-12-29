// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module vpd_sprite_shifter_Bbehavioral
  (input  clk_sys,
   input  ce_pix,
   input  [7:0] x,
   input  [7:0] spr_x,
   input  load,
   input  x248,
   input  x224,
   input  m4,
   input  wide_n,
   input  [7:0] spr_d0,
   input  [7:0] spr_d1,
   input  [7:0] spr_d2,
   input  [7:0] spr_d3,
   output [3:0] color,
   output active,
   input  ss_regs_set);
  wire wideclock;
  wire [7:0] shift0;
  wire [7:0] shift1;
  wire [7:0] shift2;
  wire [7:0] shift3;
  wire n24995;
  wire n24996;
  wire n24997;
  wire n24998;
  wire n24999;
  wire n25000;
  wire n25001;
  wire n25002;
  wire n25003;
  wire [7:0] n25005;
  wire n25006;
  wire n25007;
  wire n25009;
  wire n25010;
  wire n25011;
  wire n25012;
  wire [6:0] n25013;
  wire [6:0] n25015;
  wire [7:0] n25017;
  wire n25018;
  wire n25019;
  wire [7:0] n25020;
  wire [6:0] n25021;
  wire [7:0] n25023;
  wire [6:0] n25024;
  wire [7:0] n25026;
  wire [7:0] n25027;
  wire [7:0] n25028;
  wire [7:0] n25029;
  wire [7:0] n25030;
  wire n25031;
  wire n25032;
  wire n25034;
  wire [7:0] n25035;
  wire [7:0] n25036;
  wire [7:0] n25037;
  wire [7:0] n25038;
  wire n25039;
  wire [7:0] n25040;
  wire [7:0] n25041;
  wire [7:0] n25042;
  wire [7:0] n25043;
  wire n25045;
  wire [7:0] n25047;
  wire [7:0] n25049;
  wire [7:0] n25051;
  wire [7:0] n25053;
  wire n25062;
  wire n25063;
  wire [1:0] n25064;
  wire n25065;
  wire [2:0] n25066;
  wire n25067;
  wire [3:0] n25068;
  wire n25069;
  wire n25070;
  wire n25071;
  wire n25072;
  wire n25073;
  wire n25074;
  wire n25075;
  wire n25076;
  wire [3:0] n25077;
  wire [3:0] n25079;
  wire n25080;
  wire [3:0] n25081;
  wire n25082;
  reg n25084;
  reg [7:0] n25085;
  reg [7:0] n25086;
  reg [7:0] n25087;
  reg [7:0] n25088;
  assign color = n25081; //(module output)
  assign active = n25082; //(module output)
  // upstream/rtl/vdp_sprite_shifter:28
  assign wideclock = n25084;
  // upstream/rtl/vdp_sprite_shifter:29
  assign shift0 = n25085;
  // upstream/rtl/vdp_sprite_shifter:30
  assign shift1 = n25086;
  // upstream/rtl/vdp_sprite_shifter:31
  assign shift2 = n25087;
  // upstream/rtl/vdp_sprite_shifter:32
  assign shift3 = n25088;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n24995 = spr_x == x;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n24996 = spr_d3[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:49
  assign n24997 = ~n24996;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n24998 = m4 | n24997;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n24999 = n24998 & load;
  // upstream/rtl/vdp_sprite_shifter:50
  assign n25000 = spr_d3[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:50
  assign n25001 = n25000 & x224;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n25002 = n24999 | n25001;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n25003 = n25002 & n24995;
  // upstream/rtl/vdp_sprite_shifter:51
  assign n25005 = x + 8'b00001000;
  // upstream/rtl/vdp_sprite_shifter:51
  assign n25006 = spr_x == n25005;
  // upstream/rtl/vdp_sprite_shifter:51
  assign n25007 = x248 & n25006;
  // upstream/rtl/vdp_sprite_shifter:51
  assign n25009 = spr_x != 8'b11111111;
  // upstream/rtl/vdp_sprite_shifter:51
  assign n25010 = n25009 & n25007;
  // upstream/rtl/vdp_sprite_shifter:50
  assign n25011 = n25003 | n25010;
  // upstream/rtl/vdp_sprite_shifter:58
  assign n25012 = wide_n | wideclock;
  // upstream/rtl/vdp_sprite_shifter:59
  assign n25013 = shift0[6:0]; // extract
  // upstream/rtl/vdp_sprite_shifter:62
  assign n25015 = shift3[6:0]; // extract
  // upstream/rtl/vdp_sprite_shifter:62
  assign n25017 = {n25015, 1'b0};
  // upstream/rtl/vdp_sprite_shifter:64
  assign n25018 = shift1[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:60
  assign n25019 = m4 ? 1'b0 : n25018;
  // upstream/rtl/vdp_sprite_shifter:58
  assign n25020 = n25031 ? n25017 : shift3;
  // upstream/rtl/vdp_sprite_shifter:66
  assign n25021 = shift1[6:0]; // extract
  // upstream/rtl/vdp_sprite_shifter:66
  assign n25023 = {n25021, 1'b0};
  // upstream/rtl/vdp_sprite_shifter:67
  assign n25024 = shift2[6:0]; // extract
  // upstream/rtl/vdp_sprite_shifter:67
  assign n25026 = {n25024, 1'b0};
  // upstream/rtl/vdp_sprite_shifter:58
  assign n25027 = {n25013, n25019};
  // upstream/rtl/vdp_sprite_shifter:58
  assign n25028 = n25012 ? n25027 : shift0;
  // upstream/rtl/vdp_sprite_shifter:58
  assign n25029 = n25012 ? n25023 : shift1;
  // upstream/rtl/vdp_sprite_shifter:58
  assign n25030 = n25012 ? n25026 : shift2;
  // upstream/rtl/vdp_sprite_shifter:58
  assign n25031 = m4 & n25012;
  // upstream/rtl/vdp_sprite_shifter:69
  assign n25032 = ~wideclock;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n25034 = n25011 ? 1'b0 : n25032;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n25035 = n25011 ? spr_d0 : n25028;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n25036 = n25011 ? spr_d1 : n25029;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n25037 = n25011 ? spr_d2 : n25030;
  // upstream/rtl/vdp_sprite_shifter:49
  assign n25038 = n25011 ? spr_d3 : n25020;
  // upstream/rtl/vdp_sprite_shifter:44
  assign n25039 = ce_pix ? n25034 : wideclock;
  // upstream/rtl/vdp_sprite_shifter:44
  assign n25040 = ce_pix ? n25035 : shift0;
  // upstream/rtl/vdp_sprite_shifter:44
  assign n25041 = ce_pix ? n25036 : shift1;
  // upstream/rtl/vdp_sprite_shifter:44
  assign n25042 = ce_pix ? n25037 : shift2;
  // upstream/rtl/vdp_sprite_shifter:44
  assign n25043 = ce_pix ? n25038 : shift3;
  // upstream/rtl/vdp_sprite_shifter:38
  assign n25045 = ss_regs_set ? 1'b0 : n25039;
  // upstream/rtl/vdp_sprite_shifter:38
  assign n25047 = ss_regs_set ? 8'b00000000 : n25040;
  // upstream/rtl/vdp_sprite_shifter:38
  assign n25049 = ss_regs_set ? 8'b00000000 : n25041;
  // upstream/rtl/vdp_sprite_shifter:38
  assign n25051 = ss_regs_set ? 8'b00000000 : n25042;
  // upstream/rtl/vdp_sprite_shifter:38
  assign n25053 = ss_regs_set ? 8'b00000000 : n25043;
  // upstream/rtl/vdp_sprite_shifter:77
  assign n25062 = shift3[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:77
  assign n25063 = shift2[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:77
  assign n25064 = {n25062, n25063};
  // upstream/rtl/vdp_sprite_shifter:77
  assign n25065 = shift1[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:77
  assign n25066 = {n25064, n25065};
  // upstream/rtl/vdp_sprite_shifter:77
  assign n25067 = shift0[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:77
  assign n25068 = {n25066, n25067};
  // upstream/rtl/vdp_sprite_shifter:78
  assign n25069 = shift3[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:78
  assign n25070 = shift2[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:78
  assign n25071 = n25069 | n25070;
  // upstream/rtl/vdp_sprite_shifter:78
  assign n25072 = shift1[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:78
  assign n25073 = n25071 | n25072;
  // upstream/rtl/vdp_sprite_shifter:78
  assign n25074 = shift0[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:78
  assign n25075 = n25073 | n25074;
  // upstream/rtl/vdp_sprite_shifter:80
  assign n25076 = shift0[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:81
  assign n25077 = shift3[3:0]; // extract
  // upstream/rtl/vdp_sprite_shifter:80
  assign n25079 = n25076 ? n25077 : 4'b0000;
  // upstream/rtl/vdp_sprite_shifter:85
  assign n25080 = shift0[7]; // extract
  // upstream/rtl/vdp_sprite_shifter:76
  assign n25081 = m4 ? n25068 : n25079;
  // upstream/rtl/vdp_sprite_shifter:76
  assign n25082 = m4 ? n25075 : n25080;
  // upstream/rtl/vdp_sprite_shifter:37
  always @(posedge clk_sys)
    n25084 <= n25045;
  initial
    n25084 = 1'b0;
  // upstream/rtl/vdp_sprite_shifter:37
  always @(posedge clk_sys)
    n25085 <= n25047;
  initial
    n25085 = 8'b00000000;
  // upstream/rtl/vdp_sprite_shifter:37
  always @(posedge clk_sys)
    n25086 <= n25049;
  initial
    n25086 = 8'b00000000;
  // upstream/rtl/vdp_sprite_shifter:37
  always @(posedge clk_sys)
    n25087 <= n25051;
  initial
    n25087 = 8'b00000000;
  // upstream/rtl/vdp_sprite_shifter:37
  always @(posedge clk_sys)
    n25088 <= n25053;
  initial
    n25088 = 8'b00000000;
endmodule
