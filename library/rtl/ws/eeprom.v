// SPDX-License-Identifier: GPL-2.0-or-later
`timescale 1ns/1ps
// Derived from MiSTer-devel/WonderSwan_MiSTer c964245, AX7020 K1 with clock enable.
// Verilog translation, see NOTICE.md. No external implementation required.
module wsu_eeprom_1
  (input  ws_step,
   input  clk,
   input  clk_ram,
   input  ce,
   input  reset,
   input  iscolor,
   input  [7:0] ramtype,
   output written,
   input  [9:0] eeprom_addr,
   input  [15:0] eeprom_din,
   output [15:0] eeprom_dout,
   input  eeprom_req,
   input  eeprom_rnw,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [15:0] data;
  wire [15:0] addr;
  wire [7:0] cmd;
  wire [7:0] status;
  wire data_l_written;
  wire data_h_written;
  wire cmd_written;
  wire [39:0] reg_wired_or;
  wire [1:0] opcode;
  wire [1:0] extcmd;
  wire [2:0] state;
  wire writeenable;
  wire [10:0] size;
  wire [10:0] clearcounter;
  wire [10:0] addrcounter;
  wire [9:0] ramaddrfull;
  wire [9:0] ramaddr;
  wire [15:0] writevalue;
  wire [15:0] readvalue;
  wire ramwren;
  wire wren_b;
  wire [16:0] ss_eeprom;
  wire [16:0] ss_eeprom_back;
  wire [7:0] gh_ireg_data_h__bus_dout ;
  wire [7:0] gh_ireg_data_h__dout ;
  wire [7:0] n20836;
  wire [7:0] gh_ireg_data_l__bus_dout ;
  wire [7:0] gh_ireg_data_l__dout ;
  wire [7:0] n20839;
  wire [7:0] gh_ireg_addr_h__bus_dout ;
  wire [7:0] gh_ireg_addr_h__dout ;
  wire gh_ireg_addr_h__written ;
  wire [7:0] n20842;
  wire [7:0] gh_ireg_addr_l__bus_dout ;
  wire [7:0] gh_ireg_addr_l__dout ;
  wire gh_ireg_addr_l__written ;
  wire [7:0] n20845;
  wire [7:0] gh_ireg_cmd__bus_dout ;
  wire [7:0] n20853;
  wire [7:0] n20854;
  wire [7:0] n20855;
  wire [7:0] n20856;
  wire [7:0] n20857;
  wire [7:0] n20858;
  wire [7:0] n20859;
  wire [7:0] n20860;
  wire [7:0] n20861;
  wire [1:0] n20863;
  wire [31:0] n20864;
  wire n20866;
  wire [1:0] n20867;
  wire [1:0] n20868;
  wire [1:0] n20869;
  wire [31:0] n20870;
  wire n20872;
  wire [1:0] n20873;
  wire [1:0] n20874;
  wire [9:0] n20877;
  wire [5:0] n20878;
  wire [9:0] n20880;
  wire [31:0] n20881;
  wire n20883;
  wire [9:0] n20884;
  wire [8:0] n20885;
  wire [9:0] n20887;
  wire [31:0] n20888;
  wire n20890;
  wire [9:0] n20891;
  wire n20895;
  wire n20896;
  wire n20897;
  wire [15:0] n20904;
  wire n20905;
  wire n20907;
  wire n20909;
  wire n20911;
  wire [2:0] n20912;
  reg [2:0] n20915;
  reg [10:0] n20921;
  wire n20923;
  wire n20924;
  wire [7:0] n20925;
  wire [7:0] n20926;
  wire n20927;
  wire [7:0] n20928;
  wire [7:0] n20929;
  wire n20930;
  wire [2:0] n20932;
  wire [5:0] n20933;
  wire [10:0] n20935;
  wire n20937;
  wire [8:0] n20938;
  wire [10:0] n20940;
  wire n20942;
  wire [9:0] n20943;
  wire [10:0] n20945;
  wire n20947;
  wire [2:0] n20948;
  reg [10:0] n20949;
  wire n20951;
  wire n20953;
  wire n20956;
  wire n20958;
  wire n20960;
  wire n20963;
  wire n20965;
  wire n20968;
  wire n20970;
  wire n20972;
  wire [3:0] n20973;
  reg [2:0] n20977;
  reg n20980;
  reg [10:0] n20983;
  reg [15:0] n20985;
  reg n20987;
  wire n20989;
  wire n20991;
  wire n20994;
  wire n20996;
  wire n20999;
  wire n21001;
  wire [3:0] n21002;
  reg [2:0] n21005;
  reg n21006;
  reg [10:0] n21007;
  reg [15:0] n21009;
  reg n21011;
  wire n21013;
  wire n21015;
  wire [3:0] n21016;
  reg [2:0] n21019;
  reg n21022;
  reg [10:0] n21023;
  reg [15:0] n21024;
  reg n21026;
  wire n21028;
  wire [31:0] n21029;
  wire [31:0] n21030;
  wire n21031;
  wire n21033;
  wire n21035;
  wire [31:0] n21036;
  wire [31:0] n21038;
  wire [10:0] n21039;
  wire [2:0] n21041;
  wire [10:0] n21042;
  wire [15:0] n21044;
  wire n21046;
  wire [31:0] n21047;
  wire [31:0] n21049;
  wire [31:0] n21050;
  wire n21051;
  wire n21052;
  wire [31:0] n21053;
  wire [31:0] n21055;
  wire [10:0] n21056;
  wire [2:0] n21058;
  wire [10:0] n21059;
  wire n21062;
  wire n21064;
  wire n21066;
  wire [5:0] n21067;
  wire [7:0] n21068;
  wire [7:0] n21069;
  reg [7:0] n21071;
  wire [7:0] n21072;
  wire [7:0] n21073;
  reg [7:0] n21075;
  reg [2:0] n21078;
  reg n21080;
  reg [10:0] n21082;
  reg [10:0] n21084;
  reg [15:0] n21086;
  reg n21090;
  wire [15:0] n21091;
  wire [15:0] n21092;
  wire [2:0] n21093;
  wire n21094;
  wire [10:0] n21096;
  wire [10:0] n21097;
  wire [15:0] n21098;
  wire n21100;
  wire n21106;
  wire [15:0] n21131;
  wire [39:0] n21132;
  wire [16:0] n21133;
  wire n21134;
  reg n21135;
  wire [15:0] n21136;
  reg [15:0] n21137;
  wire [2:0] n21138;
  reg [2:0] n21139;
  wire n21140;
  reg n21141;
  wire [10:0] n21142;
  reg [10:0] n21143;
  wire [10:0] n21144;
  reg [10:0] n21145;
  wire [10:0] n21146;
  reg [10:0] n21147;
  wire [15:0] n21148;
  reg [15:0] n21149;
  wire n21150;
  reg n21151;
  assign written = n21135;
  assign regbus_dout = n20861;
  assign data = n21137;
  assign addr = n21131;
  assign status = 8'b00001111;
  assign reg_wired_or = n21132;
  assign opcode = n20867;
  assign extcmd = n20873;
  assign state = n21139;
  assign writeenable = n21141;
  assign size = n21143;
  assign clearcounter = n21145;
  assign addrcounter = n21147;
  assign ramaddrfull = n20877;
  assign ramaddr = n20884;
  assign writevalue = n21149;
  assign ramwren = n21151;
  assign wren_b = n20897;
  assign ss_eeprom_back = n21133;
  wsu_ereg_26 ireg_data_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n20836),
    .bus_dout(gh_ireg_data_h__bus_dout ),
    .dout(),
    .written(data_l_written));
  assign n20836 = data[7:0];
  wsu_ereg_25 ireg_data_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n20839),
    .bus_dout(gh_ireg_data_l__bus_dout ),
    .dout(),
    .written(data_h_written));
  assign n20839 = data[15:8];
  wsu_ereg_24 ireg_addr_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n20842),
    .bus_dout(gh_ireg_addr_h__bus_dout ),
    .dout(gh_ireg_addr_h__dout ),
    .written());
  assign n20842 = addr[7:0];
  wsu_ereg_23 ireg_addr_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n20845),
    .bus_dout(gh_ireg_addr_l__bus_dout ),
    .dout(gh_ireg_addr_l__dout ),
    .written());
  assign n20845 = addr[15:8];
  wsu_ereg_22 ireg_cmd (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(status),
    .bus_dout(gh_ireg_cmd__bus_dout ),
    .dout(cmd),
    .written(cmd_written));
  assign n20853 = reg_wired_or[39:32];
  assign n20854 = reg_wired_or[31:24];
  assign n20855 = n20853 | n20854;
  assign n20856 = reg_wired_or[23:16];
  assign n20857 = n20855 | n20856;
  assign n20858 = reg_wired_or[15:8];
  assign n20859 = n20857 | n20858;
  assign n20860 = reg_wired_or[7:0];
  assign n20861 = n20859 | n20860;
  assign n20863 = addr[7:6];
  assign n20864 = {21'b0, size};  // uext
  assign n20866 = n20864 == 32'b00000000000000000000000001000000;
  assign n20867 = n20866 ? n20863 : n20868;
  assign n20868 = addr[11:10];
  assign n20869 = addr[5:4];
  assign n20870 = {21'b0, size};  // uext
  assign n20872 = n20870 == 32'b00000000000000000000000001000000;
  assign n20873 = n20872 ? n20869 : n20874;
  assign n20874 = addr[9:8];
  assign n20877 = addrcounter[9:0];  // trunc
  assign n20878 = ramaddrfull[5:0];
  assign n20880 = {4'b0000, n20878};
  assign n20881 = {21'b0, size};  // uext
  assign n20883 = n20881 == 32'b00000000000000000000000001000000;
  assign n20884 = n20883 ? n20880 : n20891;
  assign n20885 = ramaddrfull[8:0];
  assign n20887 = {1'b0, n20885};
  assign n20888 = {21'b0, size};  // uext
  assign n20890 = n20888 == 32'b00000000000000000000001000000000;
  assign n20891 = n20890 ? n20887 : ramaddrfull;
  wsu_ram #(10,16) irameeprom (
    .ws_step(ws_step),
    .clock_a(clk),
    .address_a(ramaddr),
    .data_a(writevalue),
    .wren_a(ramwren),
    .clock_b(clk_ram),
    .address_b(eeprom_addr),
    .data_b(eeprom_din),
    .wren_b(wren_b),
    .q_a(readvalue),
    .q_b(eeprom_dout));
  assign n20895 = ~eeprom_rnw;
  assign n20896 = n20895 & eeprom_req;
  assign n20897 = n20896 ? 1'b1 : 1'b0;
  wsu_ereg_ss_3 iss_eeprom (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_eeprom_back),
    .bus_dout(ssbus_dout),
    .dout(ss_eeprom));
  assign n20904 = ss_eeprom[15:0];
  assign n20905 = ss_eeprom[16];
  assign n20907 = ramtype == 8'b00010000;
  assign n20909 = ramtype == 8'b00100000;
  assign n20911 = ramtype == 8'b01010000;
  assign n20912 = {n20911, n20909, n20907};
  always @*
    case (n20912)
      3'b100: n20915 = 3'b001;
      3'b010: n20915 = 3'b001;
      3'b001: n20915 = 3'b001;
      default: n20915 = 3'b000;
    endcase
  always @*
    case (n20912)
      3'b100: n20921 = 11'b01000000000;
      3'b010: n20921 = 11'b10000000000;
      3'b001: n20921 = 11'b00001000000;
      default: n20921 = 11'b00000000000;
    endcase
  assign n20923 = state == 3'b000;
  assign n20924 = data_l_written & ce;
  assign n20925 = data[7:0];
  assign n20926 = n20924 ? regbus_din : n20925;
  assign n20927 = data_h_written & ce;
  assign n20928 = data[15:8];
  assign n20929 = n20927 ? regbus_din : n20928;
  assign n20930 = cmd_written & ce;
  assign n20932 = n20930 ? 3'b010 : state;
  assign n20933 = addr[5:0];
  assign n20935 = {5'b0, n20933};  // uext
  assign n20937 = size == 11'b00001000000;
  assign n20938 = addr[8:0];
  assign n20940 = {2'b0, n20938};  // uext
  assign n20942 = size == 11'b01000000000;
  assign n20943 = addr[9:0];
  assign n20945 = {1'b0, n20943};  // uext
  assign n20947 = size == 11'b10000000000;
  assign n20948 = {n20947, n20942, n20937};
  always @*
    case (n20948)
      3'b100: n20949 = n20945;
      3'b010: n20949 = n20940;
      3'b001: n20949 = n20935;
      default: n20949 = addrcounter;
    endcase
  assign n20951 = state == 3'b001;
  assign n20953 = cmd == 8'b00010000;
  assign n20956 = writeenable ? 1'b1 : 1'b0;
  assign n20958 = cmd == 8'b00100000;
  assign n20960 = extcmd == 2'b00;
  assign n20963 = writeenable ? 1'b1 : 1'b0;
  assign n20965 = extcmd == 2'b01;
  assign n20968 = writeenable ? 1'b1 : 1'b0;
  assign n20970 = extcmd == 2'b10;
  assign n20972 = extcmd == 2'b11;
  assign n20973 = {n20972, n20970, n20965, n20960};
  always @*
    case (n20973)
      4'b1000: n20977 = 3'b001;
      4'b0100: n20977 = 3'b100;
      4'b0010: n20977 = 3'b100;
      4'b0001: n20977 = 3'b001;
      default: n20977 = 3'b001;
    endcase
  always @*
    case (n20973)
      4'b1000: n20980 = 1'b1;
      4'b0100: n20980 = writeenable;
      4'b0010: n20980 = writeenable;
      4'b0001: n20980 = 1'b0;
      default: n20980 = writeenable;
    endcase
  always @*
    case (n20973)
      4'b1000: n20983 = addrcounter;
      4'b0100: n20983 = 11'b00000000000;
      4'b0010: n20983 = 11'b00000000000;
      4'b0001: n20983 = addrcounter;
      default: n20983 = addrcounter;
    endcase
  always @*
    case (n20973)
      4'b1000: n20985 = writevalue;
      4'b0100: n20985 = data;
      4'b0010: n20985 = 16'b1111111111111111;
      4'b0001: n20985 = writevalue;
      default: n20985 = writevalue;
    endcase
  always @*
    case (n20973)
      4'b1000: n20987 = 1'b0;
      4'b0100: n20987 = n20968;
      4'b0010: n20987 = n20963;
      4'b0001: n20987 = 1'b0;
      default: n20987 = 1'b0;
    endcase
  assign n20989 = opcode == 2'b00;
  assign n20991 = opcode == 2'b01;
  assign n20994 = writeenable ? 1'b1 : 1'b0;
  assign n20996 = opcode == 2'b10;
  assign n20999 = writeenable ? 1'b1 : 1'b0;
  assign n21001 = opcode == 2'b11;
  assign n21002 = {n21001, n20996, n20991, n20989};
  always @*
    case (n21002)
      4'b1000: n21005 = 3'b001;
      4'b0100: n21005 = 3'b001;
      4'b0010: n21005 = 3'b101;
      4'b0001: n21005 = n20977;
      default: n21005 = 3'b001;
    endcase
  always @*
    case (n21002)
      4'b1000: n21006 = writeenable;
      4'b0100: n21006 = writeenable;
      4'b0010: n21006 = writeenable;
      4'b0001: n21006 = n20980;
      default: n21006 = writeenable;
    endcase
  always @*
    case (n21002)
      4'b1000: n21007 = addrcounter;
      4'b0100: n21007 = addrcounter;
      4'b0010: n21007 = addrcounter;
      4'b0001: n21007 = n20983;
      default: n21007 = addrcounter;
    endcase
  always @*
    case (n21002)
      4'b1000: n21009 = 16'b1111111111111111;
      4'b0100: n21009 = data;
      4'b0010: n21009 = writevalue;
      4'b0001: n21009 = n20985;
      default: n21009 = writevalue;
    endcase
  always @*
    case (n21002)
      4'b1000: n21011 = n20999;
      4'b0100: n21011 = n20994;
      4'b0010: n21011 = 1'b0;
      4'b0001: n21011 = n20987;
      default: n21011 = 1'b0;
    endcase
  assign n21013 = cmd == 8'b01000000;
  assign n21015 = cmd == 8'b10000000;
  assign n21016 = {n21015, n21013, n20958, n20953};
  always @*
    case (n21016)
      4'b1000: n21019 = 3'b001;
      4'b0100: n21019 = n21005;
      4'b0010: n21019 = 3'b001;
      4'b0001: n21019 = 3'b101;
      default: n21019 = 3'b001;
    endcase
  always @*
    case (n21016)
      4'b1000: n21022 = 1'b0;
      4'b0100: n21022 = n21006;
      4'b0010: n21022 = writeenable;
      4'b0001: n21022 = writeenable;
      default: n21022 = writeenable;
    endcase
  always @*
    case (n21016)
      4'b1000: n21023 = addrcounter;
      4'b0100: n21023 = n21007;
      4'b0010: n21023 = addrcounter;
      4'b0001: n21023 = addrcounter;
      default: n21023 = addrcounter;
    endcase
  always @*
    case (n21016)
      4'b1000: n21024 = writevalue;
      4'b0100: n21024 = n21009;
      4'b0010: n21024 = data;
      4'b0001: n21024 = writevalue;
      default: n21024 = writevalue;
    endcase
  always @*
    case (n21016)
      4'b1000: n21026 = 1'b0;
      4'b0100: n21026 = n21011;
      4'b0010: n21026 = n20956;
      4'b0001: n21026 = 1'b0;
      default: n21026 = 1'b0;
    endcase
  assign n21028 = state == 3'b010;
  assign n21029 = {21'b0, clearcounter};  // uext
  assign n21030 = {21'b0, size};  // uext
  assign n21031 = $signed(n21029) < $signed(n21030);
  assign n21033 = n21031 & 1'b1;
  assign n21035 = n21033 | 1'b0;
  assign n21036 = {21'b0, clearcounter};  // uext
  assign n21038 = n21036 + 32'b00000000000000000000000000000001;
  assign n21039 = n21038[10:0];  // trunc
  assign n21041 = n21035 ? state : 3'b001;
  assign n21042 = n21035 ? n21039 : clearcounter;
  assign n21044 = n21035 ? 16'b1111111111111111 : writevalue;
  assign n21046 = state == 3'b011;
  assign n21047 = {21'b0, addrcounter};  // uext
  assign n21049 = n21047 + 32'b00000000000000000000000000000001;
  assign n21050 = {21'b0, size};  // uext
  assign n21051 = $signed(n21049) < $signed(n21050);
  assign n21052 = writeenable & n21051;
  assign n21053 = {21'b0, addrcounter};  // uext
  assign n21055 = n21053 + 32'b00000000000000000000000000000001;
  assign n21056 = n21055[10:0];  // trunc
  assign n21058 = n21052 ? state : 3'b001;
  assign n21059 = n21052 ? n21056 : addrcounter;
  assign n21062 = n21052 ? 1'b1 : 1'b0;
  assign n21064 = state == 3'b100;
  assign n21066 = state == 3'b101;
  assign n21067 = {n21066, n21064, n21046, n21028, n20951, n20923};
  assign n21068 = readvalue[7:0];
  assign n21069 = data[7:0];
  always @*
    case (n21067)
      6'b100000: n21071 = n21068;
      6'b010000: n21071 = n21069;
      6'b001000: n21071 = n21069;
      6'b000100: n21071 = n21069;
      6'b000010: n21071 = n20926;
      6'b000001: n21071 = n21069;
      default: n21071 = 8'bX;
    endcase
  assign n21072 = readvalue[15:8];
  assign n21073 = data[15:8];
  always @*
    case (n21067)
      6'b100000: n21075 = n21072;
      6'b010000: n21075 = n21073;
      6'b001000: n21075 = n21073;
      6'b000100: n21075 = n21073;
      6'b000010: n21075 = n20929;
      6'b000001: n21075 = n21073;
      default: n21075 = 8'bX;
    endcase
  always @*
    case (n21067)
      6'b100000: n21078 = 3'b001;
      6'b010000: n21078 = n21058;
      6'b001000: n21078 = n21041;
      6'b000100: n21078 = n21019;
      6'b000010: n21078 = n20932;
      6'b000001: n21078 = state;
      default: n21078 = 3'bX;
    endcase
  always @*
    case (n21067)
      6'b100000: n21080 = writeenable;
      6'b010000: n21080 = writeenable;
      6'b001000: n21080 = writeenable;
      6'b000100: n21080 = n21022;
      6'b000010: n21080 = writeenable;
      6'b000001: n21080 = writeenable;
      default: n21080 = 1'bX;
    endcase
  always @*
    case (n21067)
      6'b100000: n21082 = clearcounter;
      6'b010000: n21082 = clearcounter;
      6'b001000: n21082 = n21042;
      6'b000100: n21082 = clearcounter;
      6'b000010: n21082 = clearcounter;
      6'b000001: n21082 = clearcounter;
      default: n21082 = 11'bX;
    endcase
  always @*
    case (n21067)
      6'b100000: n21084 = addrcounter;
      6'b010000: n21084 = n21059;
      6'b001000: n21084 = clearcounter;
      6'b000100: n21084 = n21023;
      6'b000010: n21084 = n20949;
      6'b000001: n21084 = addrcounter;
      default: n21084 = 11'bX;
    endcase
  always @*
    case (n21067)
      6'b100000: n21086 = writevalue;
      6'b010000: n21086 = writevalue;
      6'b001000: n21086 = n21044;
      6'b000100: n21086 = n21024;
      6'b000010: n21086 = writevalue;
      6'b000001: n21086 = writevalue;
      default: n21086 = 16'bX;
    endcase
  always @*
    case (n21067)
      6'b100000: n21090 = 1'b0;
      6'b010000: n21090 = n21062;
      6'b001000: n21090 = 1'b1;
      6'b000100: n21090 = n21026;
      6'b000010: n21090 = 1'b0;
      6'b000001: n21090 = 1'b0;
      default: n21090 = 1'bX;
    endcase
  assign n21091 = {n21075, n21071};
  assign n21092 = reset ? n20904 : n21091;
  assign n21093 = reset ? n20915 : n21078;
  assign n21094 = reset ? n20905 : n21080;
  assign n21096 = reset ? clearcounter : n21082;
  assign n21097 = reset ? addrcounter : n21084;
  assign n21098 = reset ? writevalue : n21086;
  assign n21100 = reset ? 1'b0 : n21090;
  assign n21106 = reset & ws_step;
  assign n21131 = {gh_ireg_addr_l__dout , gh_ireg_addr_h__dout };
  assign n21132 = {gh_ireg_data_h__bus_dout , gh_ireg_data_l__bus_dout , gh_ireg_addr_h__bus_dout , gh_ireg_addr_l__bus_dout , gh_ireg_cmd__bus_dout };
  assign n21133 = {writeenable, data};
  assign n21134 = ws_step ? ramwren : n21135;
  always @(posedge clk)
    n21135 <= n21134;
  assign n21136 = ws_step ? n21092 : data;
  always @(posedge clk)
    n21137 <= n21136;
  assign n21138 = ws_step ? n21093 : state;
  always @(posedge clk)
    n21139 <= n21138;
  assign n21140 = ws_step ? n21094 : writeenable;
  always @(posedge clk)
    n21141 <= n21140;
  initial
    n21141 = 1'b0;
  assign n21142 = n21106 ? n20921 : size;
  always @(posedge clk)
    n21143 <= n21142;
  initial
    n21143 = 11'b00000000000;
  assign n21144 = ws_step ? n21096 : clearcounter;
  always @(posedge clk)
    n21145 <= n21144;
  initial
    n21145 = 11'b00000000000;
  assign n21146 = ws_step ? n21097 : addrcounter;
  always @(posedge clk)
    n21147 <= n21146;
  initial
    n21147 = 11'b00000000000;
  assign n21148 = ws_step ? n21098 : writevalue;
  always @(posedge clk)
    n21149 <= n21148;
  assign n21150 = ws_step ? n21100 : ramwren;
  always @(posedge clk)
    n21151 <= n21150;
  initial
    n21151 = 1'b0;
endmodule

module wsu_eeprom_2
  (input  ws_step,
   input  clk,
   input  clk_ram,
   input  ce,
   input  reset,
   input  iscolor,
   input  [7:0] ramtype,
   output written,
   input  [9:0] eeprom_addr,
   input  [15:0] eeprom_din,
   output [15:0] eeprom_dout,
   input  eeprom_req,
   input  eeprom_rnw,
   input  [7:0] regbus_din,
   input  [7:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [15:0] data;
  wire [15:0] addr;
  wire [7:0] cmd;
  wire [7:0] status;
  wire data_l_written;
  wire data_h_written;
  wire cmd_written;
  wire [39:0] reg_wired_or;
  wire [1:0] opcode;
  wire [1:0] extcmd;
  wire [2:0] state;
  wire writeenable;
  wire [10:0] size;
  wire [10:0] clearcounter;
  wire [10:0] addrcounter;
  wire [9:0] ramaddrfull;
  wire [9:0] ramaddr;
  wire [15:0] writevalue;
  wire [15:0] readvalue;
  wire ramwren;
  wire wren_b;
  wire [16:0] ss_eeprom;
  wire [16:0] ss_eeprom_back;
  wire [7:0] gh_ireg_data_h__bus_dout ;
  wire [7:0] gh_ireg_data_h__dout ;
  wire [7:0] n20451;
  wire [7:0] gh_ireg_data_l__bus_dout ;
  wire [7:0] gh_ireg_data_l__dout ;
  wire [7:0] n20454;
  wire [7:0] gh_ireg_addr_h__bus_dout ;
  wire [7:0] gh_ireg_addr_h__dout ;
  wire gh_ireg_addr_h__written ;
  wire [7:0] n20457;
  wire [7:0] gh_ireg_addr_l__bus_dout ;
  wire [7:0] gh_ireg_addr_l__dout ;
  wire gh_ireg_addr_l__written ;
  wire [7:0] n20460;
  wire [7:0] gh_ireg_cmd__bus_dout ;
  wire [7:0] n20468;
  wire [7:0] n20469;
  wire [7:0] n20470;
  wire [7:0] n20471;
  wire [7:0] n20472;
  wire [7:0] n20473;
  wire [7:0] n20474;
  wire [7:0] n20475;
  wire [7:0] n20476;
  wire [1:0] n20478;
  wire [31:0] n20479;
  wire n20481;
  wire [1:0] n20482;
  wire [1:0] n20483;
  wire [1:0] n20484;
  wire [31:0] n20485;
  wire n20487;
  wire [1:0] n20488;
  wire [1:0] n20489;
  wire [9:0] n20492;
  wire [5:0] n20493;
  wire [9:0] n20495;
  wire [31:0] n20496;
  wire n20498;
  wire [9:0] n20499;
  wire [8:0] n20500;
  wire [9:0] n20502;
  wire [31:0] n20503;
  wire n20505;
  wire [9:0] n20506;
  wire n20510;
  wire n20511;
  wire n20512;
  wire [15:0] n20519;
  wire n20520;
  wire [10:0] n20523;
  wire n20525;
  wire n20526;
  wire [7:0] n20527;
  wire [7:0] n20528;
  wire n20529;
  wire [7:0] n20530;
  wire [7:0] n20531;
  wire n20532;
  wire [2:0] n20534;
  wire [5:0] n20535;
  wire [10:0] n20537;
  wire n20539;
  wire [8:0] n20540;
  wire [10:0] n20542;
  wire n20544;
  wire [9:0] n20545;
  wire [10:0] n20547;
  wire n20549;
  wire [2:0] n20550;
  reg [10:0] n20551;
  wire n20553;
  wire n20555;
  wire n20558;
  wire n20560;
  wire n20562;
  wire n20565;
  wire n20567;
  wire n20570;
  wire n20572;
  wire n20574;
  wire [3:0] n20575;
  reg [2:0] n20579;
  reg n20582;
  reg [10:0] n20585;
  reg [15:0] n20587;
  reg n20589;
  wire n20591;
  wire n20593;
  wire n20596;
  wire n20598;
  wire n20601;
  wire n20603;
  wire [3:0] n20604;
  reg [2:0] n20607;
  reg n20608;
  reg [10:0] n20609;
  reg [15:0] n20611;
  reg n20613;
  wire n20615;
  wire n20617;
  wire [3:0] n20618;
  reg [2:0] n20621;
  reg n20624;
  reg [10:0] n20625;
  reg [15:0] n20626;
  reg n20628;
  wire n20630;
  wire [31:0] n20631;
  wire n20633;
  wire n20635;
  wire n20637;
  wire [31:0] n20638;
  wire [31:0] n20640;
  wire [10:0] n20641;
  wire n20643;
  wire n20645;
  wire n20647;
  wire n20649;
  wire n20651;
  wire n20653;
  wire n20655;
  wire n20657;
  wire n20659;
  wire n20661;
  wire n20663;
  wire n20665;
  wire n20667;
  wire [12:0] n20668;
  reg [15:0] n20683;
  wire n20685;
  wire n20687;
  wire n20689;
  wire n20691;
  wire n20693;
  wire n20695;
  wire n20697;
  wire n20699;
  wire [7:0] n20700;
  reg [15:0] n20710;
  wire [15:0] n20711;
  wire [2:0] n20714;
  wire [10:0] n20715;
  wire [15:0] n20716;
  wire n20718;
  wire [31:0] n20719;
  wire [31:0] n20721;
  wire [31:0] n20722;
  wire n20723;
  wire n20724;
  wire [31:0] n20725;
  wire [31:0] n20727;
  wire [10:0] n20728;
  wire [2:0] n20730;
  wire [10:0] n20731;
  wire n20734;
  wire n20736;
  wire n20738;
  wire [5:0] n20739;
  wire [7:0] n20740;
  wire [7:0] n20741;
  reg [7:0] n20743;
  wire [7:0] n20744;
  wire [7:0] n20745;
  reg [7:0] n20747;
  reg [2:0] n20750;
  reg n20752;
  reg [10:0] n20754;
  reg [10:0] n20756;
  reg [15:0] n20758;
  reg n20762;
  wire [15:0] n20763;
  wire [15:0] n20764;
  wire [2:0] n20766;
  wire n20767;
  wire [10:0] n20770;
  wire [10:0] n20771;
  wire [15:0] n20772;
  wire n20774;
  wire n20780;
  wire [15:0] n20805;
  wire [39:0] n20806;
  wire [16:0] n20807;
  wire n20808;
  reg n20809;
  wire [15:0] n20810;
  reg [15:0] n20811;
  wire [2:0] n20812;
  reg [2:0] n20813;
  wire n20814;
  reg n20815;
  wire [10:0] n20816;
  reg [10:0] n20817;
  wire [10:0] n20818;
  reg [10:0] n20819;
  wire [10:0] n20820;
  reg [10:0] n20821;
  wire [15:0] n20822;
  reg [15:0] n20823;
  wire n20824;
  reg n20825;
  assign written = n20809;
  assign regbus_dout = n20476;
  assign data = n20811;
  assign addr = n20805;
  assign status = 8'b00001111;
  assign reg_wired_or = n20806;
  assign opcode = n20482;
  assign extcmd = n20488;
  assign state = n20813;
  assign writeenable = n20815;
  assign size = n20817;
  assign clearcounter = n20819;
  assign addrcounter = n20821;
  assign ramaddrfull = n20492;
  assign ramaddr = n20499;
  assign writevalue = n20823;
  assign ramwren = n20825;
  assign wren_b = n20512;
  assign ss_eeprom_back = n20807;
  wsu_ereg_31 ireg_data_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n20451),
    .bus_dout(gh_ireg_data_h__bus_dout ),
    .dout(),
    .written(data_l_written));
  assign n20451 = data[7:0];
  wsu_ereg_30 ireg_data_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n20454),
    .bus_dout(gh_ireg_data_l__bus_dout ),
    .dout(),
    .written(data_h_written));
  assign n20454 = data[15:8];
  wsu_ereg_29 ireg_addr_h (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n20457),
    .bus_dout(gh_ireg_addr_h__bus_dout ),
    .dout(gh_ireg_addr_h__dout ),
    .written());
  assign n20457 = addr[7:0];
  wsu_ereg_28 ireg_addr_l (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n20460),
    .bus_dout(gh_ireg_addr_l__bus_dout ),
    .dout(gh_ireg_addr_l__dout ),
    .written());
  assign n20460 = addr[15:8];
  wsu_ereg_27 ireg_cmd (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(status),
    .bus_dout(gh_ireg_cmd__bus_dout ),
    .dout(cmd),
    .written(cmd_written));
  assign n20468 = reg_wired_or[39:32];
  assign n20469 = reg_wired_or[31:24];
  assign n20470 = n20468 | n20469;
  assign n20471 = reg_wired_or[23:16];
  assign n20472 = n20470 | n20471;
  assign n20473 = reg_wired_or[15:8];
  assign n20474 = n20472 | n20473;
  assign n20475 = reg_wired_or[7:0];
  assign n20476 = n20474 | n20475;
  assign n20478 = addr[7:6];
  assign n20479 = {21'b0, size};  // uext
  assign n20481 = n20479 == 32'b00000000000000000000000001000000;
  assign n20482 = n20481 ? n20478 : n20483;
  assign n20483 = addr[11:10];
  assign n20484 = addr[5:4];
  assign n20485 = {21'b0, size};  // uext
  assign n20487 = n20485 == 32'b00000000000000000000000001000000;
  assign n20488 = n20487 ? n20484 : n20489;
  assign n20489 = addr[9:8];
  assign n20492 = addrcounter[9:0];  // trunc
  assign n20493 = ramaddrfull[5:0];
  assign n20495 = {4'b0000, n20493};
  assign n20496 = {21'b0, size};  // uext
  assign n20498 = n20496 == 32'b00000000000000000000000001000000;
  assign n20499 = n20498 ? n20495 : n20506;
  assign n20500 = ramaddrfull[8:0];
  assign n20502 = {1'b0, n20500};
  assign n20503 = {21'b0, size};  // uext
  assign n20505 = n20503 == 32'b00000000000000000000001000000000;
  assign n20506 = n20505 ? n20502 : ramaddrfull;
  wsu_ram #(10,16) irameeprom (
    .ws_step(ws_step),
    .clock_a(clk),
    .address_a(ramaddr),
    .data_a(writevalue),
    .wren_a(ramwren),
    .clock_b(clk_ram),
    .address_b(eeprom_addr),
    .data_b(eeprom_din),
    .wren_b(wren_b),
    .q_a(readvalue),
    .q_b(eeprom_dout));
  assign n20510 = ~eeprom_rnw;
  assign n20511 = n20510 & eeprom_req;
  assign n20512 = n20511 ? 1'b1 : 1'b0;
  wsu_ereg_ss_4 iss_eeprom (
    .ws_step(ws_step),
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_eeprom_back),
    .bus_dout(ssbus_dout),
    .dout(ss_eeprom));
  assign n20519 = ss_eeprom[15:0];
  assign n20520 = ss_eeprom[16];
  assign n20523 = iscolor ? 11'b10000000000 : 11'b00001000000;
  assign n20525 = state == 3'b000;
  assign n20526 = data_l_written & ce;
  assign n20527 = data[7:0];
  assign n20528 = n20526 ? regbus_din : n20527;
  assign n20529 = data_h_written & ce;
  assign n20530 = data[15:8];
  assign n20531 = n20529 ? regbus_din : n20530;
  assign n20532 = cmd_written & ce;
  assign n20534 = n20532 ? 3'b010 : state;
  assign n20535 = addr[5:0];
  assign n20537 = {5'b0, n20535};  // uext
  assign n20539 = size == 11'b00001000000;
  assign n20540 = addr[8:0];
  assign n20542 = {2'b0, n20540};  // uext
  assign n20544 = size == 11'b01000000000;
  assign n20545 = addr[9:0];
  assign n20547 = {1'b0, n20545};  // uext
  assign n20549 = size == 11'b10000000000;
  assign n20550 = {n20549, n20544, n20539};
  always @*
    case (n20550)
      3'b100: n20551 = n20547;
      3'b010: n20551 = n20542;
      3'b001: n20551 = n20537;
      default: n20551 = addrcounter;
    endcase
  assign n20553 = state == 3'b001;
  assign n20555 = cmd == 8'b00010000;
  assign n20558 = writeenable ? 1'b1 : 1'b0;
  assign n20560 = cmd == 8'b00100000;
  assign n20562 = extcmd == 2'b00;
  assign n20565 = writeenable ? 1'b1 : 1'b0;
  assign n20567 = extcmd == 2'b01;
  assign n20570 = writeenable ? 1'b1 : 1'b0;
  assign n20572 = extcmd == 2'b10;
  assign n20574 = extcmd == 2'b11;
  assign n20575 = {n20574, n20572, n20567, n20562};
  always @*
    case (n20575)
      4'b1000: n20579 = 3'b001;
      4'b0100: n20579 = 3'b100;
      4'b0010: n20579 = 3'b100;
      4'b0001: n20579 = 3'b001;
      default: n20579 = 3'b001;
    endcase
  always @*
    case (n20575)
      4'b1000: n20582 = 1'b1;
      4'b0100: n20582 = writeenable;
      4'b0010: n20582 = writeenable;
      4'b0001: n20582 = 1'b0;
      default: n20582 = writeenable;
    endcase
  always @*
    case (n20575)
      4'b1000: n20585 = addrcounter;
      4'b0100: n20585 = 11'b00000000000;
      4'b0010: n20585 = 11'b00000000000;
      4'b0001: n20585 = addrcounter;
      default: n20585 = addrcounter;
    endcase
  always @*
    case (n20575)
      4'b1000: n20587 = writevalue;
      4'b0100: n20587 = data;
      4'b0010: n20587 = 16'b1111111111111111;
      4'b0001: n20587 = writevalue;
      default: n20587 = writevalue;
    endcase
  always @*
    case (n20575)
      4'b1000: n20589 = 1'b0;
      4'b0100: n20589 = n20570;
      4'b0010: n20589 = n20565;
      4'b0001: n20589 = 1'b0;
      default: n20589 = 1'b0;
    endcase
  assign n20591 = opcode == 2'b00;
  assign n20593 = opcode == 2'b01;
  assign n20596 = writeenable ? 1'b1 : 1'b0;
  assign n20598 = opcode == 2'b10;
  assign n20601 = writeenable ? 1'b1 : 1'b0;
  assign n20603 = opcode == 2'b11;
  assign n20604 = {n20603, n20598, n20593, n20591};
  always @*
    case (n20604)
      4'b1000: n20607 = 3'b001;
      4'b0100: n20607 = 3'b001;
      4'b0010: n20607 = 3'b101;
      4'b0001: n20607 = n20579;
      default: n20607 = 3'b001;
    endcase
  always @*
    case (n20604)
      4'b1000: n20608 = writeenable;
      4'b0100: n20608 = writeenable;
      4'b0010: n20608 = writeenable;
      4'b0001: n20608 = n20582;
      default: n20608 = writeenable;
    endcase
  always @*
    case (n20604)
      4'b1000: n20609 = addrcounter;
      4'b0100: n20609 = addrcounter;
      4'b0010: n20609 = addrcounter;
      4'b0001: n20609 = n20585;
      default: n20609 = addrcounter;
    endcase
  always @*
    case (n20604)
      4'b1000: n20611 = 16'b1111111111111111;
      4'b0100: n20611 = data;
      4'b0010: n20611 = writevalue;
      4'b0001: n20611 = n20587;
      default: n20611 = writevalue;
    endcase
  always @*
    case (n20604)
      4'b1000: n20613 = n20601;
      4'b0100: n20613 = n20596;
      4'b0010: n20613 = 1'b0;
      4'b0001: n20613 = n20589;
      default: n20613 = 1'b0;
    endcase
  assign n20615 = cmd == 8'b01000000;
  assign n20617 = cmd == 8'b10000000;
  assign n20618 = {n20617, n20615, n20560, n20555};
  always @*
    case (n20618)
      4'b1000: n20621 = 3'b001;
      4'b0100: n20621 = n20607;
      4'b0010: n20621 = 3'b001;
      4'b0001: n20621 = 3'b101;
      default: n20621 = 3'b001;
    endcase
  always @*
    case (n20618)
      4'b1000: n20624 = 1'b0;
      4'b0100: n20624 = n20608;
      4'b0010: n20624 = writeenable;
      4'b0001: n20624 = writeenable;
      default: n20624 = writeenable;
    endcase
  always @*
    case (n20618)
      4'b1000: n20625 = addrcounter;
      4'b0100: n20625 = n20609;
      4'b0010: n20625 = addrcounter;
      4'b0001: n20625 = addrcounter;
      default: n20625 = addrcounter;
    endcase
  always @*
    case (n20618)
      4'b1000: n20626 = writevalue;
      4'b0100: n20626 = n20611;
      4'b0010: n20626 = data;
      4'b0001: n20626 = writevalue;
      default: n20626 = writevalue;
    endcase
  always @*
    case (n20618)
      4'b1000: n20628 = 1'b0;
      4'b0100: n20628 = n20613;
      4'b0010: n20628 = n20558;
      4'b0001: n20628 = 1'b0;
      default: n20628 = 1'b0;
    endcase
  assign n20630 = state == 3'b010;
  assign n20631 = {21'b0, clearcounter};  // uext
  assign n20633 = $signed(n20631) < $signed(32'b00000000000000000000000001000011);
  assign n20635 = n20633 & 1'b1;
  assign n20637 = 1'b0 | n20635;
  assign n20638 = {21'b0, clearcounter};  // uext
  assign n20640 = n20638 + 32'b00000000000000000000000000000001;
  assign n20641 = n20640[10:0];  // trunc
  assign n20643 = clearcounter == 11'b00000111011;
  assign n20645 = clearcounter == 11'b00000111100;
  assign n20647 = clearcounter == 11'b00000111110;
  assign n20649 = clearcounter == 11'b00001000000;
  assign n20651 = clearcounter == 11'b00001000001;
  assign n20653 = clearcounter == 11'b00000110000;
  assign n20655 = clearcounter == 11'b00000110001;
  assign n20657 = clearcounter == 11'b00000110010;
  assign n20659 = clearcounter == 11'b00000110011;
  assign n20661 = clearcounter == 11'b00000110100;
  assign n20663 = clearcounter == 11'b00000110101;
  assign n20665 = clearcounter == 11'b00000110110;
  assign n20667 = clearcounter == 11'b00000110111;
  assign n20668 = {n20667, n20665, n20663, n20661, n20659, n20657, n20655, n20653, n20651, n20649, n20647, n20645, n20643};
  always @*
    case (n20668)
      13'b1000000000000: n20683 = 16'b0000000000011100;
      13'b0100000000000: n20683 = 16'b0001100100010110;
      13'b0010000000000: n20683 = 16'b0001100100001101;
      13'b0001000000000: n20683 = 16'b0001100000001011;
      13'b0000100000000: n20683 = 16'b0010000100011101;
      13'b0000010000000: n20683 = 16'b0001110000001111;
      13'b0000001000000: n20683 = 16'b0000111000011000;
      13'b0000000100000: n20683 = 16'b0001100100100001;
      13'b0000000010000: n20683 = 16'b0000001100100111;
      13'b0000000001000: n20683 = 16'b0000000100000001;
      13'b0000000000100: n20683 = 16'b0000000000000001;
      13'b0000000000010: n20683 = 16'b0000000000100111;
      13'b0000000000001: n20683 = 16'b0000000100000001;
      default: n20683 = 16'b0000000000000000;
    endcase
  assign n20685 = clearcounter == 11'b00000111011;
  assign n20687 = clearcounter == 11'b00000111100;
  assign n20689 = clearcounter == 11'b00000111110;
  assign n20691 = clearcounter == 11'b00000110000;
  assign n20693 = clearcounter == 11'b00000110001;
  assign n20695 = clearcounter == 11'b00000110010;
  assign n20697 = clearcounter == 11'b00000110011;
  assign n20699 = clearcounter == 11'b00000110100;
  assign n20700 = {n20699, n20697, n20695, n20693, n20691, n20689, n20687, n20685};
  always @*
    case (n20700)
      8'b10000000: n20710 = 16'b0001100000001011;
      8'b01000000: n20710 = 16'b0010000100011101;
      8'b00100000: n20710 = 16'b0001110000001111;
      8'b00010000: n20710 = 16'b0000111000011000;
      8'b00001000: n20710 = 16'b0001100100100001;
      8'b00000100: n20710 = 16'b0000000000000001;
      8'b00000010: n20710 = 16'b0000000000100100;
      8'b00000001: n20710 = 16'b0000000000000001;
      default: n20710 = 16'b0000000000000000;
    endcase
  assign n20711 = iscolor ? n20683 : n20710;
  assign n20714 = n20637 ? state : 3'b001;
  assign n20715 = n20637 ? n20641 : clearcounter;
  assign n20716 = n20637 ? n20711 : writevalue;
  assign n20718 = state == 3'b011;
  assign n20719 = {21'b0, addrcounter};  // uext
  assign n20721 = n20719 + 32'b00000000000000000000000000000001;
  assign n20722 = {21'b0, size};  // uext
  assign n20723 = $signed(n20721) < $signed(n20722);
  assign n20724 = writeenable & n20723;
  assign n20725 = {21'b0, addrcounter};  // uext
  assign n20727 = n20725 + 32'b00000000000000000000000000000001;
  assign n20728 = n20727[10:0];  // trunc
  assign n20730 = n20724 ? state : 3'b001;
  assign n20731 = n20724 ? n20728 : addrcounter;
  assign n20734 = n20724 ? 1'b1 : 1'b0;
  assign n20736 = state == 3'b100;
  assign n20738 = state == 3'b101;
  assign n20739 = {n20738, n20736, n20718, n20630, n20553, n20525};
  assign n20740 = readvalue[7:0];
  assign n20741 = data[7:0];
  always @*
    case (n20739)
      6'b100000: n20743 = n20740;
      6'b010000: n20743 = n20741;
      6'b001000: n20743 = n20741;
      6'b000100: n20743 = n20741;
      6'b000010: n20743 = n20528;
      6'b000001: n20743 = n20741;
      default: n20743 = 8'bX;
    endcase
  assign n20744 = readvalue[15:8];
  assign n20745 = data[15:8];
  always @*
    case (n20739)
      6'b100000: n20747 = n20744;
      6'b010000: n20747 = n20745;
      6'b001000: n20747 = n20745;
      6'b000100: n20747 = n20745;
      6'b000010: n20747 = n20531;
      6'b000001: n20747 = n20745;
      default: n20747 = 8'bX;
    endcase
  always @*
    case (n20739)
      6'b100000: n20750 = 3'b001;
      6'b010000: n20750 = n20730;
      6'b001000: n20750 = n20714;
      6'b000100: n20750 = n20621;
      6'b000010: n20750 = n20534;
      6'b000001: n20750 = state;
      default: n20750 = 3'bX;
    endcase
  always @*
    case (n20739)
      6'b100000: n20752 = writeenable;
      6'b010000: n20752 = writeenable;
      6'b001000: n20752 = writeenable;
      6'b000100: n20752 = n20624;
      6'b000010: n20752 = writeenable;
      6'b000001: n20752 = writeenable;
      default: n20752 = 1'bX;
    endcase
  always @*
    case (n20739)
      6'b100000: n20754 = clearcounter;
      6'b010000: n20754 = clearcounter;
      6'b001000: n20754 = n20715;
      6'b000100: n20754 = clearcounter;
      6'b000010: n20754 = clearcounter;
      6'b000001: n20754 = clearcounter;
      default: n20754 = 11'bX;
    endcase
  always @*
    case (n20739)
      6'b100000: n20756 = addrcounter;
      6'b010000: n20756 = n20731;
      6'b001000: n20756 = clearcounter;
      6'b000100: n20756 = n20625;
      6'b000010: n20756 = n20551;
      6'b000001: n20756 = addrcounter;
      default: n20756 = 11'bX;
    endcase
  always @*
    case (n20739)
      6'b100000: n20758 = writevalue;
      6'b010000: n20758 = writevalue;
      6'b001000: n20758 = n20716;
      6'b000100: n20758 = n20626;
      6'b000010: n20758 = writevalue;
      6'b000001: n20758 = writevalue;
      default: n20758 = 16'bX;
    endcase
  always @*
    case (n20739)
      6'b100000: n20762 = 1'b0;
      6'b010000: n20762 = n20734;
      6'b001000: n20762 = 1'b1;
      6'b000100: n20762 = n20628;
      6'b000010: n20762 = 1'b0;
      6'b000001: n20762 = 1'b0;
      default: n20762 = 1'bX;
    endcase
  assign n20763 = {n20747, n20743};
  assign n20764 = reset ? n20519 : n20763;
  assign n20766 = reset ? 3'b011 : n20750;
  assign n20767 = reset ? n20520 : n20752;
  assign n20770 = reset ? 11'b00000000000 : n20754;
  assign n20771 = reset ? addrcounter : n20756;
  assign n20772 = reset ? writevalue : n20758;
  assign n20774 = reset ? 1'b0 : n20762;
  assign n20780 = reset & ws_step;
  assign n20805 = {gh_ireg_addr_l__dout , gh_ireg_addr_h__dout };
  assign n20806 = {gh_ireg_data_h__bus_dout , gh_ireg_data_l__bus_dout , gh_ireg_addr_h__bus_dout , gh_ireg_addr_l__bus_dout , gh_ireg_cmd__bus_dout };
  assign n20807 = {writeenable, data};
  assign n20808 = ws_step ? ramwren : n20809;
  always @(posedge clk)
    n20809 <= n20808;
  assign n20810 = ws_step ? n20764 : data;
  always @(posedge clk)
    n20811 <= n20810;
  assign n20812 = ws_step ? n20766 : state;
  always @(posedge clk)
    n20813 <= n20812;
  assign n20814 = ws_step ? n20767 : writeenable;
  always @(posedge clk)
    n20815 <= n20814;
  initial
    n20815 = 1'b0;
  assign n20816 = n20780 ? n20523 : size;
  always @(posedge clk)
    n20817 <= n20816;
  initial
    n20817 = 11'b00000000000;
  assign n20818 = ws_step ? n20770 : clearcounter;
  always @(posedge clk)
    n20819 <= n20818;
  initial
    n20819 = 11'b00000000000;
  assign n20820 = ws_step ? n20771 : addrcounter;
  always @(posedge clk)
    n20821 <= n20820;
  initial
    n20821 = 11'b00000000000;
  assign n20822 = ws_step ? n20772 : writevalue;
  always @(posedge clk)
    n20823 <= n20822;
  assign n20824 = ws_step ? n20774 : ramwren;
  always @(posedge clk)
    n20825 <= n20824;
  initial
    n20825 = 1'b0;
endmodule
