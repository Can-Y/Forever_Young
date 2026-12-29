// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module sprom_Brtl_14_8_4176bb1d137d5ed1ec3983889588837cfdfebd1c
  (input  [13:0] address,
   input  clock,
   output [7:0] q);
  wire [7:0] \mem.q ;
  assign q = \mem.q ; //(module output)
  // port/rtl/sms_memory:62
  sms_sprom #(
    .widthad_a(14),
    .width_a(8),
    .init_file("rtl/mboot.mif"),
    .outdata_reg_a("UNREGISTERED"))
    mem (
    .clock(clock),
    .address(address),
    .q(\mem.q ));
endmodule
