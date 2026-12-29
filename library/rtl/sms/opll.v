// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module opll_Brtl
  (input  xin,
   output xout,
   input  xena,
   input  [7:0] d,
   input  a,
   input  cs_n,
   input  we_n,
   input  ic_n,
   output [13:0] mixout,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire reset;
  wire [7:0] opllptr;
  wire [7:0] oplldat;
  wire opllwr;
  wire am;
  wire pm;
  wire wf;
  wire [6:0] tl;
  wire [2:0] fb;
  wire [3:0] ar;
  wire [3:0] dr;
  wire [3:0] sl;
  wire [3:0] rr;
  wire [3:0] ml;
  wire [8:0] fnum;
  wire [2:0] blk;
  wire [3:0] rks;
  wire key;
  wire rhythm;
  wire noise;
  wire [17:0] pgout;
  wire [12:0] egout;
  wire [13:0] opout;
  wire [3:0] faddr;
  wire [4:0] maddr;
  wire [9:0] fdata;
  wire [9:0] mdata;
  wire [4:0] slot;
  wire [4:0] slot2;
  wire [4:0] slot5;
  wire [4:0] slot8;
  wire [1:0] stage;
  wire [1:0] stage2;
  wire [1:0] stage5;
  wire [1:0] stage8;
  wire [31:0] ss_local_data;
  wire [31:0] ss_s0_data;
  wire ss_s0_ready;
  wire [31:0] ss_s2_data;
  wire ss_s2_ready;
  wire [31:0] ss_s5_data;
  wire ss_s5_ready;
  wire [31:0] ss_s8_data;
  wire ss_s8_ready;
  wire [31:0] ss_ct_data;
  wire ss_ct_ready;
  wire [31:0] ss_eg_data;
  wire ss_eg_ready;
  wire [31:0] ss_pg_data;
  wire ss_pg_ready;
  wire [31:0] ss_op_data;
  wire ss_op_ready;
  wire [31:0] ss_og_data;
  wire ss_og_ready;
  wire [31:0] ss_tm_data;
  wire ss_tm_ready;
  wire n3814;
  wire n3822;
  wire n3823;
  wire [31:0] n3824;
  wire n3826;
  reg [7:0] n3828;
  reg [7:0] n3830;
  reg n3832;
  wire [16:0] n3833;
  wire [16:0] n3835;
  wire [31:0] n3836;
  wire [7:0] n3837;
  wire [7:0] n3838;
  wire n3839;
  wire n3841;
  reg [7:0] n3842;
  reg [7:0] n3843;
  reg n3844;
  wire [7:0] n3848;
  wire [7:0] n3849;
  wire n3850;
  wire n3854;
  wire n3855;
  wire n3856;
  wire [16:0] n3861;
  localparam [31:0] n3862 = 32'b00000000000000000000000000000000;
  wire [14:0] n3863;
  wire [31:0] n3864;
  wire n3865;
  wire n3866;
  wire n3867;
  wire n3868;
  wire n3869;
  wire n3870;
  wire n3871;
  wire n3872;
  wire n3873;
  wire n3874;
  wire [7:0] n3875;
  wire n3877;
  wire [7:0] n3878;
  wire [7:0] n3879;
  wire n3881;
  wire n3882;
  wire [7:0] n3883;
  wire n3884;
  wire n3885;
  wire n3886;
  wire n3887;
  wire [4:0] s0_n3909;
  wire [1:0] s0_n3910;
  wire [31:0] s0_n3911;
  wire s0_n3912;
  wire [4:0] s2_n3921;
  wire [1:0] s2_n3922;
  wire [31:0] s2_n3923;
  wire s2_n3924;
  wire [4:0] s5_n3933;
  wire [1:0] s5_n3934;
  wire [31:0] s5_n3935;
  wire s5_n3936;
  wire [4:0] s8_n3945;
  wire [1:0] s8_n3946;
  wire [31:0] s8_n3947;
  wire s8_n3948;
  wire ct_n3957;
  wire ct_n3958;
  wire ct_n3959;
  wire [3:0] ct_n3960;
  wire [6:0] ct_n3961;
  wire [2:0] ct_n3962;
  wire [3:0] ct_n3963;
  wire [3:0] ct_n3964;
  wire [3:0] ct_n3965;
  wire [3:0] ct_n3966;
  wire [2:0] ct_n3967;
  wire [8:0] ct_n3968;
  wire [3:0] ct_n3969;
  wire ct_n3970;
  wire ct_n3971;
  wire [31:0] ct_n3972;
  wire ct_n3973;
  wire [12:0] eg_n4008;
  wire [31:0] eg_n4009;
  wire eg_n4010;
  wire pg_n4017;
  wire [17:0] pg_n4018;
  wire [31:0] pg_n4019;
  wire pg_n4020;
  wire [3:0] op_n4029;
  wire [13:0] op_n4030;
  wire [31:0] op_n4031;
  wire op_n4032;
  wire n4034;
  wire [8:0] n4035;
  wire [9:0] og_n4043;
  wire [9:0] og_n4044;
  wire [31:0] og_n4045;
  wire og_n4046;
  wire \og.fdata[sign] ;
  wire [8:0] \og.fdata[value] ;
  wire \og.mdata[sign] ;
  wire [8:0] \og.mdata[value] ;
  wire [9:0] n4047;
  wire [9:0] n4049;
  wire [4:0] tm_n4057;
  wire [13:0] tm_n4058;
  wire [31:0] tm_n4059;
  wire tm_n4060;
  wire n4062;
  wire [8:0] n4063;
  wire [31:0] n4071;
  wire [31:0] n4072;
  wire [31:0] n4073;
  wire [31:0] n4074;
  wire [31:0] n4075;
  wire [31:0] n4076;
  wire [31:0] n4077;
  wire [31:0] n4078;
  wire [31:0] n4079;
  wire [31:0] n4080;
  wire n4082;
  wire n4083;
  wire n4084;
  wire n4085;
  wire n4086;
  wire n4087;
  wire n4088;
  wire n4089;
  wire n4090;
  wire n4091;
  reg [7:0] n4095;
  wire n4096;
  wire [7:0] n4097;
  reg [7:0] n4098;
  reg n4099;
  reg [31:0] n4100;
  assign xout = xin; //(module output)
  assign mixout = tm_n4058; //(module output)
  assign ss_rdata = n4080; //(module output)
  assign ss_initialized = n4091; //(module output)
  // upstream/rtl/VM2413/opll:277
  assign reset = n3814; // (signal)
  // upstream/rtl/VM2413/opll:279
  assign opllptr = n4095; // (signal)
  // upstream/rtl/VM2413/opll:280
  assign oplldat = n4098; // (signal)
  // upstream/rtl/VM2413/opll:281
  assign opllwr = n4099; // (signal)
  // upstream/rtl/VM2413/opll:283
  assign am = ct_n3957; // (signal)
  // upstream/rtl/VM2413/opll:284
  assign pm = ct_n3958; // (signal)
  // upstream/rtl/VM2413/opll:285
  assign wf = ct_n3959; // (signal)
  // upstream/rtl/VM2413/opll:286
  assign tl = ct_n3961; // (signal)
  // upstream/rtl/VM2413/opll:287
  assign fb = ct_n3962; // (signal)
  // upstream/rtl/VM2413/opll:288
  assign ar = ct_n3963; // (signal)
  // upstream/rtl/VM2413/opll:289
  assign dr = ct_n3964; // (signal)
  // upstream/rtl/VM2413/opll:290
  assign sl = ct_n3965; // (signal)
  // upstream/rtl/VM2413/opll:291
  assign rr = ct_n3966; // (signal)
  // upstream/rtl/VM2413/opll:292
  assign ml = ct_n3960; // (signal)
  // upstream/rtl/VM2413/opll:293
  assign fnum = ct_n3968; // (signal)
  // upstream/rtl/VM2413/opll:294
  assign blk = ct_n3967; // (signal)
  // upstream/rtl/VM2413/opll:295
  assign rks = ct_n3969; // (signal)
  // upstream/rtl/VM2413/opll:296
  assign key = ct_n3970; // (signal)
  // upstream/rtl/VM2413/opll:298
  assign rhythm = ct_n3971; // (signal)
  // upstream/rtl/VM2413/opll:300
  assign noise = pg_n4017; // (signal)
  // upstream/rtl/VM2413/opll:301
  assign pgout = pg_n4018; // (signal)
  // upstream/rtl/VM2413/opll:303
  assign egout = eg_n4008; // (signal)
  // upstream/rtl/VM2413/opll:305
  assign opout = op_n4030; // (signal)
  // upstream/rtl/VM2413/opll:308
  assign faddr = op_n4029; // (signal)
  // upstream/rtl/VM2413/opll:309
  assign maddr = tm_n4057; // (signal)
  // upstream/rtl/VM2413/opll:310
  assign fdata = og_n4043; // (signal)
  // upstream/rtl/VM2413/opll:311
  assign mdata = og_n4044; // (signal)
  // upstream/rtl/VM2413/opll:316
  assign slot = s0_n3909; // (signal)
  // upstream/rtl/VM2413/opll:317
  assign slot2 = s2_n3921; // (signal)
  // upstream/rtl/VM2413/opll:318
  assign slot5 = s5_n3933; // (signal)
  // upstream/rtl/VM2413/opll:319
  assign slot8 = s8_n3945; // (signal)
  // upstream/rtl/VM2413/opll:320
  assign stage = s0_n3910; // (signal)
  // upstream/rtl/VM2413/opll:321
  assign stage2 = s2_n3922; // (signal)
  // upstream/rtl/VM2413/opll:322
  assign stage5 = s5_n3934; // (signal)
  // upstream/rtl/VM2413/opll:323
  assign stage8 = s8_n3946; // (signal)
  // upstream/rtl/VM2413/opll:325
  assign ss_local_data = n4100;
  initial
    n4100 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/opll:326
  assign ss_s0_data = s0_n3911; // (signal)
  // upstream/rtl/VM2413/opll:327
  assign ss_s0_ready = s0_n3912; // (signal)
  // upstream/rtl/VM2413/opll:328
  assign ss_s2_data = s2_n3923; // (signal)
  // upstream/rtl/VM2413/opll:329
  assign ss_s2_ready = s2_n3924; // (signal)
  // upstream/rtl/VM2413/opll:330
  assign ss_s5_data = s5_n3935; // (signal)
  // upstream/rtl/VM2413/opll:331
  assign ss_s5_ready = s5_n3936; // (signal)
  // upstream/rtl/VM2413/opll:332
  assign ss_s8_data = s8_n3947; // (signal)
  // upstream/rtl/VM2413/opll:333
  assign ss_s8_ready = s8_n3948; // (signal)
  // upstream/rtl/VM2413/opll:334
  assign ss_ct_data = ct_n3972; // (signal)
  // upstream/rtl/VM2413/opll:335
  assign ss_ct_ready = ct_n3973; // (signal)
  // upstream/rtl/VM2413/opll:336
  assign ss_eg_data = eg_n4009; // (signal)
  // upstream/rtl/VM2413/opll:337
  assign ss_eg_ready = eg_n4010; // (signal)
  // upstream/rtl/VM2413/opll:338
  assign ss_pg_data = pg_n4019; // (signal)
  // upstream/rtl/VM2413/opll:339
  assign ss_pg_ready = pg_n4020; // (signal)
  // upstream/rtl/VM2413/opll:340
  assign ss_op_data = op_n4031; // (signal)
  // upstream/rtl/VM2413/opll:341
  assign ss_op_ready = op_n4032; // (signal)
  // upstream/rtl/VM2413/opll:342
  assign ss_og_data = og_n4045; // (signal)
  // upstream/rtl/VM2413/opll:343
  assign ss_og_ready = og_n4046; // (signal)
  // upstream/rtl/VM2413/opll:344
  assign ss_tm_data = tm_n4059; // (signal)
  // upstream/rtl/VM2413/opll:345
  assign ss_tm_ready = tm_n4060; // (signal)
  // upstream/rtl/VM2413/opll:350
  assign n3814 = ~ic_n;
  // upstream/rtl/VM2413/opll:369
  assign n3822 = ss_read | ss_write;
  // upstream/rtl/VM2413/opll:369
  assign n3823 = n3822 & ss_hold;
  // upstream/rtl/VM2413/opll:375
  assign n3824 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/opll:376
  assign n3826 = n3824 == 32'b00000000000000000000000001001101;
  // upstream/rtl/VM2413/opll:375
  always @*
    case (n3826)
      1'b1: n3828 = opllptr;
      default: n3828 = 8'b00000000;
    endcase
  // upstream/rtl/VM2413/opll:375
  always @*
    case (n3826)
      1'b1: n3830 = oplldat;
      default: n3830 = 8'b00000000;
    endcase
  // upstream/rtl/VM2413/opll:375
  always @*
    case (n3826)
      1'b1: n3832 = opllwr;
      default: n3832 = 1'b0;
    endcase
  // upstream/rtl/VM2413/opll:374
  assign n3833 = {n3832, n3830, n3828};
  // upstream/rtl/VM2413/opll:374
  assign n3835 = ss_read ? n3833 : 17'b00000000000000000;
  // upstream/rtl/VM2413/opll:383
  assign n3836 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/opll:385
  assign n3837 = ss_wdata[7:0]; // extract
  // upstream/rtl/VM2413/opll:387
  assign n3838 = ss_wdata[15:8]; // extract
  // upstream/rtl/VM2413/opll:389
  assign n3839 = ss_wdata[16]; // extract
  // upstream/rtl/VM2413/opll:384
  assign n3841 = n3836 == 32'b00000000000000000000000001001101;
  // upstream/rtl/VM2413/opll:383
  always @*
    case (n3841)
      1'b1: n3842 = n3837;
      default: n3842 = opllptr;
    endcase
  // upstream/rtl/VM2413/opll:383
  always @*
    case (n3841)
      1'b1: n3843 = n3838;
      default: n3843 = oplldat;
    endcase
  // upstream/rtl/VM2413/opll:383
  always @*
    case (n3841)
      1'b1: n3844 = n3839;
      default: n3844 = opllwr;
    endcase
  // upstream/rtl/VM2413/opll:369
  assign n3848 = n3854 ? n3842 : opllptr;
  // upstream/rtl/VM2413/opll:369
  assign n3849 = n3855 ? n3843 : oplldat;
  // upstream/rtl/VM2413/opll:369
  assign n3850 = n3856 ? n3844 : opllwr;
  // upstream/rtl/VM2413/opll:369
  assign n3854 = ss_write & n3823;
  // upstream/rtl/VM2413/opll:369
  assign n3855 = ss_write & n3823;
  // upstream/rtl/VM2413/opll:369
  assign n3856 = ss_write & n3823;
  // upstream/rtl/VM2413/opll:369
  assign n3861 = n3823 ? n3835 : 17'b00000000000000000;
  // upstream/rtl/VM2413/opll:358
  assign n3863 = n3862[31:17]; // extract
  // upstream/rtl/VM2413/opll:358
  assign n3864 = {n3863, n3861};
  // upstream/rtl/VM2413/opll:396
  assign n3865 = ~ss_hold;
  // upstream/rtl/VM2413/opll:399
  assign n3866 = ~cs_n;
  // upstream/rtl/VM2413/opll:399
  assign n3867 = ~we_n;
  // upstream/rtl/VM2413/opll:399
  assign n3868 = n3867 & n3866;
  // upstream/rtl/VM2413/opll:399
  assign n3869 = ~a;
  // upstream/rtl/VM2413/opll:399
  assign n3870 = n3869 & n3868;
  // upstream/rtl/VM2413/opll:402
  assign n3871 = ~cs_n;
  // upstream/rtl/VM2413/opll:402
  assign n3872 = ~we_n;
  // upstream/rtl/VM2413/opll:402
  assign n3873 = n3872 & n3871;
  // upstream/rtl/VM2413/opll:402
  assign n3874 = a & n3873;
  // upstream/rtl/VM2413/opll:402
  assign n3875 = n3874 ? d : n3849;
  // upstream/rtl/VM2413/opll:402
  assign n3877 = n3874 ? 1'b1 : n3850;
  // upstream/rtl/VM2413/opll:396
  assign n3878 = n3885 ? d : n3848;
  // upstream/rtl/VM2413/opll:399
  assign n3879 = n3870 ? n3849 : n3875;
  // upstream/rtl/VM2413/opll:399
  assign n3881 = n3870 ? 1'b0 : n3877;
  // upstream/rtl/VM2413/opll:398
  assign n3882 = n3870 & xena;
  // upstream/rtl/VM2413/opll:396
  assign n3883 = n3886 ? n3879 : n3849;
  // upstream/rtl/VM2413/opll:396
  assign n3884 = n3887 ? n3881 : n3850;
  // upstream/rtl/VM2413/opll:396
  assign n3885 = n3882 & n3865;
  // upstream/rtl/VM2413/opll:396
  assign n3886 = xena & n3865;
  // upstream/rtl/VM2413/opll:396
  assign n3887 = xena & n3865;
  // upstream/rtl/VM2413/opll:414
  slotcounter_Brtl_0 s0 (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .slot(s0_n3909),
    .stage(s0_n3910),
    .ss_rdata(s0_n3911),
    .ss_initialized(s0_n3912));
  // upstream/rtl/VM2413/opll:427
  slotcounter_Brtl_2 s2 (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .slot(s2_n3921),
    .stage(s2_n3922),
    .ss_rdata(s2_n3923),
    .ss_initialized(s2_n3924));
  // upstream/rtl/VM2413/opll:440
  slotcounter_Brtl_5 s5 (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .slot(s5_n3933),
    .stage(s5_n3934),
    .ss_rdata(s5_n3935),
    .ss_initialized(s5_n3936));
  // upstream/rtl/VM2413/opll:453
  slotcounter_Brtl_8 s8 (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .slot(s8_n3945),
    .stage(s8_n3946),
    .ss_rdata(s8_n3947),
    .ss_initialized(s8_n3948));
  // upstream/rtl/VM2413/opll:467
  controller_Brtl ct (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .slot(slot),
    .stage(stage),
    .wr(opllwr),
    .addr(opllptr),
    .data(oplldat),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .am(ct_n3957),
    .pm(ct_n3958),
    .wf(ct_n3959),
    .ml(ct_n3960),
    .tl(ct_n3961),
    .fb(ct_n3962),
    .ar(ct_n3963),
    .dr(ct_n3964),
    .sl(ct_n3965),
    .rr(ct_n3966),
    .blk(ct_n3967),
    .fnum(ct_n3968),
    .rks(ct_n3969),
    .key(ct_n3970),
    .rhythm(ct_n3971),
    .ss_rdata(ct_n3972),
    .ss_initialized(ct_n3973));
  // upstream/rtl/VM2413/opll:473
  envelopegenerator_Brtl eg (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .slot(slot2),
    .stage(stage2),
    .rhythm(rhythm),
    .am(am),
    .tl(tl),
    .ar(ar),
    .dr(dr),
    .sl(sl),
    .rr(rr),
    .rks(rks),
    .key(key),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .egout(eg_n4008),
    .ss_rdata(eg_n4009),
    .ss_initialized(eg_n4010));
  // upstream/rtl/VM2413/opll:481
  phasegenerator_Brtl pg (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .slot(slot2),
    .stage(stage2),
    .rhythm(rhythm),
    .pm(pm),
    .ml(ml),
    .blk(blk),
    .fnum(fnum),
    .key(key),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .noise(pg_n4017),
    .pgout(pg_n4018),
    .ss_rdata(pg_n4019),
    .ss_initialized(pg_n4020));
  // upstream/rtl/VM2413/opll:490
  operator_Brtl op (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .slot(slot5),
    .stage(stage5),
    .rhythm(rhythm),
    .wf(wf),
    .fb(fb),
    .noise(noise),
    .pgout(pgout),
    .egout(egout),
    .\fdata[sign] (n4034),
    .\fdata[value] (n4035),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .faddr(op_n4029),
    .opout(op_n4030),
    .ss_rdata(op_n4031),
    .ss_initialized(op_n4032));
  // upstream/rtl/VM2413/opll:490
  assign n4034 = fdata[0]; // extract
  // upstream/rtl/VM2413/opll:490
  assign n4035 = fdata[9:1]; // extract
  // upstream/rtl/VM2413/opll:500
  assign og_n4043 = n4047; // (signal)
  // upstream/rtl/VM2413/opll:500
  assign og_n4044 = n4049; // (signal)
  // upstream/rtl/VM2413/opll:498
  outputgenerator_Brtl og (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .slot(slot8),
    .stage(stage8),
    .rhythm(rhythm),
    .opout(opout),
    .faddr(faddr),
    .maddr(maddr),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .\fdata[sign] (\og.fdata[sign] ),
    .\fdata[value] (\og.fdata[value] ),
    .\mdata[sign] (\og.mdata[sign] ),
    .\mdata[value] (\og.mdata[value] ),
    .ss_rdata(og_n4045),
    .ss_initialized(og_n4046));
  // upstream/rtl/VM2413/opll:498
  assign n4047 = {\og.fdata[value] , \og.fdata[sign] };
  // upstream/rtl/VM2413/opll:498
  assign n4049 = {\og.mdata[value] , \og.mdata[sign] };
  // upstream/rtl/VM2413/opll:505
  temporalmixer_Brtl tm (
    .clk(xin),
    .reset(reset),
    .clkena(xena),
    .slot(slot),
    .stage(stage),
    .rhythm(rhythm),
    .\mdata[sign] (n4062),
    .\mdata[value] (n4063),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .maddr(tm_n4057),
    .mixout(tm_n4058),
    .ss_rdata(tm_n4059),
    .ss_initialized(tm_n4060));
  // upstream/rtl/VM2413/opll:505
  assign n4062 = mdata[0]; // extract
  // upstream/rtl/VM2413/opll:505
  assign n4063 = mdata[9:1]; // extract
  // upstream/rtl/VM2413/opll:513
  assign n4071 = ss_local_data | ss_s0_data;
  // upstream/rtl/VM2413/opll:513
  assign n4072 = n4071 | ss_s2_data;
  // upstream/rtl/VM2413/opll:513
  assign n4073 = n4072 | ss_s5_data;
  // upstream/rtl/VM2413/opll:513
  assign n4074 = n4073 | ss_s8_data;
  // upstream/rtl/VM2413/opll:513
  assign n4075 = n4074 | ss_ct_data;
  // upstream/rtl/VM2413/opll:513
  assign n4076 = n4075 | ss_eg_data;
  // upstream/rtl/VM2413/opll:513
  assign n4077 = n4076 | ss_pg_data;
  // upstream/rtl/VM2413/opll:513
  assign n4078 = n4077 | ss_op_data;
  // upstream/rtl/VM2413/opll:513
  assign n4079 = n4078 | ss_og_data;
  // upstream/rtl/VM2413/opll:513
  assign n4080 = n4079 | ss_tm_data;
  // upstream/rtl/VM2413/opll:514
  assign n4082 = 1'b1 & ss_s0_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4083 = n4082 & ss_s2_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4084 = n4083 & ss_s5_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4085 = n4084 & ss_s8_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4086 = n4085 & ss_ct_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4087 = n4086 & ss_eg_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4088 = n4087 & ss_pg_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4089 = n4088 & ss_op_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4090 = n4089 & ss_og_ready;
  // upstream/rtl/VM2413/opll:514
  assign n4091 = n4090 & ss_tm_ready;
  // upstream/rtl/VM2413/opll:366
  always @(posedge xin or posedge reset)
    if (reset)
      n4095 <= 8'b00000000;
    else
      n4095 <= n3878;
  // upstream/rtl/VM2413/opll:280
  assign n4096 = ~reset;
  // upstream/rtl/VM2413/opll:366
  assign n4097 = n4096 ? n3883 : oplldat;
  // upstream/rtl/VM2413/opll:366
  always @(posedge xin)
    n4098 <= n4097;
  // upstream/rtl/VM2413/opll:366
  always @(posedge xin or posedge reset)
    if (reset)
      n4099 <= 1'b0;
    else
      n4099 <= n3884;
  // upstream/rtl/VM2413/opll:366
  always @(posedge xin or posedge reset)
    if (reset)
      n4100 <= 32'b00000000000000000000000000000000;
    else
      n4100 <= n3864;
endmodule
