# Candidates: exact registered single-bit source to first synchronizer D.
 # Audit source, zero logic, ASYNC_REG and every interstage path before use.
set_false_path -from [get_pins -hier -regexp {^design_1_i/gba_clock_monitor/inst/monitor/divider_reg\[2\]/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_clock_monitor/inst/monitor/sampled_reg\[0\]/D$}]
set_false_path -from [get_pins -hier -regexp {^design_1_i/gba_video_split/inst/bridge/token_fifo/ack_toggle_reg/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_video_split/inst/bridge/token_fifo/ack_s_reg\[0\]/D$}]
set_false_path -from [get_pins -hier -regexp {^design_1_i/gba_video_split/inst/bridge/token_fifo/s_up_reg/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_video_split/inst/bridge/token_fifo/sup_m_reg\[0\]/D$}]
set_false_path -from [get_pins -hier -regexp {^design_1_i/gba_video_split/inst/bridge/token_fifo/m_up_reg/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_video_split/inst/bridge/token_fifo/mup_s_reg\[0\]/D$}]
set_false_path -from [get_pins -hier -regexp {^design_1_i/gba_write_fence/inst/fence/fault_mem_reg/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_write_fence/inst/fence/fault_sync_reg\[0\]/D$}]
set_false_path -from [get_pins -hier -regexp {^design_1_i/gba_registered_merge/inst/freeze_reg/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_write_fence/inst/fence/req_sync_reg\[0\]/D$}]
set_false_path -from [get_pins -hier -regexp {^design_1_i/gba_write_fence/inst/fence/ack_mem_reg/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_write_fence/inst/fence/ack_sync_reg\[0\]/D$}]
