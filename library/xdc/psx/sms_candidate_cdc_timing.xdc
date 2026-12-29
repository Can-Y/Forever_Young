# Targeted CDC timing exceptions for PSX on TV11 (replaces removed SMS ROM
# tap/guard paths and adds PSX first-stage synchronizer paths).
# Keep inter-stage synchronizer FFs and synchronous clk1x/clk2x/clk3x paths timed.

# PSX managed wrapper single-bit first-stage synchronizers
set_false_path -from [get_cells -hier -filter {NAME =~ */psx_managed_0/inst/fatal_ps_reg}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/fatal_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */psx_usb_abi32_0/inst/selected_reg*}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/btn_meta_reg*/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */psx_managed_0/inst/control/halt_reg}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/halt_2x_reg[0]/D || NAME =~ */psx_managed_0/inst/halt_3x_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */psx_managed_0/inst/u_ram_bridge/fault_reg}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/rflt_1x_reg[0]/D || NAME =~ */psx_managed_0/inst/rflt_ps_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */psx_managed_0/inst/u_vram_bridge/fault_reg}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/vflt_1x_reg[0]/D || NAME =~ */psx_managed_0/inst/vflt_ps_reg[0]/D}]
set_false_path -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/rdrn_1x_reg[0]/D || NAME =~ */psx_managed_0/inst/rdrn_ps_reg[0]/D || NAME =~ */psx_managed_0/inst/vdrn_1x_reg[0]/D || NAME =~ */psx_managed_0/inst/vdrn_ps_reg[0]/D}]

# PSX async mailbox crossings
set_false_path -from [get_cells -hier -filter {NAME =~ */mailbox/req_toggle_reg}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/mailbox/req_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */mailbox/ack_toggle_reg}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/mailbox/ack_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */u_rst_1x/arststages_ff_reg*}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/mailbox/d_up_sync_reg[0]/D}]
set_max_delay -datapath_only 8.000 -from [get_cells -hier -filter {NAME =~ */mailbox/request_seq_reg* || NAME =~ */mailbox/request_opcode_reg* || NAME =~ */mailbox/request_addr_reg* || NAME =~ */mailbox/request_data_reg* || NAME =~ */mailbox/request_strb_reg*}] -to [get_cells -hier -filter {NAME =~ */mailbox/d_cmd_seq_reg* || NAME =~ */mailbox/d_cmd_opcode_reg* || NAME =~ */mailbox/d_cmd_addr_reg* || NAME =~ */mailbox/d_cmd_data_reg* || NAME =~ */mailbox/d_cmd_strb_reg*}]
set_max_delay -datapath_only 8.000 -from [get_cells -hier -filter {NAME =~ */mailbox/response_seq_reg* || NAME =~ */mailbox/response_code_reg* || NAME =~ */mailbox/response_data_reg*}] -to [get_cells -hier -filter {NAME =~ */mailbox/response_seq_capture_reg* || NAME =~ */mailbox/response_code_capture_reg* || NAME =~ */mailbox/response_data_capture_reg*}]
# Fault codes are sticky once fault asserts and read only via mailbox cmd 32
set_false_path -from [get_cells -hier -filter {NAME =~ */psx_managed_0/inst/u_ram_bridge/fault_code_reg* || NAME =~ */psx_managed_0/inst/u_vram_bridge/fault_code_reg*}] -to [get_cells -hier -filter {NAME =~ */psx_managed_0/inst/control/rsp_data_reg*}]

# Video line handoff uses an XPM async descriptor FIFO and dual-clock RAM.

# PSX internal clkvid <-> clk1x/clk2x videoout & core resets
set_false_path -from [get_cells -hier -filter {NAME =~ */psx_managed_0/inst/u_rst_1x/arststages_ff_reg* || NAME =~ */psx_managed_0/inst/u_rst_2x/arststages_ff_reg* || NAME =~ */psx_managed_0/inst/u_rst_3x/arststages_ff_reg* || NAME =~ */psx_managed_0/inst/u_rst_vid/arststages_ff_reg* || NAME =~ */psx_managed_0/inst/u_rst_ps/arststages_ff_reg*}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/*_reg*/PRE || NAME =~ */psx_managed_0/inst/*_reg*/CLR}]
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_boot_reset_source_0/inst/y_reg}] -to [get_pins -hier -filter {NAME =~ */psx_managed_0/inst/u_rst_*/arststages_ff_reg*/PRE}]
set_false_path -from [get_cells -hier -filter {NAME =~ */video_fifo/s_up_reg}] -to [get_pins -hier -filter {NAME =~ */video_fifo/sup_m_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */video_fifo/m_up_reg}] -to [get_pins -hier -filter {NAME =~ */video_fifo/mup_s_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */video_fifo/ack_toggle_reg}] -to [get_pins -hier -filter {NAME =~ */video_fifo/ack_s_reg[0]/D}]

# Existing TV11 shell synchronizers
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_mm2s_tap_0/inst/idle_registered_reg}] -to [get_pins -hier -filter {NAME =~ */sms_mm2s_status_0/inst/idle_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_mm2s_tap_0/inst/monitor/fault_reg}] -to [get_pins -hier -filter {NAME =~ */sms_mm2s_status_0/inst/fault_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_regs_0/inst/local_reset_reg}] -to [get_pins {design_1_i/sms_mem_watchdog_0/inst/mon_reset_sync_reg[0]/PRE design_1_i/sms_mem_watchdog_0/inst/mon_reset_sync_reg[1]/PRE}]
set_false_path -from [get_cells {design_1_i/sms_mem_watchdog_0/inst/divider_reg[7]}] -to [get_pins {design_1_i/sms_mem_watchdog_0/inst/hb_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_axi_tap_1/inst/monitor/fault_reg}] -to [get_pins {design_1_i/sms_write_status_1/inst/fault_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_axi_tap_1/inst/idle_registered_reg}] -to [get_pins {design_1_i/sms_write_status_1/inst/idle_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */rst_ps7_0_100M/U0/PR_OUT_DFF*FDRE_PER || NAME =~ */sms_static_supervisor_0/inst/boot_reset_reg || NAME =~ */sms_lock_supervisor_0/inst/boot_reset_reg || NAME =~ */sms_boot_reset_source_0/inst/y_reg}] -to [get_pins -of_objects [get_cells -hier -filter {NAME =~ */video_fifo/fifo_reset_crossing/request_pipe_reg* || NAME =~ */video_fifo/srst_pipe_reg* || NAME =~ */video_fifo/mrst_pipe_reg* || NAME =~ */sms_mem_watchdog_0/inst/mon_reset_sync_reg*}] -filter {REF_PIN_NAME == PRE}]
set_false_path -from [get_ports joystick_scl] -to [get_pins {design_1_i/joystick_interface_0/inst/reader/scl_sync_reg[0]/D}]
set_false_path -from [get_ports joystick_sda] -to [get_pins {design_1_i/joystick_interface_0/inst/reader/sda_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_vdma_reset_seq_0/inst/stream_tick_reg}] -to [get_pins {design_1_i/sms_vdma_reset_seq_0/inst/st_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_vdma_reset_seq_0/inst/mem_div_reg[2]}] -to [get_pins {design_1_i/sms_vdma_reset_seq_0/inst/mt_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_regs_0/inst/vdma_freeze_memory_reg}] -to [get_pins {design_1_i/sms_axi_tap_1/inst/fence/req_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_axi_tap_1/inst/fence/ack_mem_reg}] -to [get_pins {design_1_i/sms_axi_tap_1/inst/fence/ack_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_axi_tap_1/inst/fence/fault_mem_reg}] -to [get_pins {design_1_i/sms_axi_tap_1/inst/fence/fault_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/rst_ps7_0_142M/U0/PR_OUT_DFF[0].FDRE_PER}] -to [get_pins {design_1_i/sms_axi_tap_1/inst/fence/crst_reg[0]/PRE design_1_i/sms_axi_tap_1/inst/fence/crst_reg[1]/PRE}]
set_false_path -from [get_cells {design_1_i/sms_vdma_reset_seq_0/inst/vdma_resetn_reg}] -to [get_pins {design_1_i/sms_vdma_mem_reset_sync/inst/pipe_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_vdma_reset_seq_0/inst/access_ready_reg}] -to [get_pins {design_1_i/sms_vdma_converter_reset_0/inst/m/pipe_reg[0]/D}]
set_false_path -to [get_pins {design_1_i/sms_capture_regs_0/inst/ts_reg[0]/D design_1_i/sms_capture_regs_0/inst/ra_reg[0]/D design_1_i/sms_capture_regs_0/inst/ma_reg[0]/D design_1_i/sms_mm2s_tap_0/inst/req_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_arm_source_0/inst/arm_registered_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/arms_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_guard_0/inst/frame_ack_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/acks_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_guard_0/inst/abort_done_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/dones_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/used_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/seen_c_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/frame_latched_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/frame_c_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/abort_latched_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/abort_c_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/fault_latched_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/fault_c_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/capture_active_source_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/active_c_reg[0]/D}]
# PSX_MiSTer clk1x/clk2x <-> clkvid async boundary (videoout uses dual-clock DPRAMs / FIFOs)
set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier -filter {NAME =~ */psx_core_clock_0/inst/u_mmcm/immcm/CLKOUT*}]] -group [get_clocks -of_objects [get_pins -hier -filter {NAME =~ */psx_vid_clock_0/inst/u_mmcm/immcm/CLKOUT0}]]
set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier -filter {NAME =~ */psx_core_clock_0/inst/u_mmcm/immcm/CLKOUT*}]] -group [get_clocks clk_fpga_0]
set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier -filter {NAME =~ */psx_core_clock_0/inst/u_mmcm/immcm/CLKOUT*}]] -group [get_clocks clk_fpga_1]
set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier -filter {NAME =~ */psx_vid_clock_0/inst/u_mmcm/immcm/CLKOUT0}]] -group [get_clocks clk_fpga_0]
set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier -filter {NAME =~ */psx_vid_clock_0/inst/u_mmcm/immcm/CLKOUT0}]] -group [get_clocks clk_fpga_1]
