# Experimental CDC constraints: preserve only the attributed first-stage
# synchronizer D-pin exception from snes_1080p_cdc_candidate_v5.xdc.
# Deliberately omit its broad PS-reset-to-functional-register exception.
set snes_first [get_cells -hier -quiet -regexp {.*(qsync|hsync|safesync|stopsync|quietsync|modesync|game_rst_sync|ordered_stop_sync|ack_sync|retire_sync|retire_fault_sync|req_sync|d_up_sync|stop_sync|frozen_sync|fault_sync|idle_sync|write_idle_sync|write_fault_sync|hb_sync|lock_sync|locked_sync|bridge_fault_sync|mode_ready_sync|mode_active_sync|ack_s|req_m|mup_s|sup_m|arms|acks|dones|seen_c|frame_c|abort_c|active_c|fault_c)_reg\[0\]$}]
set snes_first [filter $snes_first {ASYNC_REG == TRUE}]
set snes_first_d [get_pins -quiet -of_objects $snes_first -filter {REF_PIN_NAME == D}]
set_false_path -to $snes_first_d
