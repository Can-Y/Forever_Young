# AX7020 / SNES
set top v9_top
set repo library/ip
set drp {library/rtl/common/mmcme2_drp.v}
rtl {library/rtl/common/joystick_decode.sv}
rtl {library/rtl/common/joystick_i2c.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/common/nes_clock_7series.v}
rtl {library/rtl/snes/snes_standalone_clock.sv}
rtl {library/rtl/snes/snes_standalone_mmcm.v}
rtl {library/rtl/snes/snes_standalone_status.v}
rtl {library/rtl/snes/snes_boot_lock_guard.v}
rtl {library/rtl/snes/snes_fault_or.v}
rtl {library/rtl/snes/snes_joystick_combo.sv}
rtl {library/rtl/snes/snes_joystick_combo_bd.v}
rtl {library/rtl/common/snes_mailbox_regs.sv}
rtl {library/rtl/snes/snes_mailbox_bd.v}
rtl {library/rtl/snes/snes_core_reset_sync.v}
rtl {library/rtl/common/dfx_write_drain.sv}
rtl {library/rtl/snes/snes_capture_axi_monitor_bd.v}
rtl {library/rtl/snes/snes_zero32.v}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/snes/snes_axis_scaler_mux.v}
rtl {library/rtl/snes/gba_video_cdc_bridge.sv}
rtl {library/rtl/snes/snes_video_cdc_xpm_local_reset.sv}
rtl {library/rtl/snes/snes_capture_cdc_bd_v2.v}
rtl {library/rtl/common/snes_capture_reset_pair.v}
rtl {library/rtl/snes/snes_reset_not.v}
rtl {library/rtl/snes/snes_capture_boot_lock_guard.v}
rtl {library/rtl/snes/snes_capture_inhibit.v}
rtl {library/rtl/snes/dfx_async_mailbox.sv}
rtl {library/rtl/common/snes_mailbox_reset_guard.sv}
rtl {library/rtl/snes/snes_mm2s_ctrl_target.sv}
rtl {library/rtl/snes/snes_mm2s_mailbox_bd.v}
rtl {library/rtl/snes/snes_return_ack_guard.v}
rtl {library/rtl/snes/snes_quiesce_identity_regs.v}
rtl {library/rtl/snes/snes_axi_fail_guard_idle_exp.sv}
rtl {library/rtl/snes/snes_axi_fail_guard_idle_bd.v}
rtl {library/rtl/snes/snes_burst_stage_exp.sv}
rtl {library/rtl/snes/snes_capture_fence_candidate.v}
rtl {library/rtl/snes/snes_fast_clock_watchdog.sv}
rtl {library/rtl/snes/snes_capture_clock_watchdog_bd.v}
rtl {library/rtl/snes/CX4Map.v}
rtl {library/rtl/snes/SNES.v}
rtl {library/rtl/snes/cheatcodes.v}
rtl {library/rtl/snes/snes_bsram_bridge_bank.v}
rtl {library/rtl/snes/snes_bsram_ddr_control.v}
rtl {library/rtl/snes/snes_bsram_request_capture.v}
rtl {library/rtl/snes/snes_core_cx4_candidate.v}
rtl {library/rtl/snes/snes_core_local_candidate.v}
rtl {library/rtl/snes/snes_cx4_fabric_candidate.v}
rtl {library/rtl/snes/snes_cx4_lorom_frontend.v}
rtl {library/rtl/snes/snes_cx4_request_decode.v}
rtl {library/rtl/snes/snes_ddr_bridge.v}
rtl {library/rtl/snes/snes_dfx_boundary_ordered_local_s6.v}
rtl {library/rtl/snes/snes_local_mem_candidate.v}
rtl {library/rtl/snes/snes_mailbox_control.v}
rtl {library/rtl/snes/snes_mailbox_save_control.v}
rtl {library/rtl/snes/snes_memory.v}
rtl {library/rtl/snes/snes_ppu_sampler.v}
rtl {library/rtl/snes/snes_ppu_sampler_commit.v}
rtl {library/rtl/snes/snes_rm_boundary.v}
rtl {library/rtl/snes/snes_save_boot_guard.v}
rtl {library/rtl/snes/snes_shared_byte_arbiter.v}
rtl {library/rtl/snes/snes_sticky_fault_cdc_local_reset.v}
rtl {library/rtl/snes/snes_three_request_scheduler.v}
rtl {library/rtl/snes/snes_video_axis.v}
rtl {library/rtl/gba_snes/dfx_identity.sv}
rtl {library/rtl/snes/snes_async_channel_local_reset.sv}
rtl {library/rtl/snes/snes_axi_cdc_ordered_repeat_v2.sv}
rtl {library/rtl/snes/snes_buttons_cdc_local_reset.sv}
rtl {library/rtl/snes/snes_game_reset_guard_candidate.sv}
rtl {library/rtl/snes/snes_ordered_stop_local_reset.sv}
rtl {library/rtl/snes/snes_pad_serial_candidate.sv}
rtl {library/rtl/snes/snes_source_retire_exp.sv}
rtl {library/rtl/snes/snes_video_cdc_bridge_reset_v2.sv}
rtl {library/rtl/snes/snes_standalone_sticky_bd.v}
rtl {library/rtl/snes/snes_hp1_ordered_status_v2.v}
rtl {library/rtl/snes/snes_capture_status_merge_registered.v}
rtl {library/rtl/snes/snes_capture_stop_cdc_registered.v}
rtl {library/rtl/snes/snes_mm2s_status_registered.v}
rtl {library/rtl/snes/snes_mm2s_ar_stage_v2.sv}
rtl {library/rtl/snes/snes_mm2s_mode_guard.sv}
rtl {library/rtl/snes/snes_mm2s_read_fence_preclassified.sv}
rtl {library/rtl/snes/snes_mm2s_read_retire.sv}
rtl {library/rtl/snes/snes_mm2s_bridge_preclassified.v}
rtl {library/rtl/snes/retro_usr_access.sv} file_type {Verilog}
rtl {library/rtl/snes/snes_abi32_buttons.sv}
rtl {library/rtl/snes/snes_usb32_merge.sv} file_type {Verilog}
rtl {library/rtl/snes/ps_vdma_observer.sv}
rtl {library/rtl/snes/ps_vdma_tap.v}
rtl {library/rtl/snes/snes_terminal_discard.v}
rtl {library/rtl/common/snes_capture_release_guard.sv}
rtl {library/rtl/snes/snes_capture_transaction_registered.sv}
rtl {library/rtl/snes/snes_capture_static_ps8.v}
rtl {library/rtl/snes/ps_capture_owner.v}
rtl {library/rtl/snes/snes_capture_regs_owned.v}
rtl {library/rtl/snes/sn24_hp1_status.v}
rtl {library/rtl/snes/sn24_quiesce_regs.v}
rtl {library/rtl/snes/snes_reset_pins.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/snes/v9_bd.v}
rtl {library/rtl/snes/v9_design_1_snes_ordered_new_0.v}
rtl {library/rtl/snes/v9_snes_dfx_boundary_ordered_local_s6.v}
rtl {library/rtl/snes/v9_snes_standalone_sticky_bd.v}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/snes/v9_top.v}
rtl {library/data/snes/drom.mem}
design_bd {library/bd/snes/design_1.bd}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/snes/snes_capture_clock_cdc.xdc} used_in {synthesis implementation}
constraint {library/xdc/snes/snes_scaler_cdc.xdc} used_in {synthesis implementation}
constraint {library/xdc/snes/snes_mailbox_bundled_candidate.xdc} used_in {synthesis implementation}
constraint {library/xdc/snes/retro_usr_timestamp.xdc} used_in {synthesis implementation}
constraint {library/xdc/snes/reset_sync_impl_xdc_20261213.xdc} used_in {implementation}
constraint {library/xdc/snes/snes_buttons_bundled_candidate.xdc} used_in {implementation}
constraint {library/xdc/snes/buttons_reset_sync_impl.xdc} used_in {implementation}
constraint {library/xdc/snes/joystick_async_inputs.xdc} used_in {implementation}
constraint {library/xdc/snes/snes_cdc_first_stage_only.xdc} used_in {synthesis implementation}
constraint {library/xdc/snes/reset_sync_add_s6.xdc} used_in {implementation}
