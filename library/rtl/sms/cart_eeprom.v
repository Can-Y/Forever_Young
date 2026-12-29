// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module cart_eeprom_Brtl
  (input  clk_sys,
   input  ce_cpu,
   input  reset_n,
   input  soft_reset,
   input  [15:0] a,
   input  [7:0] d_in,
   output [7:0] d_out,
   input  wr_n,
   input  mreq_n,
   input  enabled,
   input  mapper_eeprom,
   output bus_active,
   output [6:0] nvram_a,
   output [7:0] nvram_di,
   input  [7:0] nvram_do,
   output nvram_we,
   output [63:0] ss_out,
   input  [63:0] ss_in,
   input  ss_set);
  wire eep_cs;
  wire eep_clk;
  wire eep_di;
  wire eep_do;
  wire [7:0] eep_lines;
  wire [6:0] nv_a;
  wire [7:0] nv_di;
  wire nv_we;
  wire [63:0] eep_ss_out;
  wire fffc_window_en;
  wire bus_active_i;
  wire n5903;
  wire n5907;
  wire n5908;
  wire n5909;
  wire n5910;
  wire n5911;
  wire [52:0] n5913;
  wire [4:0] n5914;
  wire [57:0] n5915;
  wire [58:0] n5916;
  wire [59:0] n5917;
  wire [60:0] n5918;
  wire [61:0] n5919;
  wire [1:0] n5920;
  wire [63:0] n5921;
  wire n5925;
  wire n5926;
  wire n5927;
  wire n5928;
  wire n5929;
  wire n5930;
  wire [4:0] n5931;
  wire n5932;
  wire [5:0] n5933;
  wire n5934;
  wire [6:0] n5935;
  wire n5936;
  wire [7:0] n5937;
  wire n5938;
  wire n5939;
  wire n5940;
  wire n5942;
  wire n5943;
  wire n5944;
  wire n5945;
  wire n5947;
  wire n5948;
  wire n5949;
  wire n5950;
  wire n5951;
  wire n5952;
  wire [7:0] n5953;
  wire n5954;
  wire n5955;
  wire n5956;
  wire n5957;
  wire n5958;
  wire n5959;
  wire n5960;
  wire n5961;
  wire n5962;
  wire n5963;
  wire n5964;
  wire n5965;
  wire n5966;
  wire n5967;
  wire [7:0] n5968;
  wire n5969;
  wire n5971;
  wire n5973;
  wire n5975;
  wire [7:0] n5977;
  wire n5979;
  wire [4:0] n5986;
  wire [5:0] n5987;
  wire [6:0] n5989;
  wire [7:0] n5990;
  wire n5992;
  wire n5993;
  wire n5994;
  wire n5995;
  wire [7:0] n5996;
  reg n5998;
  reg n5999;
  reg n6000;
  reg [7:0] n6001;
  reg n6002;
  wire n25161;
  assign d_out = n5996; //(module output)
  assign bus_active = bus_active_i; //(module output)
  assign nvram_a = nv_a; //(module output)
  assign nvram_di = nv_di; //(module output)
  assign nvram_we = n5903; //(module output)
  assign ss_out = n5921; //(module output)
  // upstream/rtl/cart_eeprom:45
  assign eep_cs = n5998;
  // upstream/rtl/cart_eeprom:46
  assign eep_clk = n5999;
  // upstream/rtl/cart_eeprom:47
  assign eep_di = n6000;
  // upstream/rtl/cart_eeprom:48
  assign eep_do = n25161; // (signal)
  // upstream/rtl/cart_eeprom:49
  assign eep_lines = n6001;
  // upstream/rtl/cart_eeprom:55
  assign fffc_window_en = n6002;
  // upstream/rtl/cart_eeprom:56
  assign bus_active_i = n5911; // (signal)
  // upstream/rtl/cart_eeprom:58
  eeprom_93c46_Brtl eeprom_inst (
    .clk_sys(clk_sys),
    .ce_cpu(ce_cpu),
    .reset_n(reset_n),
    .cs_in(eep_cs),
    .clk_in(eep_clk),
    .di(eep_di),
    .soft_reset(soft_reset),
    .nvram_do(nvram_do),
    .ss_in(ss_in),
    .ss_set(ss_set),
    .\do (n25161),
    .nvram_a(nv_a),
    .nvram_di(nv_di),
    .nvram_we(nv_we),
    .ss_out(eep_ss_out));
  // upstream/rtl/cart_eeprom:79
  assign n5903 = enabled ? nv_we : 1'b0;
  // upstream/rtl/cart_eeprom:82
  assign n5907 = a == 16'b1000000000000000;
  // upstream/rtl/cart_eeprom:82
  assign n5908 = n5907 & enabled;
  // upstream/rtl/cart_eeprom:82
  assign n5909 = eep_cs | fffc_window_en;
  // upstream/rtl/cart_eeprom:82
  assign n5910 = n5909 & n5908;
  // upstream/rtl/cart_eeprom:82
  assign n5911 = n5910 ? 1'b1 : 1'b0;
  // upstream/rtl/cart_eeprom:87
  assign n5913 = eep_ss_out[63:11]; // extract
  // upstream/rtl/cart_eeprom:87
  assign n5914 = eep_lines[7:3]; // extract
  // upstream/rtl/cart_eeprom:87
  assign n5915 = {n5913, n5914};
  // upstream/rtl/cart_eeprom:87
  assign n5916 = {n5915, eep_cs};
  // upstream/rtl/cart_eeprom:87
  assign n5917 = {n5916, eep_clk};
  // upstream/rtl/cart_eeprom:87
  assign n5918 = {n5917, eep_di};
  // upstream/rtl/cart_eeprom:87
  assign n5919 = {n5918, fffc_window_en};
  // upstream/rtl/cart_eeprom:87
  assign n5920 = eep_ss_out[1:0]; // extract
  // upstream/rtl/cart_eeprom:87
  assign n5921 = {n5919, n5920};
  // upstream/rtl/cart_eeprom:93
  assign n5925 = ~reset_n;
  // upstream/rtl/cart_eeprom:99
  assign n5926 = mapper_eeprom & ss_set;
  // upstream/rtl/cart_eeprom:100
  assign n5927 = ss_in[5]; // extract
  // upstream/rtl/cart_eeprom:101
  assign n5928 = ss_in[4]; // extract
  // upstream/rtl/cart_eeprom:102
  assign n5929 = ss_in[3]; // extract
  // upstream/rtl/cart_eeprom:103
  assign n5930 = ss_in[2]; // extract
  // upstream/rtl/cart_eeprom:104
  assign n5931 = ss_in[10:6]; // extract
  // upstream/rtl/cart_eeprom:104
  assign n5932 = ss_in[5]; // extract
  // upstream/rtl/cart_eeprom:104
  assign n5933 = {n5931, n5932};
  // upstream/rtl/cart_eeprom:104
  assign n5934 = ss_in[4]; // extract
  // upstream/rtl/cart_eeprom:104
  assign n5935 = {n5933, n5934};
  // upstream/rtl/cart_eeprom:104
  assign n5936 = ss_in[3]; // extract
  // upstream/rtl/cart_eeprom:104
  assign n5937 = {n5935, n5936};
  // upstream/rtl/cart_eeprom:106
  assign n5938 = ~wr_n;
  // upstream/rtl/cart_eeprom:106
  assign n5939 = ~mreq_n;
  // upstream/rtl/cart_eeprom:106
  assign n5940 = n5939 & n5938;
  // upstream/rtl/cart_eeprom:107
  assign n5942 = a == 16'b1000000000000000;
  // upstream/rtl/cart_eeprom:108
  assign n5943 = d_in[2]; // extract
  // upstream/rtl/cart_eeprom:109
  assign n5944 = d_in[1]; // extract
  // upstream/rtl/cart_eeprom:110
  assign n5945 = d_in[0]; // extract
  // upstream/rtl/cart_eeprom:112
  assign n5947 = a == 16'b1111111111111100;
  // upstream/rtl/cart_eeprom:113
  assign n5948 = d_in[3]; // extract
  // upstream/rtl/cart_eeprom:112
  assign n5949 = n5947 ? n5948 : fffc_window_en;
  // upstream/rtl/cart_eeprom:105
  assign n5950 = n5960 ? n5943 : eep_cs;
  // upstream/rtl/cart_eeprom:105
  assign n5951 = n5961 ? n5944 : eep_clk;
  // upstream/rtl/cart_eeprom:105
  assign n5952 = n5962 ? n5945 : eep_di;
  // upstream/rtl/cart_eeprom:105
  assign n5953 = n5963 ? d_in : eep_lines;
  // upstream/rtl/cart_eeprom:107
  assign n5954 = n5942 ? fffc_window_en : n5949;
  // upstream/rtl/cart_eeprom:106
  assign n5955 = n5942 & n5940;
  // upstream/rtl/cart_eeprom:106
  assign n5956 = n5942 & n5940;
  // upstream/rtl/cart_eeprom:106
  assign n5957 = n5942 & n5940;
  // upstream/rtl/cart_eeprom:106
  assign n5958 = n5942 & n5940;
  // upstream/rtl/cart_eeprom:105
  assign n5959 = n5964 ? n5954 : fffc_window_en;
  // upstream/rtl/cart_eeprom:105
  assign n5960 = n5955 & mapper_eeprom;
  // upstream/rtl/cart_eeprom:105
  assign n5961 = n5956 & mapper_eeprom;
  // upstream/rtl/cart_eeprom:105
  assign n5962 = n5957 & mapper_eeprom;
  // upstream/rtl/cart_eeprom:105
  assign n5963 = n5958 & mapper_eeprom;
  // upstream/rtl/cart_eeprom:105
  assign n5964 = n5940 & mapper_eeprom;
  // upstream/rtl/cart_eeprom:99
  assign n5965 = n5926 ? n5927 : n5950;
  // upstream/rtl/cart_eeprom:99
  assign n5966 = n5926 ? n5928 : n5951;
  // upstream/rtl/cart_eeprom:99
  assign n5967 = n5926 ? n5929 : n5952;
  // upstream/rtl/cart_eeprom:99
  assign n5968 = n5926 ? n5937 : n5953;
  // upstream/rtl/cart_eeprom:99
  assign n5969 = n5926 ? n5930 : n5959;
  // upstream/rtl/cart_eeprom:93
  assign n5971 = n5925 ? 1'b0 : n5965;
  // upstream/rtl/cart_eeprom:93
  assign n5973 = n5925 ? 1'b0 : n5966;
  // upstream/rtl/cart_eeprom:93
  assign n5975 = n5925 ? 1'b0 : n5967;
  // upstream/rtl/cart_eeprom:93
  assign n5977 = n5925 ? 8'b00000000 : n5968;
  // upstream/rtl/cart_eeprom:93
  assign n5979 = n5925 ? 1'b0 : n5969;
  // upstream/rtl/cart_eeprom:122
  assign n5986 = eep_lines[7:3]; // extract
  // upstream/rtl/cart_eeprom:122
  assign n5987 = {n5986, eep_cs};
  // upstream/rtl/cart_eeprom:122
  assign n5989 = {n5987, 1'b1};
  // upstream/rtl/cart_eeprom:122
  assign n5990 = {n5989, eep_do};
  // upstream/rtl/cart_eeprom:122
  assign n5992 = a == 16'b1000000000000000;
  // upstream/rtl/cart_eeprom:122
  assign n5993 = n5992 & enabled;
  // upstream/rtl/cart_eeprom:122
  assign n5994 = eep_cs | fffc_window_en;
  // upstream/rtl/cart_eeprom:122
  assign n5995 = n5994 & n5993;
  // upstream/rtl/cart_eeprom:122
  assign n5996 = n5995 ? n5990 : 8'b00000000;
  // upstream/rtl/cart_eeprom:92
  always @(posedge clk_sys)
    n5998 <= n5971;
  initial
    n5998 = 1'b0;
  // upstream/rtl/cart_eeprom:92
  always @(posedge clk_sys)
    n5999 <= n5973;
  initial
    n5999 = 1'b0;
  // upstream/rtl/cart_eeprom:92
  always @(posedge clk_sys)
    n6000 <= n5975;
  initial
    n6000 = 1'b0;
  // upstream/rtl/cart_eeprom:92
  always @(posedge clk_sys)
    n6001 <= n5977;
  initial
    n6001 = 8'b00000000;
  // upstream/rtl/cart_eeprom:92
  always @(posedge clk_sys)
    n6002 <= n5979;
  initial
    n6002 = 1'b0;
endmodule
