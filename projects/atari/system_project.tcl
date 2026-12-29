# AX7020 / ATARI
set top v9_top
set repo library/ip
set drp {library/ip/ip/axi_dynclk_v1_0/src/mmcme2_drp.v}
rtl {library/rtl/common/d78a5c64/joystick_decode.sv}
rtl {library/rtl/common/joystick_i2c.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/common/axis_scaler_mux.v}
rtl {library/rtl/atari/a5200_machine.v}
rtl {library/rtl/atari/a52_chips.v}
rtl {library/rtl/atari/gtia_palette.v}
rtl {library/rtl/atari/DMA.sv}
rtl {library/rtl/atari/M6532.sv}
rtl {library/rtl/atari/TIA.sv}
rtl {library/rtl/atari/a2600_machine.sv}
rtl {library/rtl/atari/a2600_video.sv}
rtl {library/rtl/atari/a7800_machine.sv}
rtl {library/rtl/atari/atari_cart.sv}
rtl {library/rtl/atari/atari_core.sv}
rtl {library/rtl/atari/atari_video.sv}
rtl {library/rtl/atari/cache_ram_dp.sv}
rtl {library/rtl/atari/control.sv}
rtl {library/rtl/atari/line_ram.sv}
rtl {library/rtl/atari/maria.sv}
rtl {library/rtl/atari/mos6502_pkg.sv}
rtl {library/rtl/atari/mos6502.sv}
rtl {library/rtl/atari/mos6502_alu.sv}
rtl {library/rtl/atari/mos6502_ctl.sv}
rtl {library/rtl/atari/mos6502_decode.sv}
rtl {library/rtl/atari/mos6502_dp.sv}
rtl {library/rtl/atari/os5200.sv}
rtl {library/rtl/atari/palette.sv}
rtl {library/rtl/atari/palette78.sv}
rtl {library/rtl/atari/sally.sv}
rtl {library/rtl/common/sms_async_mailbox.sv}
rtl {library/rtl/common/sms_frame_token.sv}
rtl {library/rtl/atari/sms_mailbox_control.sv}
rtl {library/rtl/atari/sms_platform_candidate.sv}
rtl {library/rtl/common/sms_video_cdc_xpm.sv}
rtl {library/rtl/atari/video_sync.sv}
rtl {library/rtl/common/sms_managed_bd_v2.v}
rtl {library/rtl/common/sms_mailbox_regs.sv}
rtl {library/rtl/common/sms_mailbox_bd.v}
rtl {library/rtl/common/0663615e/sms_button_cdc.v}
rtl {library/rtl/common/sms_capture_regs.v}
rtl {library/rtl/common/sms_capture_release_guard.v}
rtl {library/rtl/common/sms_vdma_write_monitor.v}
rtl {library/rtl/common/gba_axi_write_fence.sv}
rtl {library/rtl/common/sms_axi_write_tap.v}
rtl {library/rtl/common/sms_write_status_cdc.v}
rtl {library/rtl/common/sms_fault_or.v}
rtl {library/rtl/atari/sms_clock_monitored.v}
rtl {library/rtl/common/sms_lock_supervisor.v}
rtl {library/rtl/common/sms_rom_fail_guard.sv}
rtl {library/rtl/common/sms_rom_guard_bd.v}
rtl {library/rtl/common/sms_static_clock_monitored.v}
rtl {library/rtl/common/sms_ready_and.v}
rtl {library/rtl/common/sms_clock_watchdog.v}
rtl {library/rtl/common/sms_capture_inhibit.v}
rtl {library/rtl/common/sms_axi_read_retire.sv}
rtl {library/rtl/common/sms_axi_read_tap.v}
rtl {library/rtl/common/sms_usb_abi32.sv} file_type {Verilog}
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
rtl {library/rtl/common/snes_capture_transaction.sv}
rtl {library/rtl/common/sms_capture_transaction_bd.v}
rtl {library/rtl/common/sms_capture_stop_proof.v}
rtl {library/rtl/common/sms_capture_arm_source.v}
rtl {library/rtl/common/sms_mm_lite_tap.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/atari/v9_bd.v}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/common/v9_top.v}
rtl {library/data/common/sms_mboot.mem}
rtl {library/data/common/sms_nvram_ff.mem}
design_bd {library/bd/atari/design_1.bd}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_scaler_cdc.xdc} used_in {implementation}
constraint {library/xdc/common/sms_usr_access_timestamp.xdc} used_in {implementation}
constraint {library/xdc/common/sms_usb_abi32_cdc.xdc} used_in {implementation}
constraint {library/xdc/common/sms_hdmi_serial_clock.xdc} used_in {implementation}
constraint {library/xdc/common/sms_candidate_cdc_timing.xdc} used_in {implementation}
