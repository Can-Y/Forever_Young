// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_dummyregs
  (input  clk,
   input  ce,
   input  reset,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout);
  wire [7:0] reg_suzysrev;
  wire [23:0] reg_wired_or;
  wire [7:0] n338;
  wire [7:0] n339;
  wire [7:0] n340;
  wire [7:0] n341;
  wire [7:0] n342;
  wire [7:0] \ireg_suzyhrev.bus_dout ;
  wire [7:0] \ireg_suzyhrev.dout ;
  wire \ireg_suzyhrev.written ;
  localparam [7:0] n345 = 8'b00000001;
  wire [7:0] \ireg_suzysrev.bus_dout ;
  wire [7:0] \ireg_suzysrev.dout ;
  wire \ireg_suzysrev.written ;
  wire [7:0] \ireg_audin.bus_dout ;
  wire [7:0] \ireg_audin.dout ;
  wire \ireg_audin.written ;
  localparam [7:0] n349 = 8'b10000000;
  wire [23:0] n350;
  assign regbus_dout = n342; //(module output)
  // dummyregs:26
  assign reg_suzysrev = \ireg_suzysrev.dout ;
  // dummyregs:29
  assign reg_wired_or = n350;
  // dummyregs:36
  assign n338 = reg_wired_or[23:16];
  // dummyregs:38
  assign n339 = reg_wired_or[15:8];
  // dummyregs:38
  assign n340 = n338 | n339;
  // dummyregs:38
  assign n341 = reg_wired_or[7:0];
  // dummyregs:38
  assign n342 = n340 | n341;
  // dummyregs:43
  lynx_ereg_0_af55ae719f ireg_suzyhrev (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(8'b00000001),
    .bus_dout(\ireg_suzyhrev.bus_dout ),
    .dout(),
    .written());
  // dummyregs:44
  lynx_ereg_0_de8e8cc83f ireg_suzysrev (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_suzysrev),
    .bus_dout(\ireg_suzysrev.bus_dout ),
    .dout(\ireg_suzysrev.dout ),
    .written());
  // dummyregs:46
  lynx_ereg_0_2df145e946 ireg_audin (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(8'b10000000),
    .bus_dout(\ireg_audin.bus_dout ),
    .dout(),
    .written());
  // dummyregs:29
  assign n350 = {\ireg_suzyhrev.bus_dout , \ireg_suzysrev.bus_dout , \ireg_audin.bus_dout };
endmodule
