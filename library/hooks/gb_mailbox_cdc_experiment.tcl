# In-memory experiment only: invoke on a synthesized/implemented GB snapshot.
# The PS/core and PS/MM2S bundled-data protocols must hold the payload until
# the corresponding synchronized toggle completes. 6.9 ns is below the
# shortest nominal destination period (7 ns); it is not a signoff margin.
# Never apply a clock-group exception across these paths.
proc gb_mailbox_cdc_experiment {prefix} {
 set request_src [get_cells -hier -quiet -regexp [format {.*%s/request_(seq|opcode|addr|data|strb)_reg\[[0-9]+\]} $prefix]]
 set request_dst [get_cells -hier -quiet -regexp [format {.*%s/d_cmd_(seq|opcode|addr|data|strb)_reg\[[0-9]+\]} $prefix]]
 set response_src [get_cells -hier -quiet -regexp [format {.*%s/response_(seq|code|data)_reg\[[0-9]+\]} $prefix]]
 set response_dst [get_cells -hier -quiet -regexp [format {.*%s/captured_(seq|code|data)_reg\[[0-9]+\]} $prefix]]
 foreach x {request_src request_dst response_src response_dst} {
  if {[llength [set $x]] == 0} {error "missing $x in $prefix"}
 }
 set req0 [get_cells -hier -quiet -regexp [format {.*%s/req_sync_reg\[0\]} $prefix]]
 set ack0 [get_cells -hier -quiet -regexp [format {.*%s/ack_sync_reg\[0\]} $prefix]]
 set req1 [get_cells -hier -quiet -regexp [format {.*%s/req_sync_reg\[1\]} $prefix]]
 set ack1 [get_cells -hier -quiet -regexp [format {.*%s/ack_sync_reg\[1\]} $prefix]]
 foreach c [concat $req0 $ack0 $req1 $ack1] {
  if {![get_property ASYNC_REG $c]} {error "missing ASYNC_REG on $c"}
 }
 foreach stage {req0 req1 ack0 ack1} {
  if {[llength [set $stage]] != 1} {error "unexpected $stage synchronizer count in $prefix"}
 }
 set_max_delay -datapath_only 6.9 -from $request_src -to $request_dst
 set_max_delay -datapath_only 6.9 -from $response_src -to $response_dst
 set_false_path -to [get_pins -of_objects $req0 -filter {REF_PIN_NAME == D}]
 set_false_path -to [get_pins -of_objects $ack0 -filter {REF_PIN_NAME == D}]
 puts "GB_MAILBOX_EXPERIMENT $prefix request=[llength $request_src]/[llength $request_dst] response=[llength $response_src]/[llength $response_dst] sync=2"
}
