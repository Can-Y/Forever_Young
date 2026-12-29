# Diagnostic extension for the registered capture-lock source.
source [file join [file dirname [info script]] gb30_capture_cdc_fix_hook.tcl]
set a [get_cells -quiet {design_1_i/gb_cap_lock/inst/locked_sync_reg[0]}]
set b [get_cells -quiet {design_1_i/gb_cap_lock/inst/locked_sync_reg[1]}]
if {[llength $a] != 1 || [llength $b] != 1 || ![get_property ASYNC_REG $a] || ![get_property ASYNC_REG $b]} {error "missing capture-lock synchronizer"}
set d [get_pins -quiet -of_objects $a -filter {REF_PIN_NAME == D}]
set q [get_pins -quiet -filter {REF_PIN_NAME == Q} [all_fanin -to $d -flat -levels 1]]
set driver [get_cells -quiet -of_objects $q]
if {[llength $driver] != 1 || [get_property NAME $driver] ne {design_1_i/gb_cap_reset_locked/inst/locked_reg}} {error "capture-lock source not registered as expected: $driver"}
set_false_path -to $d
report_exceptions -coverage -file [pwd]/gb30_cap_lock_cdc_coverage.rpt
report_exceptions -ignored -file [pwd]/gb30_cap_lock_cdc_ignored.rpt
puts "GB_CAP_LOCK_REGISTERED_CDC source=$driver first=$d"
set vio_dbg_hub [get_debug_cores -quiet dbg_hub]
if {[llength $vio_dbg_hub] != 1} {error "Expected one debug hub before opt_design; found $vio_dbg_hub"}
set_property C_CLK_INPUT_FREQ_HZ 100000000 $vio_dbg_hub
puts "GB_DEBUG_HUB_INPUT_HZ [get_property C_CLK_INPUT_FREQ_HZ $vio_dbg_hub]"

