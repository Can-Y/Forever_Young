# User-requested broad reset-path experiment; apply only in memory to an
# isolated checkpoint and audit coverage. This suppresses recovery/removal on
# selected asynchronous reset pins. It cannot establish reset safety.
# A pin named R or S is often used for ordinary control, not reset, so select
# it only when the connected synthesized net contains rst/reset. Some reset
# paths may be hidden in LUT logic; this is not proof that every synchronous
# reset path has been identified. Do not false-path all R/S pins globally.
proc gb_reset_false_paths_experiment {} {
 # Clock-management reset pins are not timing endpoints; do not include them.
 set prim [get_cells -hier -filter {IS_PRIMITIVE && IS_SEQUENTIAL && REF_NAME !~ MMCME2* && REF_NAME !~ PLLE2*}]
 set selected {}
 foreach n {PRE CLR RST RSTA RSTB RSTRAMARSTRAM RSTRAMB RSTREGARSTREG RSTREGB} {
  set pins [get_pins -quiet -of_objects $prim -filter "REF_PIN_NAME == $n && DIRECTION == IN"]
  puts "GB_RESET_ENDPOINT $n [llength $pins]"
  set selected [concat $selected $pins]
 }
 foreach n {R S} {
  set pins [get_pins -quiet -of_objects $prim -filter "REF_PIN_NAME == $n && DIRECTION == IN"]
  set matched 0
  foreach pin $pins {
   set net [get_nets -quiet -of_objects $pin]
   if {[regexp -nocase {(reset|rst)} $net]} {lappend selected $pin; incr matched}
  }
  puts "GB_RESET_ENDPOINT $n matched_name=$matched of=[llength $pins]"
 }
 if {[llength $selected] == 0} {error "no reset endpoints found"}
 set_false_path -to $selected
 puts "GB_RESET_EXPERIMENT_SELECTED [llength $selected]"
}
