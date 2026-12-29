# Diagnostic hook for the registered-source capture candidate only.
# A false path is permitted only for the first D input of a two-stage
# synchronizer whose immediate source is a sequential primitive.
source [file join [file dirname [info script]] gb30_user_constraints_hook.tcl]

set base design_1_i/gb_capture_static/inst/txn
foreach signal {arms acks dones seen_c frame_c abort_c active_c fault_c} {
 set first [get_cells -quiet [format {%s/%s_reg[0]} $base $signal]]
 set second [get_cells -quiet [format {%s/%s_reg[1]} $base $signal]]
 if {[llength $first] != 1 || [llength $second] != 1} {error "missing $signal synchronizer stages"}
 if {![get_property ASYNC_REG $first] || ![get_property ASYNC_REG $second]} {error "missing ASYNC_REG for $signal"}
 set d [get_pins -quiet -of_objects $first -filter {REF_PIN_NAME == D}]
 # Follow hierarchical boundary pins; a direct get_nets only sees the
 # local segment and misses a source register in a sibling BD cell.
 set out [get_pins -quiet -filter {REF_PIN_NAME == Q} [all_fanin -to $d -flat -levels 1]]
 set driver [get_cells -quiet -of_objects $out]
 if {[llength $d] != 1 || [llength $driver] != 1 || ![get_property IS_SEQUENTIAL $driver]} {error "unregistered CDC source for $signal: $driver"}
 set_false_path -to $d
 puts "GB_CAPTURE_CDC $signal registered_source=$driver destination=$d"
}
report_exceptions -coverage -file [pwd]/gb30_capture_cdc_coverage.rpt
report_exceptions -ignored -file [pwd]/gb30_capture_cdc_ignored.rpt

