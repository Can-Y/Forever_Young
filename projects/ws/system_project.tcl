# AX7020 / WS
set top k04_top
set repo library/ip
set drp {library/ip/ip/axi_dynclk_v1_0/src/mmcme2_drp.v}
rtl {library/rtl/common/d78a5c64/joystick_decode.sv}
rtl {library/rtl/ws/joystick_i2c.sv}
rtl {library/rtl/ws/joystick_interface.v}
rtl {library/rtl/ws/axis_bilinear.sv}
rtl {library/rtl/ws/axis_scaler_mux.v}
rtl {library/rtl/ws/cpu.v}
rtl {library/rtl/ws/divider.v}
rtl {library/rtl/ws/dma.v}
rtl {library/rtl/ws/eeprom.v}
rtl {library/rtl/ws/gpu.v}
rtl {library/rtl/ws/gpu_bg.v}
rtl {library/rtl/ws/irq.v}
rtl {library/rtl/ws/joypad.v}
rtl {library/rtl/ws/memorymux.v}
rtl {library/rtl/ws/registers.v}
rtl {library/rtl/ws/rtc.v}
rtl {library/rtl/ws/savestates.v}
rtl {library/rtl/ws/sound.v}
rtl {library/rtl/ws/sound_module1.v}
rtl {library/rtl/ws/sound_module2.v}
rtl {library/rtl/ws/sound_module3.v}
rtl {library/rtl/ws/sound_module4.v}
rtl {library/rtl/ws/sound_module5.v}
rtl {library/rtl/ws/sprites.v}
rtl {library/rtl/ws/statemanager.v}
rtl {library/rtl/ws/swantop.v}
rtl {library/rtl/ws/ws_ddr.v}
rtl {library/rtl/ws/ws_output.v}
rtl {library/rtl/ws/ws_ram.v}
rtl {library/rtl/ws/ws_serial.v}
rtl {library/rtl/ws/ws_top.v}
rtl {library/rtl/ws/ws_tv11.v}
rtl {library/rtl/ws/ws_video.v}
rtl {library/rtl/ws/sms_async_mailbox.sv}
rtl {library/rtl/ws/sms_frame_token.sv}
rtl {library/rtl/common/sms_video_cdc_xpm.sv}
rtl {library/rtl/ws/sms_managed_bd_v2.v}
rtl {library/rtl/common/sms_mailbox_regs.sv}
rtl {library/rtl/ws/sms_mailbox_bd.v}
rtl {library/rtl/common/0663615e/sms_button_cdc.v}
rtl {library/rtl/common/sms_capture_regs.v}
rtl {library/rtl/ws/sms_capture_release_guard.v}
rtl {library/rtl/ws/sms_vdma_write_monitor.v}
rtl {library/rtl/ws/gba_axi_write_fence.sv}
rtl {library/rtl/common/sms_axi_write_tap.v}
rtl {library/rtl/ws/sms_write_status_cdc.v}
rtl {library/rtl/ws/sms_fault_or.v}
rtl {library/rtl/ws/sms_clock_monitored.v}
rtl {library/rtl/common/sms_lock_supervisor.v}
rtl {library/rtl/ws/sms_rom_fail_guard.sv}
rtl {library/rtl/common/sms_rom_guard_bd.v}
rtl {library/rtl/ws/sms_static_clock_monitored.v}
rtl {library/rtl/ws/sms_ready_and.v}
rtl {library/rtl/ws/sms_clock_watchdog.v}
rtl {library/rtl/ws/sms_capture_inhibit.v}
rtl {library/rtl/ws/sms_axi_read_retire.sv}
rtl {library/rtl/common/sms_axi_read_tap.v}
rtl {library/rtl/common/sms_usb_abi32.sv} file_type {Verilog}
rtl {library/rtl/common/sms_usr_access.v}
rtl {library/rtl/common/sms_usb_full_select.v}
rtl {library/rtl/ws/sms_fatal_source.v}
rtl {library/rtl/ws/sms_boot_reset_source.v}
rtl {library/rtl/common/sms_vdma_boot_reset.v}
rtl {library/rtl/ws/sms_vdma_axis_boot_gate.v}
rtl {library/rtl/ws/sms_axil_fence_ctrl.v}
rtl {library/rtl/common/sms_vdma_halted_evidence.v}
rtl {library/rtl/ws/sms_vdma_lite_tap.v}
rtl {library/rtl/ws/sms_vdma_resetn_sync.v}
rtl {library/rtl/ws/sms_vdma_converter_reset.v}
rtl {library/rtl/ws/snes_capture_transaction.sv}
rtl {library/rtl/ws/sms_capture_transaction_bd.v}
rtl {library/rtl/ws/sms_capture_stop_proof.v}
rtl {library/rtl/ws/sms_capture_arm_source.v}
rtl {library/rtl/common/sms_mm_lite_tap.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/ws/audio_top.v}
design_bd {library/bd/ws/design_1.bd}
constraint {library/xdc/ws/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_scaler_cdc.xdc} used_in {implementation}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/ws/sms_candidate_cdc_timing.xdc} used_in {implementation}
constraint {library/xdc/ws/sms_hdmi_serial_clock.xdc} used_in {implementation}
constraint {library/xdc/common/sms_usb_abi32_cdc.xdc} used_in {implementation}
constraint {library/xdc/common/sms_usr_access_timestamp.xdc} used_in {implementation}
