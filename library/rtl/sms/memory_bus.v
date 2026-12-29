// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module memory_bus_Brtl
  (input  [15:0] a,
   input  sc3000_en,
   input  [1:0] sc_cart_ram,
   input  mapper_castle,
   input  sc_multicart_en,
   input  wr_n,
   input  rd_n,
   input  mreq_n,
   input  ss_freeze,
   input  mapper_eeprom,
   input  nvram_e,
   input  nvram_ex,
   input  nvram_cme,
   input  dahjee_cart_access,
   input  eeprom_bus_active,
   input  [7:0] eeprom_d_out,
   input  [7:0] nvram_d_out,
   input  [7:0] ram_d_out,
   input  [7:0] irom_d_out,
   output ram_wr,
   output nvram_wr,
   output rom_rd,
   output [7:0] memory_d_out);
  wire sc_cart_ram_32k;
  wire sc_cart_ram_low;
  wire sc_cart_ram_high;
  wire sc_cart_ram_rd;
  wire sc_multicart_upper;
  wire sc_multicart_open;
  wire n6009;
  wire n6010;
  wire n6011;
  wire n6012;
  wire n6016;
  wire n6017;
  wire n6018;
  wire [1:0] n6019;
  wire n6021;
  wire n6022;
  wire n6023;
  wire [1:0] n6026;
  wire n6028;
  wire n6029;
  wire n6030;
  wire n6032;
  wire n6034;
  wire n6035;
  wire n6036;
  wire [1:0] n6039;
  wire n6041;
  wire n6042;
  wire n6044;
  wire n6045;
  wire n6046;
  wire n6048;
  wire n6049;
  wire n6050;
  wire n6051;
  wire [1:0] n6052;
  wire n6054;
  wire n6055;
  wire n6056;
  wire n6057;
  wire n6058;
  wire n6060;
  wire n6061;
  wire n6062;
  wire n6063;
  wire n6064;
  wire n6065;
  wire [1:0] n6066;
  wire n6068;
  wire n6069;
  wire [1:0] n6070;
  wire n6072;
  wire n6073;
  wire n6074;
  wire [2:0] n6075;
  wire n6077;
  wire n6078;
  wire n6079;
  wire n6080;
  wire n6081;
  wire [2:0] n6082;
  wire n6084;
  wire n6085;
  wire n6086;
  wire n6087;
  wire n6088;
  wire n6090;
  wire n6091;
  wire [1:0] n6092;
  wire n6094;
  wire n6095;
  wire n6096;
  wire n6097;
  wire n6098;
  wire n6099;
  wire n6100;
  wire n6101;
  wire [2:0] n6102;
  wire n6104;
  wire n6105;
  wire n6106;
  wire n6107;
  wire n6108;
  wire [1:0] n6112;
  wire n6114;
  wire n6115;
  wire [1:0] n6116;
  wire n6118;
  wire n6119;
  wire n6120;
  wire [2:0] n6121;
  wire n6123;
  wire n6124;
  wire [1:0] n6125;
  wire n6127;
  wire n6128;
  wire [2:0] n6129;
  wire n6131;
  wire n6132;
  wire [7:0] n6133;
  wire [7:0] n6134;
  wire [7:0] n6135;
  wire [7:0] n6136;
  wire [7:0] n6137;
  wire [7:0] n6139;
  wire [7:0] n6140;
  wire [7:0] n6141;
  assign ram_wr = n6058; //(module output)
  assign nvram_wr = n6088; //(module output)
  assign rom_rd = n6108; //(module output)
  assign memory_d_out = n6141; //(module output)
  // upstream/rtl/memory_bus:34
  assign sc_cart_ram_32k = n6012; // (signal)
  // upstream/rtl/memory_bus:35
  assign sc_cart_ram_low = n6023; // (signal)
  // upstream/rtl/memory_bus:36
  assign sc_cart_ram_high = n6030; // (signal)
  // upstream/rtl/memory_bus:37
  assign sc_cart_ram_rd = n6032; // (signal)
  // upstream/rtl/memory_bus:38
  assign sc_multicart_upper = n6036; // (signal)
  // upstream/rtl/memory_bus:39
  assign sc_multicart_open = n6046; // (signal)
  // upstream/rtl/memory_bus:41
  assign n6009 = sc_cart_ram == 2'b11;
  // upstream/rtl/memory_bus:41
  assign n6010 = n6009 & sc3000_en;
  // upstream/rtl/memory_bus:41
  assign n6011 = n6010 | mapper_castle;
  // upstream/rtl/memory_bus:41
  assign n6012 = n6011 ? 1'b1 : 1'b0;
  // upstream/rtl/memory_bus:42
  assign n6016 = sc_cart_ram != 2'b00;
  // upstream/rtl/memory_bus:42
  assign n6017 = n6016 & sc3000_en;
  // upstream/rtl/memory_bus:42
  assign n6018 = n6017 | mapper_castle;
  // upstream/rtl/memory_bus:42
  assign n6019 = a[15:14]; // extract
  // upstream/rtl/memory_bus:42
  assign n6021 = n6019 == 2'b10;
  // upstream/rtl/memory_bus:42
  assign n6022 = n6021 & n6018;
  // upstream/rtl/memory_bus:42
  assign n6023 = n6022 ? 1'b1 : 1'b0;
  // upstream/rtl/memory_bus:43
  assign n6026 = a[15:14]; // extract
  // upstream/rtl/memory_bus:43
  assign n6028 = n6026 == 2'b11;
  // upstream/rtl/memory_bus:43
  assign n6029 = n6028 & sc_cart_ram_32k;
  // upstream/rtl/memory_bus:43
  assign n6030 = n6029 ? 1'b1 : 1'b0;
  // upstream/rtl/memory_bus:44
  assign n6032 = sc_cart_ram_low | sc_cart_ram_high;
  // upstream/rtl/memory_bus:45
  assign n6034 = a[15]; // extract
  // upstream/rtl/memory_bus:45
  assign n6035 = n6034 & sc_multicart_en;
  // upstream/rtl/memory_bus:45
  assign n6036 = n6035 ? 1'b1 : 1'b0;
  // upstream/rtl/memory_bus:46
  assign n6039 = a[15:14]; // extract
  // upstream/rtl/memory_bus:46
  assign n6041 = n6039 == 2'b10;
  // upstream/rtl/memory_bus:46
  assign n6042 = n6041 & sc_multicart_en;
  // upstream/rtl/memory_bus:46
  assign n6044 = sc_cart_ram == 2'b00;
  // upstream/rtl/memory_bus:46
  assign n6045 = n6044 & n6042;
  // upstream/rtl/memory_bus:46
  assign n6046 = n6045 ? 1'b1 : 1'b0;
  // upstream/rtl/memory_bus:48
  assign n6048 = ~wr_n;
  // upstream/rtl/memory_bus:48
  assign n6049 = ~ss_freeze;
  // upstream/rtl/memory_bus:48
  assign n6050 = ~mreq_n;
  // upstream/rtl/memory_bus:48
  assign n6051 = n6050 & n6049;
  // upstream/rtl/memory_bus:48
  assign n6052 = a[15:14]; // extract
  // upstream/rtl/memory_bus:48
  assign n6054 = n6052 == 2'b11;
  // upstream/rtl/memory_bus:48
  assign n6055 = n6054 & n6051;
  // upstream/rtl/memory_bus:48
  assign n6056 = ~sc_cart_ram_32k;
  // upstream/rtl/memory_bus:48
  assign n6057 = n6056 & n6055;
  // upstream/rtl/memory_bus:48
  assign n6058 = n6057 ? n6048 : 1'b0;
  // upstream/rtl/memory_bus:49
  assign n6060 = ~wr_n;
  // upstream/rtl/memory_bus:49
  assign n6061 = ~ss_freeze;
  // upstream/rtl/memory_bus:49
  assign n6062 = ~mreq_n;
  // upstream/rtl/memory_bus:49
  assign n6063 = n6062 & n6061;
  // upstream/rtl/memory_bus:49
  assign n6064 = ~mapper_eeprom;
  // upstream/rtl/memory_bus:49
  assign n6065 = n6064 & n6063;
  // upstream/rtl/memory_bus:49
  assign n6066 = a[15:14]; // extract
  // upstream/rtl/memory_bus:49
  assign n6068 = n6066 == 2'b10;
  // upstream/rtl/memory_bus:49
  assign n6069 = nvram_e & n6068;
  // upstream/rtl/memory_bus:50
  assign n6070 = a[15:14]; // extract
  // upstream/rtl/memory_bus:50
  assign n6072 = n6070 == 2'b11;
  // upstream/rtl/memory_bus:50
  assign n6073 = nvram_ex & n6072;
  // upstream/rtl/memory_bus:50
  assign n6074 = n6069 | n6073;
  // upstream/rtl/memory_bus:51
  assign n6075 = a[15:13]; // extract
  // upstream/rtl/memory_bus:51
  assign n6077 = n6075 == 3'b101;
  // upstream/rtl/memory_bus:51
  assign n6078 = nvram_cme & n6077;
  // upstream/rtl/memory_bus:51
  assign n6079 = n6074 | n6078;
  // upstream/rtl/memory_bus:52
  assign n6080 = n6079 | sc_cart_ram_low;
  // upstream/rtl/memory_bus:53
  assign n6081 = n6080 | sc_cart_ram_high;
  // upstream/rtl/memory_bus:54
  assign n6082 = a[15:13]; // extract
  // upstream/rtl/memory_bus:54
  assign n6084 = n6082 == 3'b001;
  // upstream/rtl/memory_bus:54
  assign n6085 = n6084 & dahjee_cart_access;
  // upstream/rtl/memory_bus:54
  assign n6086 = n6081 | n6085;
  // upstream/rtl/memory_bus:49
  assign n6087 = n6086 & n6065;
  // upstream/rtl/memory_bus:49
  assign n6088 = n6087 ? n6060 : 1'b0;
  // upstream/rtl/memory_bus:55
  assign n6090 = ~rd_n;
  // upstream/rtl/memory_bus:55
  assign n6091 = ~mreq_n;
  // upstream/rtl/memory_bus:55
  assign n6092 = a[15:14]; // extract
  // upstream/rtl/memory_bus:55
  assign n6094 = n6092 != 2'b11;
  // upstream/rtl/memory_bus:55
  assign n6095 = n6094 & n6091;
  // upstream/rtl/memory_bus:55
  assign n6096 = ~sc_multicart_upper;
  // upstream/rtl/memory_bus:55
  assign n6097 = n6096 & n6095;
  // upstream/rtl/memory_bus:56
  assign n6098 = a[15]; // extract
  // upstream/rtl/memory_bus:56
  assign n6099 = n6098 & mapper_castle;
  // upstream/rtl/memory_bus:56
  assign n6100 = ~n6099;
  // upstream/rtl/memory_bus:56
  assign n6101 = n6100 & n6097;
  // upstream/rtl/memory_bus:57
  assign n6102 = a[15:13]; // extract
  // upstream/rtl/memory_bus:57
  assign n6104 = n6102 == 3'b001;
  // upstream/rtl/memory_bus:57
  assign n6105 = n6104 & dahjee_cart_access;
  // upstream/rtl/memory_bus:57
  assign n6106 = ~n6105;
  // upstream/rtl/memory_bus:57
  assign n6107 = n6106 & n6101;
  // upstream/rtl/memory_bus:55
  assign n6108 = n6107 ? n6090 : 1'b0;
  // upstream/rtl/memory_bus:69
  assign n6112 = a[15:14]; // extract
  // upstream/rtl/memory_bus:69
  assign n6114 = n6112 == 2'b11;
  // upstream/rtl/memory_bus:69
  assign n6115 = nvram_ex & n6114;
  // upstream/rtl/memory_bus:71
  assign n6116 = a[15:14]; // extract
  // upstream/rtl/memory_bus:71
  assign n6118 = n6116 == 2'b11;
  // upstream/rtl/memory_bus:71
  assign n6119 = ~nvram_ex;
  // upstream/rtl/memory_bus:71
  assign n6120 = n6119 & n6118;
  // upstream/rtl/memory_bus:73
  assign n6121 = a[15:13]; // extract
  // upstream/rtl/memory_bus:73
  assign n6123 = n6121 == 3'b101;
  // upstream/rtl/memory_bus:73
  assign n6124 = nvram_cme & n6123;
  // upstream/rtl/memory_bus:75
  assign n6125 = a[15:14]; // extract
  // upstream/rtl/memory_bus:75
  assign n6127 = n6125 == 2'b10;
  // upstream/rtl/memory_bus:75
  assign n6128 = nvram_e & n6127;
  // upstream/rtl/memory_bus:77
  assign n6129 = a[15:13]; // extract
  // upstream/rtl/memory_bus:77
  assign n6131 = n6129 == 3'b001;
  // upstream/rtl/memory_bus:77
  assign n6132 = n6131 & dahjee_cart_access;
  // upstream/rtl/memory_bus:77
  assign n6133 = n6132 ? nvram_d_out : irom_d_out;
  // upstream/rtl/memory_bus:75
  assign n6134 = n6128 ? nvram_d_out : n6133;
  // upstream/rtl/memory_bus:73
  assign n6135 = n6124 ? nvram_d_out : n6134;
  // upstream/rtl/memory_bus:71
  assign n6136 = n6120 ? ram_d_out : n6135;
  // upstream/rtl/memory_bus:69
  assign n6137 = n6115 ? nvram_d_out : n6136;
  // upstream/rtl/memory_bus:67
  assign n6139 = sc_multicart_open ? 8'b11111111 : n6137;
  // upstream/rtl/memory_bus:65
  assign n6140 = sc_cart_ram_rd ? nvram_d_out : n6139;
  // upstream/rtl/memory_bus:63
  assign n6141 = eeprom_bus_active ? eeprom_d_out : n6140;
endmodule
