// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module dpram_Brtl_15_8_f8d0212558df9752eb44381ca87663907f59d33e
  (input  [14:0] address_a,
   input  [14:0] address_b,
   input  clock_a,
   input  clock_b,
   input  [7:0] data_a,
   input  [7:0] data_b,
   input  wren_a,
   input  wren_b,
   output [7:0] q_a,
   output [7:0] q_b);
  wire [7:0] \mem.q_a ;
  wire [7:0] \mem.q_b ;
  assign q_a = \mem.q_a ; //(module output)
  assign q_b = \mem.q_b ; //(module output)
  // port/rtl/sms_memory:20
  sms_dpram #(
    .widthad_a(15),
    .width_a(8),
    .init_file(" "),
    .mixed_port_rdwr("OLD_DATA"),
    .outdata_reg_a("UNREGISTERED"),
    .outdata_reg_b("UNREGISTERED"))
    mem (
    .clock_a(clock_a),
    .clock_b(clock_b),
    .address_a(address_a),
    .address_b(address_b),
    .data_a(data_a),
    .data_b(data_b),
    .wren_a(wren_a),
    .wren_b(wren_b),
    .q_a(\mem.q_a ),
    .q_b(\mem.q_b ));
endmodule
