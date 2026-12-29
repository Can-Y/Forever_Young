# AX7020 / GBA
set top v9_top
set repo library/ip
set drp {library/rtl/common/mmcme2_drp.v}
rtl {library/rtl/common/joystick_decode.sv}
rtl {library/rtl/common/joystick_i2c.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/gba/nes_clock_7series.v}
rtl {library/rtl/gba/gba_capture_reset_or.v}
rtl {library/rtl/gba/gba_axi_write_fence.sv}
rtl {library/rtl/gba/gba_axi_write_fence_bd.v}
rtl {library/rtl/gba/gba_fence_request.v}
rtl {library/rtl/gba/gba_cart_axi_fence_locked.sv}
rtl {library/rtl/gba/gba_cart_axi_fence_payload_locked.sv}
rtl {library/rtl/gba/gba_cart_axi_write_fence_locked.sv}
rtl {library/rtl/gba/gba_cart_axi_fence_bd.v}
rtl {library/rtl/gba/gba_vdma_halted_observer.v}
rtl {library/rtl/gba/gba_vdma_lite_interposer.v}
rtl {library/rtl/gba/gba_clock_watchdog_startup_candidate.sv}
rtl {library/rtl/gba/gba_21m_watchdog_candidate.v}
rtl {library/rtl/gba/gba_capture_control_regs_byte_lanes_candidate.v}
rtl {library/rtl/gba/gba_control_status_pack.v}
rtl {library/rtl/gba/gba_s2mm_fence_merge_registered.v}
rtl {library/rtl/gba/gba_arm_stop_policy.v}
rtl {library/rtl/gba/gba_core_capture_idle_merge.v}
rtl {library/rtl/gba/gba_eos_guard.v}
rtl {library/rtl/gba/gba_startup_eos_raw_bd.v}
rtl {library/rtl/gba/gba_reset_sources.v}
rtl {library/rtl/gba/gba_video_cdc_bridge_split_reset.sv}
rtl {library/rtl/gba/gba_video_cdc_xpm_split_reset.sv}
rtl {library/rtl/gba/gba_video_cdc_split_reset_bd_512.v}
rtl {library/rtl/gba/gba_capture_transaction_registered.sv}
rtl {library/rtl/common/snes_capture_release_guard.sv}
rtl {library/rtl/gba/gba_capture_static_registered_bd.v}
rtl {library/rtl/gba/gba_hdmi_lock_status.v}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/common/gb_axis_integer_center.sv}
rtl {library/rtl/gba/gba_axis_scaler_modes_candidate.v}
rtl {library/rtl/gba/cache.v}
rtl {library/rtl/gba/eprocreg_gba.v}
rtl {library/rtl/gba/gba_bios.v}
rtl {library/rtl/gba/gba_cheats.v}
rtl {library/rtl/gba/gba_cpu.v}
rtl {library/rtl/gba/gba_dma.v}
rtl {library/rtl/gba/gba_dma_module.v}
rtl {library/rtl/gba/gba_drawer_merge.v}
rtl {library/rtl/gba/gba_drawer_mode0.v}
rtl {library/rtl/gba/gba_drawer_mode2.v}
rtl {library/rtl/gba/gba_drawer_mode345.v}
rtl {library/rtl/gba/gba_drawer_obj.v}
rtl {library/rtl/gba/gba_gpiortcsolargyro.v}
rtl {library/rtl/gba/gba_gpu.v}
rtl {library/rtl/gba/gba_gpu_colorshade.v}
rtl {library/rtl/gba/gba_gpu_drawer.v}
rtl {library/rtl/gba/gba_gpu_timing.v}
rtl {library/rtl/gba/gba_joypad.v}
rtl {library/rtl/gba/gba_line_epoch_guard.v}
rtl {library/rtl/gba/gba_memorymux.v}
rtl {library/rtl/gba/gba_reservedregs.v}
rtl {library/rtl/gba/gba_savestates.v}
rtl {library/rtl/gba/gba_serial.v}
rtl {library/rtl/gba/gba_sound.v}
rtl {library/rtl/gba/gba_sound_ch1.v}
rtl {library/rtl/gba/gba_sound_ch3.v}
rtl {library/rtl/gba/gba_sound_ch4.v}
rtl {library/rtl/gba/gba_sound_dma.v}
rtl {library/rtl/gba/gba_statemanager.v}
rtl {library/rtl/gba/gba_timer.v}
rtl {library/rtl/gba/gba_timer_module.v}
rtl {library/rtl/gba/gba_top_flash_candidate.v}
rtl {library/rtl/gba/gba_top_runtime_pause_flash.v}
rtl {library/rtl/gba/memory.v}
rtl {library/rtl/gba/syncfifo.v}
rtl {library/rtl/gba/syncramdual.v}
rtl {library/rtl/gba/syncramdualnotpow2.v}
rtl {library/rtl/gba/v9_gba_top_runtime_pause_flash.v}
rtl {library/rtl/gba/dfx_async_mailbox.sv}
rtl {library/rtl/gba_snes/dfx_identity.sv}
rtl {library/rtl/gba/gba_button_arbiter.sv}
rtl {library/rtl/gba/gba_capture_one_frame_ack_candidate.sv}
rtl {library/rtl/gba/gba_data_axi.sv}
rtl {library/rtl/gba/gba_dfx_boundary_exp_fullgate_flash.sv}
rtl {library/rtl/gba/gba_dfx_candidate_fullgate_flash.sv}
rtl {library/rtl/gba/gba_frame_commit.sv}
rtl {library/rtl/gba/gba_full_mailbox_regs_flash.sv}
rtl {library/rtl/gba/gba_joystick_combo.sv}
rtl {library/rtl/gba/gba_mailbox_control_flash.sv}
rtl {library/rtl/gba/gba_mailbox_rm_fullgate_flash.sv}
rtl {library/rtl/gba/gba_memory_axi.sv}
rtl {library/rtl/gba/gba_rom_axi.sv}
rtl {library/rtl/gba/gba_rp_safety.sv}
rtl {library/rtl/gba/gba_save_guard.sv}
rtl {library/rtl/gba/gba_singleclk_pause_fullgate_flash.sv}
rtl {library/rtl/gba/gba_usb_buttons.sv}
rtl {library/rtl/gba/gba_video_axis.sv}
rtl {library/rtl/gba/sms_read_arbiter.sv}
rtl {library/rtl/gba/gba_full_gated_identity_candidate_flash.v}
rtl {library/rtl/gba/gba_run_isolation_candidate.v}
rtl {library/rtl/gba/gba_identity_dual_fence_controller_flash.v}
rtl {library/rtl/common/gb_mm2s_ar_stage.sv}
rtl {library/rtl/common/gb_mm2s_mode_guard.sv}
rtl {library/rtl/common/gb_mm2s_read_fence.sv}
rtl {library/rtl/common/gb_mm2s_read_retire.sv}
rtl {library/rtl/common/gb_mm2s_bridge_bd.v}
rtl {library/rtl/gba/gb_mm2s_async_mailbox.sv}
rtl {library/rtl/common/snes_mailbox_regs.sv}
rtl {library/rtl/gba/snes_mailbox_reset_guard.sv}
rtl {library/rtl/common/snes_mm2s_ctrl_target.sv}
rtl {library/rtl/gba/snes_mm2s_mailbox_bd.v}
rtl {library/rtl/gba/usb_guard11.sv} file_type {Verilog}
rtl {library/rtl/gba/gba_scaler_mode_observer.sv} file_type {Verilog}
rtl {library/rtl/common/retro_input_bridge.sv} file_type {Verilog}
rtl {library/rtl/common/fpga_usr_access.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/gba/v9_bd.v}
rtl {library/rtl/gba/v9_design_1_gba_identity_gate_0.v}
rtl {library/rtl/gba/v9_gba_full_gated_identity_candidate_flash.v}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/gba/v9_gba_dfx_boundary_exp_fullgate_flash.sv}
rtl {library/rtl/gba/v9_gba_dfx_candidate_fullgate_flash.sv}
rtl {library/rtl/gba/v9_gba_mailbox_rm_fullgate_flash.sv}
rtl {library/rtl/gba/v9_gba_singleclk_pause_fullgate_flash.sv}
rtl {library/rtl/gba/v9_top.v}
design_bd {library/bd/gba/design_1.bd}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/gba/gba_retained_capture_clock_reset_candidate.xdc} used_in {synthesis implementation}
constraint {library/xdc/gba/gba_capture_single_cdc_first_stage.xdc} used_in {implementation}
constraint {library/xdc/gba/gba_aux_single_cdc_first_stage.xdc} used_in {implementation}
constraint {library/xdc/gba/gba_fence_reset_recovery_candidate.xdc} used_in {implementation}
constraint {library/xdc/gba/gba_scaler_modes_cdc_candidate.xdc} used_in {synthesis implementation}
constraint {library/xdc/gba/gba_scaler_observer_cdc.xdc} used_in {implementation}
constraint {library/xdc/common/fpga_usr_access.xdc} used_in {synthesis implementation}
hook opt_design {library/hooks/nes_fence_cdc_hook.tcl}
