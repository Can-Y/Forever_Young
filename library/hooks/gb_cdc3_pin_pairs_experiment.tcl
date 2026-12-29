# Snapshot-specific in-memory experiment, not production signoff.
proc gb_cdc3_pin_pairs_experiment {} {
set count 0
set a [get_pins -quiet {design_1_i/gb_capture_monitor/inst/fault_reg/C}]
set b [get_pins -quiet {design_1_i/gb_capture_static/inst/fault_sync_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_capture_monitor/inst/idle_reg/C}]
set b [get_pins -quiet {design_1_i/gb_capture_static/inst/idle_sync_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/rst_ps7_0_142M/U0/PR_OUT_DFF[0].FDRE_PER/C}]
set b [get_pins -quiet {design_1_i/gb_mm2s_mailbox/inst/mb/d_up_sync_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_vdma_watchdog/inst/divider_reg[7]/C}]
set b [get_pins -quiet {design_1_i/gb_vdma_watchdog/inst/hb_sync_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_core_reset/U0/PR_OUT_DFF[0].FDRE_PER/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/mailbox/mailbox/d_up_sync_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_rom_guard/inst/guard/fault_reg/C}]
set b [get_pins -quiet {design_1_i/gb_ps_status0/inst/faults_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_rom_guard/inst/drained_reg/C}]
set b [get_pins -quiet {design_1_i/gb_ps_status0/inst/idles_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_core_safety_src0/inst/qfault_reg/C}]
set b [get_pins -quiet {design_1_i/gb_core_safety0/inst/failed_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_core_safety_src0/inst/qready_reg/C}]
set b [get_pins -quiet {design_1_i/gb_core_safety0/inst/ready_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_core_safety_src0/inst/qretired_reg/C}]
set b [get_pins -quiet {design_1_i/gb_core_safety0/inst/retired_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/fail_cdc/source_reg/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/fail_cdc/sync_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/joystick_interface_0/inst/decoder/buttons_reg[7]/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/joy_meta_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/joystick_interface_0/inst/decoder/buttons_reg[6]/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/joy_meta_reg[1]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/joystick_interface_0/inst/decoder/buttons_reg[5]/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/joy_meta_reg[2]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/joystick_interface_0/inst/decoder/buttons_reg[4]/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/joy_meta_reg[3]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/joystick_interface_0/inst/decoder/buttons_reg[0]/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/joy_meta_reg[4]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/joystick_interface_0/inst/decoder/buttons_reg[1]/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/joy_meta_reg[5]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/joystick_interface_0/inst/decoder/buttons_reg[2]/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/joy_meta_reg[6]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/joystick_interface_0/inst/decoder/buttons_reg[3]/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/joy_meta_reg[7]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/video/fifo/ack_toggle_reg/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/video/fifo/ack_s_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/video/fifo/m_up_reg/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/video/fifo/mup_s_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
set a [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/video/fifo/s_up_reg/C}]
set b [get_pins -quiet {design_1_i/gb_full_candidate/inst/core_inst/video/fifo/sup_m_reg[0]/D}]
if {[llength $a] != 1 || [llength $b] != 1} {error "CDC pin missing or duplicated: $a -> $b"}
set cell [get_cells -of_objects $b]
if {![get_property ASYNC_REG $cell]} {error "CDC destination is not ASYNC_REG: $cell"}
set_false_path -to $b
incr count
puts "GB_CDC3_PIN_PAIRS $count"
}
