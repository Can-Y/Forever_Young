# Single-bit crossings: source flops feed only the verified first synchronizer
# stages. The paths between synchronizer stages remain timed.
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_managed_0/inst/fatal_ps_reg}] -to [get_pins {design_1_i/sms_managed_0/inst/fatal_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_mm2s_tap_0/inst/idle_registered_reg}] -to [get_pins {design_1_i/sms_mm2s_status_0/inst/idle_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_rom_source_tap_0/inst/idle_registered_reg}] -to [get_pins {design_1_i/sms_rom_source_status_0/inst/idle_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */mailbox/req_toggle_reg}] -to [get_pins {design_1_i/sms_managed_0/inst/mailbox/req_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */mailbox/ack_toggle_reg}] -to [get_pins {design_1_i/sms_managed_0/inst/mailbox/ack_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_rom_guard_0/inst/impl/fault_reg}] -to [get_pins {design_1_i/sms_rom_status_0/inst/fault_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_rom_guard_0/inst/drained_registered_reg}] -to [get_pins {design_1_i/sms_rom_status_0/inst/idle_sync_reg[0]/D}]
# Asynchronous assertion into the watchdog reset synchronizer only.
# Both stages release on mon_clk. Keep Q -> D and divider recovery timed.
set_false_path -from [get_cells {design_1_i/sms_capture_regs_0/inst/local_reset_reg}] -to [get_pins {design_1_i/sms_mem_watchdog_0/inst/mon_reset_sync_reg[0]/PRE design_1_i/sms_mem_watchdog_0/inst/mon_reset_sync_reg[1]/PRE}]
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_mm2s_tap_0/inst/monitor/fault_reg}] -to [get_pins {design_1_i/sms_mm2s_status_0/inst/fault_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */sms_rom_source_tap_0/inst/monitor/fault_reg}] -to [get_pins {design_1_i/sms_rom_source_status_0/inst/fault_sync_reg[0]/D}]
set_false_path -from [get_cells -hier -filter {NAME =~ */core_reset_synchronizer/arststages_ff_reg*}] -to [get_pins {design_1_i/sms_managed_0/inst/mailbox/d_up_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_mem_watchdog_0/inst/divider_reg[7]}] -to [get_pins {design_1_i/sms_mem_watchdog_0/inst/hb_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_axi_tap_1/inst/monitor/fault_reg}] -to [get_pins {design_1_i/sms_write_status_1/inst/fault_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_axi_tap_1/inst/idle_registered_reg}] -to [get_pins {design_1_i/sms_write_status_1/inst/idle_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_managed_0/inst/platform/video_fifo/s_up_reg}] -to [get_pins {design_1_i/sms_managed_0/inst/platform/video_fifo/sup_m_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_managed_0/inst/platform/video_fifo/m_up_reg}] -to [get_pins {design_1_i/sms_managed_0/inst/platform/video_fifo/mup_s_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_managed_0/inst/platform/video_fifo/ack_toggle_reg}] -to [get_pins {design_1_i/sms_managed_0/inst/platform/video_fifo/ack_s_reg[0]/D}]

# These two-flop reset synchronizers asynchronously assert both PRE pins and
# synchronously release via their D paths. Exempt only the traced PS-domain
# reset-source flops to those PRE pins; the interstage D paths remain timed.
# This does not waive LUTAR reset-glitch analysis or isolation requirements.
set_false_path -from [get_cells -hier -filter {NAME =~ */rst_ps7_0_100M/U0/PR_OUT_DFF*FDRE_PER || NAME =~ */sms_static_supervisor_0/inst/boot_reset_reg || NAME =~ */sms_lock_supervisor_0/inst/boot_reset_reg || NAME =~ */sms_boot_reset_source_0/inst/y_reg}] -to [get_pins -of_objects [get_cells -hier -filter {NAME =~ */video_fifo/fifo_reset_crossing/request_pipe_reg* || NAME =~ */video_fifo/srst_pipe_reg* || NAME =~ */video_fifo/mrst_pipe_reg* || NAME =~ */sms_mem_watchdog_0/inst/mon_reset_sync_reg*}] -filter {REF_PIN_NAME == PRE}]

# Bundled mailbox payload is held from toggle launch until acknowledgement;
# destination samples only after a two-flop toggle synchronizer. Eight ns is
# less than the minimum two destination periods of both clock domains here.
# Do not replace these bounded paths with a broad asynchronous clock group.
set_max_delay -datapath_only 8.000 -from [get_cells -hier -filter {NAME =~ */mailbox/request_seq_reg* || NAME =~ */mailbox/request_opcode_reg* || NAME =~ */mailbox/request_addr_reg* || NAME =~ */mailbox/request_data_reg* || NAME =~ */mailbox/request_strb_reg*}] -to [get_cells -hier -filter {NAME =~ */mailbox/d_cmd_seq_reg* || NAME =~ */mailbox/d_cmd_opcode_reg* || NAME =~ */mailbox/d_cmd_addr_reg* || NAME =~ */mailbox/d_cmd_data_reg* || NAME =~ */mailbox/d_cmd_strb_reg*}]
set_max_delay -datapath_only 8.000 -from [get_cells -hier -filter {NAME =~ */mailbox/response_seq_reg* || NAME =~ */mailbox/response_code_reg* || NAME =~ */mailbox/response_data_reg*}] -to [get_cells -hier -filter {NAME =~ */mailbox/response_seq_capture_reg* || NAME =~ */mailbox/response_code_capture_reg* || NAME =~ */mailbox/response_data_capture_reg*}]

# I2C pins are asynchronous open-drain inputs; the sole input endpoints are
# the first ASYNC_REG synchronizer stages. Interstage paths remain timed.
# This exception does not specify external I2C setup/hold or output timing.
set_false_path -from [get_ports joystick_scl] -to [get_pins {design_1_i/joystick_interface_0/inst/reader/scl_sync_reg[0]/D}]
set_false_path -from [get_ports joystick_sda] -to [get_pins {design_1_i/joystick_interface_0/inst/reader/sda_sync_reg[0]/D}]

# VDMA boot sequencer heartbeat crossings: registered single-bit toggles.
# The 142.857 MHz heartbeat toggles once per four input cycles; both heartbeat
# transitions are slower than half the 100 MHz PS sample clock. Only first
# synchronizer inputs are excepted; the interstage paths remain timed.
set_false_path -from [get_cells {design_1_i/sms_vdma_reset_seq_0/inst/stream_tick_reg}] -to [get_pins {design_1_i/sms_vdma_reset_seq_0/inst/st_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_vdma_reset_seq_0/inst/mem_div_reg[2]}] -to [get_pins {design_1_i/sms_vdma_reset_seq_0/inst/mt_sync_reg[0]/D}]

# Only asynchronous inputs to the first stages of the write fence are exempt;
# the synchronizer interstage paths remain timed in their destination domains.
set_false_path -from [get_cells {design_1_i/sms_capture_regs_0/inst/vdma_freeze_memory_reg}] -to [get_pins {design_1_i/sms_axi_tap_1/inst/fence/req_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_axi_tap_1/inst/fence/ack_mem_reg}] -to [get_pins {design_1_i/sms_axi_tap_1/inst/fence/ack_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_axi_tap_1/inst/fence/fault_mem_reg}] -to [get_pins {design_1_i/sms_axi_tap_1/inst/fence/fault_sync_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/rst_ps7_0_142M/U0/PR_OUT_DFF[0].FDRE_PER}] -to [get_pins {design_1_i/sms_axi_tap_1/inst/fence/crst_reg[0]/PRE design_1_i/sms_axi_tap_1/inst/fence/crst_reg[1]/PRE}]
# PS-to-memory reset requests enter only the first destination synchronizer
# stage; retain normal timing between all subsequent stages.
set_false_path -from [get_cells {design_1_i/sms_vdma_reset_seq_0/inst/vdma_resetn_reg}] -to [get_pins {design_1_i/sms_vdma_mem_reset_sync/inst/pipe_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_vdma_reset_seq_0/inst/access_ready_reg}] -to [get_pins {design_1_i/sms_vdma_converter_reset_0/inst/m/pipe_reg[0]/D}]

# Registered capture controls and status cross to their respective first
# ASYNC_REG stages. All later stages remain timed at the destination clock.
set_false_path -to [get_pins {design_1_i/sms_capture_regs_0/inst/ts_reg[0]/D design_1_i/sms_capture_regs_0/inst/ra_reg[0]/D design_1_i/sms_capture_regs_0/inst/ma_reg[0]/D design_1_i/sms_mm2s_tap_0/inst/req_reg[0]/D design_1_i/sms_rom_source_tap_0/inst/req_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_arm_source_0/inst/arm_registered_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/arms_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_guard_0/inst/frame_ack_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/acks_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_guard_0/inst/abort_done_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/dones_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/used_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/seen_c_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/frame_latched_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/frame_c_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/abort_latched_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/abort_c_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/fault_latched_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/fault_c_reg[0]/D}]
set_false_path -from [get_cells {design_1_i/sms_capture_transaction_0/inst/gate/capture_active_source_reg}] -to [get_pins {design_1_i/sms_capture_transaction_0/inst/gate/active_c_reg[0]/D}]
