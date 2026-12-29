# AX7020 / PSX
set top tv24_design_1_wrapper
set repo library/ip
set drp {library/ip/ip/axi_dynclk_v1_0/src/mmcme2_drp.v}
rtl {library/rtl/common/d78a5c64/joystick_decode.sv}
rtl {library/rtl/common/joystick_i2c.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/common/axis_scaler_mux.v}
rtl {library/rtl/psx/sms_mailbox_regs.sv}
rtl {library/rtl/common/sms_mailbox_bd.v}
rtl {library/rtl/common/sms_capture_regs.v}
rtl {library/rtl/common/sms_capture_release_guard.v}
rtl {library/rtl/common/sms_vdma_write_monitor.v}
rtl {library/rtl/common/gba_axi_write_fence.sv}
rtl {library/rtl/psx/sms_axi_write_tap.v}
rtl {library/rtl/common/sms_write_status_cdc.v}
rtl {library/rtl/common/sms_fault_or.v}
rtl {library/rtl/common/sms_lock_supervisor.v}
rtl {library/rtl/common/sms_ready_and.v}
rtl {library/rtl/common/sms_clock_watchdog.v}
rtl {library/rtl/common/sms_capture_inhibit.v}
rtl {library/rtl/common/sms_axi_read_retire.sv}
rtl {library/rtl/common/sms_axi_read_tap.v}
rtl {library/rtl/common/sms_usr_access.v}
rtl {library/rtl/common/sms_usb_full_select.v}
rtl {library/rtl/common/sms_fatal_source.v}
rtl {library/rtl/common/sms_boot_reset_source.v}
rtl {library/rtl/common/sms_vdma_boot_reset.v}
rtl {library/rtl/common/sms_vdma_axis_boot_gate.v}
rtl {library/rtl/common/sms_axil_fence_ctrl.v}
rtl {library/rtl/common/sms_vdma_halted_evidence.v}
rtl {library/rtl/common/sms_vdma_lite_tap.v}
rtl {library/rtl/common/sms_vdma_resetn_sync.v}
rtl {library/rtl/common/sms_vdma_converter_reset.v}
rtl {library/rtl/psx/psx_vdma_retire.v}
rtl {library/rtl/common/ee097d87/snes_capture_transaction.sv}
rtl {library/rtl/psx/sms_capture_transaction_bd.v}
rtl {library/rtl/common/sms_capture_stop_proof.v}
rtl {library/rtl/common/sms_capture_arm_source.v}
rtl {library/rtl/common/sms_mm_lite_tap.v}
rtl {library/rtl/psx/psx_clock_gen.v}
rtl {library/rtl/psx/psx_tv11_clock_wrappers.v}
rtl {library/rtl/psx/fifo.v}
rtl {library/rtl/psx/gpu.v}
rtl {library/rtl/psx/psx_capture_size.v}
rtl {library/rtl/psx/psx_cd_boot_window.v}
rtl {library/rtl/psx/psx_divider.v}
rtl {library/rtl/psx/psx_gpu_cpu2vram.v}
rtl {library/rtl/psx/psx_gpu_crosshair.v}
rtl {library/rtl/psx/psx_gpu_dither.v}
rtl {library/rtl/psx/psx_gpu_fillvram.v}
rtl {library/rtl/psx/psx_gpu_line.v}
rtl {library/rtl/psx/psx_gpu_mem.v}
rtl {library/rtl/psx/psx_gpu_overlay.v}
rtl {library/rtl/psx/psx_gpu_pixelpipeline.v}
rtl {library/rtl/psx/psx_gpu_poly.v}
rtl {library/rtl/psx/psx_gpu_rect.v}
rtl {library/rtl/psx/psx_gpu_videoout.v}
rtl {library/rtl/psx/psx_gpu_videoout_async.v}
rtl {library/rtl/psx/psx_gpu_videoout_sync.v}
rtl {library/rtl/psx/psx_gpu_vram2cpu.v}
rtl {library/rtl/psx/psx_gpu_vram2vram.v}
rtl {library/rtl/psx/psx_justifier_sensor.v}
rtl {library/rtl/psx/psx_mister_ax7020_wrap.v}
rtl {library/rtl/psx/psx_mul32u.v}
rtl {library/rtl/psx/psx_mul9s.v}
rtl {library/rtl/psx/psx_video_axis_640x480.v}
rtl {library/rtl/psx/psx_ddr3_axi_bridge.sv}
rtl {library/rtl/psx/psx_mailbox.sv}
rtl {library/rtl/psx/psx_ram_axi_bridge.sv}
rtl {library/rtl/common/sms_async_mailbox.sv}
rtl {library/rtl/common/sms_frame_token.sv}
rtl {library/rtl/common/sms_video_cdc_xpm.sv}
rtl {library/rtl/psx/psx_managed_bd.v}
rtl {library/rtl/psx/psx_usb_abi32.v}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/psx/psx_pcm_axi_bd.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/psx/wrapper.v}
design_bd {library/bd/psx/design_1.bd}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_scaler_cdc.xdc} used_in {implementation}
constraint {library/xdc/common/sms_usr_access_timestamp.xdc} used_in {implementation}
constraint {library/xdc/common/sms_hdmi_serial_clock.xdc} used_in {implementation}
constraint {library/xdc/psx/sms_candidate_cdc_timing.xdc} used_in {implementation}
option synth_design.args.directive AreaOptimized_high
