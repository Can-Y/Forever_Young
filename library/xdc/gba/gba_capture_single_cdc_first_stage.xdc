# Eight individually audited registered single-bit CDC first stages.
 # No global clock groups; interstage and multi-bit paths stay timed.
set_false_path -from [get_pins -hier -regexp {.*gba_arm_policy/inst/arm_allowed_reg/C}] -to [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/arms_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*gba_capture_registered/inst/guard/frame_ack_reg/C}] -to [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/acks_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*gba_capture_registered/inst/guard/abort_done_reg/C}] -to [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/dones_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/used_reg/C}] -to [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/seen_c_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/frame_latched_reg/C}] -to [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/frame_c_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/abort_latched_reg/C}] -to [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/abort_c_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/cap_active_registered_reg/C}] -to [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/active_c_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/fault_latched_reg/C}] -to [get_pins -hier -regexp {.*gba_capture_registered/inst/txn/fault_c_reg\[0\]/D}]
