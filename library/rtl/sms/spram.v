// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module spram_Brtl_14_8_41b67121d80451a1215f2cb3ab96d324e3c3d87d
  (input  [13:0] address,
   input  clock,
   input  [7:0] data,
   input  wren,
   output [7:0] q);
  wire [7:0] \mem.q ;
  assign q = \mem.q ; //(module output)
  // port/rtl/sms_memory:42
  sms_spram #(
    .widthad_a(14),
    .width_a(8),
    .init_file("none"),
    .outdata_reg_a("UNREGISTERED"))
    mem (
    .clock(clock),
    .address(address),
    .data(data),
    .wren(wren),
    .q(\mem.q ));
endmodule
