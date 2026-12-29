// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module t80s_Brtl_0_0_1
  (input  reset_n,
   input  clk,
   input  cen,
   input  wait_n,
   input  int_n,
   input  nmi_n,
   input  busrq_n,
   output m1_n,
   output mreq_n,
   output iorq_n,
   output rd_n,
   output wr_n,
   output rfsh_n,
   output halt_n,
   output busak_n,
   input  out0,
   output [15:0] a,
   input  [7:0] di,
   output [7:0] \do ,
   output [229:0] \reg ,
   input  dirset,
   input  [229:0] dir,
   output [1:0] iset_out);
  wire intcycle_n;
  wire noread;
  wire write;
  wire iorq;
  wire [7:0] di_reg;
  wire [2:0] mcycle;
  wire [2:0] tstate;
  wire \u0.m1_n ;
  wire \u0.rfsh_n ;
  wire \u0.halt_n ;
  wire \u0.busak_n ;
  wire [15:0] \u0.a ;
  wire \u0.inte ;
  wire \u0.stop ;
  wire [1:0] \u0.iset_out ;
  wire n2820;
  wire n2823;
  wire n2825;
  wire n2827;
  wire n2828;
  wire n2829;
  wire n2830;
  wire n2831;
  wire n2832;
  wire n2834;
  wire n2836;
  wire n2838;
  wire n2840;
  wire n2842;
  wire n2844;
  wire n2846;
  wire n2847;
  wire n2848;
  wire n2849;
  wire n2850;
  wire n2851;
  wire n2852;
  wire n2853;
  wire n2854;
  wire n2856;
  wire n2858;
  wire n2861;
  wire n2863;
  wire n2864;
  wire n2865;
  wire n2866;
  wire n2867;
  wire n2870;
  wire n2871;
  wire n2873;
  wire n2875;
  wire n2878;
  wire n2881;
  wire n2882;
  wire [7:0] n2883;
  wire n2884;
  wire n2885;
  wire n2886;
  wire n2887;
  wire n2888;
  wire n2890;
  wire n2892;
  wire n2894;
  wire n2896;
  wire [7:0] n2897;
  reg n2914;
  reg n2915;
  reg n2916;
  reg n2917;
  reg [7:0] n2918;
  wire [7:0] n25159;
  wire [229:0] n25160;
  assign m1_n = \u0.m1_n ; //(module output)
  assign mreq_n = n2914; //(module output)
  assign iorq_n = n2915; //(module output)
  assign rd_n = n2916; //(module output)
  assign wr_n = n2917; //(module output)
  assign rfsh_n = \u0.rfsh_n ; //(module output)
  assign halt_n = \u0.halt_n ; //(module output)
  assign busak_n = \u0.busak_n ; //(module output)
  assign a = \u0.a ; //(module output)
  assign \do  = n25159; //(module output)
  assign \reg  = n25160; //(module output)
  assign iset_out = \u0.iset_out ; //(module output)
  // port/rtl/T80/T80s:114
  assign di_reg = n2918; // (signal)
  // port/rtl/T80/T80s:120
  t80_Brtl_0_1_0_1_2_3_4_5_6_7 u0 (
    .reset_n(reset_n),
    .clk_n(clk),
    .cen(cen),
    .wait_n(wait_n),
    .int_n(int_n),
    .nmi_n(nmi_n),
    .busrq_n(busrq_n),
    .dinst(di),
    .di(di_reg),
    .out0(out0),
    .dirset(dirset),
    .dir(dir),
    .m1_n(\u0.m1_n ),
    .iorq(iorq),
    .noread(noread),
    .write(write),
    .rfsh_n(\u0.rfsh_n ),
    .halt_n(\u0.halt_n ),
    .busak_n(\u0.busak_n ),
    .a(\u0.a ),
    .\do (n25159),
    .mc(mcycle),
    .ts(tstate),
    .intcycle_n(intcycle_n),
    .inte(),
    .stop(),
    .\reg (n25160),
    .iset_out(\u0.iset_out ));
  // port/rtl/T80/T80s:155
  assign n2820 = ~reset_n;
  // port/rtl/T80/T80s:172
  assign n2823 = mcycle == 3'b001;
  // port/rtl/T80/T80s:173
  assign n2825 = tstate == 3'b001;
  // port/rtl/T80/T80s:173
  assign n2827 = tstate == 3'b010;
  // port/rtl/T80/T80s:173
  assign n2828 = ~wait_n;
  // port/rtl/T80/T80s:173
  assign n2829 = n2828 & n2827;
  // port/rtl/T80/T80s:173
  assign n2830 = n2825 | n2829;
  // port/rtl/T80/T80s:174
  assign n2831 = ~intcycle_n;
  // port/rtl/T80/T80s:175
  assign n2832 = ~intcycle_n;
  // port/rtl/T80/T80s:173
  assign n2834 = n2830 ? n2832 : 1'b1;
  // port/rtl/T80/T80s:173
  assign n2836 = n2830 ? intcycle_n : 1'b1;
  // port/rtl/T80/T80s:173
  assign n2838 = n2830 ? n2831 : 1'b1;
  // port/rtl/T80/T80s:178
  assign n2840 = tstate == 3'b011;
  // port/rtl/T80/T80s:178
  assign n2842 = n2840 ? 1'b0 : n2834;
  // port/rtl/T80/T80s:182
  assign n2844 = tstate == 3'b001;
  // port/rtl/T80/T80s:182
  assign n2846 = tstate == 3'b010;
  // port/rtl/T80/T80s:182
  assign n2847 = ~wait_n;
  // port/rtl/T80/T80s:182
  assign n2848 = n2847 & n2846;
  // port/rtl/T80/T80s:182
  assign n2849 = n2844 | n2848;
  // port/rtl/T80/T80s:182
  assign n2850 = ~noread;
  // port/rtl/T80/T80s:182
  assign n2851 = n2850 & n2849;
  // port/rtl/T80/T80s:182
  assign n2852 = ~write;
  // port/rtl/T80/T80s:182
  assign n2853 = n2852 & n2851;
  // port/rtl/T80/T80s:184
  assign n2854 = ~iorq;
  // port/rtl/T80/T80s:182
  assign n2856 = n2853 ? iorq : 1'b1;
  // port/rtl/T80/T80s:182
  assign n2858 = n2853 ? n2854 : 1'b1;
  // port/rtl/T80/T80s:182
  assign n2861 = n2853 ? 1'b0 : 1'b1;
  // port/rtl/T80/T80s:188
  assign n2863 = tstate == 3'b010;
  // port/rtl/T80/T80s:188
  assign n2864 = write & n2863;
  // port/rtl/T80/T80s:190
  assign n2865 = ~iorq;
  // port/rtl/T80/T80s:188
  assign n2866 = n2864 ? iorq : n2856;
  // port/rtl/T80/T80s:188
  assign n2867 = n2864 ? n2865 : n2858;
  // port/rtl/T80/T80s:188
  assign n2870 = n2864 ? 1'b0 : 1'b1;
  // port/rtl/T80/T80s:172
  assign n2871 = n2823 ? n2842 : n2866;
  // port/rtl/T80/T80s:172
  assign n2873 = n2823 ? n2836 : n2867;
  // port/rtl/T80/T80s:172
  assign n2875 = n2823 ? n2838 : n2861;
  // port/rtl/T80/T80s:172
  assign n2878 = n2823 ? 1'b1 : n2870;
  // port/rtl/T80/T80s:201
  assign n2881 = tstate == 3'b010;
  // port/rtl/T80/T80s:201
  assign n2882 = wait_n & n2881;
  // port/rtl/T80/T80s:167
  assign n2883 = n2888 ? di : di_reg;
  // port/rtl/T80/T80s:167
  assign n2884 = cen ? n2871 : n2914;
  // port/rtl/T80/T80s:167
  assign n2885 = cen ? n2873 : n2915;
  // port/rtl/T80/T80s:167
  assign n2886 = cen ? n2875 : n2916;
  // port/rtl/T80/T80s:167
  assign n2887 = cen ? n2878 : n2917;
  // port/rtl/T80/T80s:167
  assign n2888 = n2882 & cen;
  // port/rtl/T80/T80s:162
  assign n2890 = dirset ? 1'b1 : n2884;
  // port/rtl/T80/T80s:162
  assign n2892 = dirset ? 1'b1 : n2885;
  // port/rtl/T80/T80s:162
  assign n2894 = dirset ? 1'b1 : n2886;
  // port/rtl/T80/T80s:162
  assign n2896 = dirset ? 1'b1 : n2887;
  // port/rtl/T80/T80s:162
  assign n2897 = dirset ? di_reg : n2883;
  // port/rtl/T80/T80s:161
  always @(posedge clk or posedge n2820)
    if (n2820)
      n2914 <= 1'b1;
    else
      n2914 <= n2890;
  // port/rtl/T80/T80s:161
  always @(posedge clk or posedge n2820)
    if (n2820)
      n2915 <= 1'b1;
    else
      n2915 <= n2892;
  // port/rtl/T80/T80s:161
  always @(posedge clk or posedge n2820)
    if (n2820)
      n2916 <= 1'b1;
    else
      n2916 <= n2894;
  // port/rtl/T80/T80s:161
  always @(posedge clk or posedge n2820)
    if (n2820)
      n2917 <= 1'b1;
    else
      n2917 <= n2896;
  // port/rtl/T80/T80s:161
  always @(posedge clk or posedge n2820)
    if (n2820)
      n2918 <= 8'b00000000;
    else
      n2918 <= n2897;
endmodule
