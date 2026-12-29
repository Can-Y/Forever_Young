# AX7020 / GB
set top v9_top
set repo library/ip
set defines {AX7020_GB_CART_RAM}
set drp {library/rtl/common/mmcme2_drp.v}
rtl {library/rtl/common/joystick_decode.sv}
rtl {library/rtl/common/joystick_i2c.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/common/nes_clock_7series.v}
rtl {library/rtl/gb_gbc/gb_mailbox_regs.sv}
rtl {library/rtl/gb_gbc/gb_mailbox_bd.v}
rtl {library/rtl/gb_gbc/gb_clock_mmcm.v}
rtl {library/rtl/gb_gbc/sms_lock_supervisor.v}
rtl {library/rtl/gb_gbc/gb_fault_sync.v}
rtl {library/rtl/gb_gbc/gb_ps_status.v}
rtl {library/rtl/gb_gbc/gb_pad_interface.v}
rtl {library/rtl/common/snes_capture_release_guard.sv}
rtl {library/rtl/gb_gbc/snes_capture_transaction.sv}
rtl {library/rtl/gb_gbc/gb_capture_static_bd.v}
rtl {library/rtl/common/dfx_write_drain.sv}
rtl {library/rtl/gb_gbc/snes_capture_axi_monitor_bd.v}
rtl {library/rtl/gb_gbc/snes_capture_regs.v}
rtl {library/rtl/common/snes_capture_reset_pair.v}
rtl {library/rtl/gb_gbc/gb_core_safety.v}
rtl {library/rtl/gb_gbc/gb_capture_status_ps.v}
rtl {library/rtl/gb_gbc/sms_clock_watchdog.v}
rtl {library/rtl/gb_gbc/gb_platform_gate.v}
rtl {library/rtl/gb_gbc/gb_reset_locked.v}
rtl {library/rtl/common/gb_mm2s_ar_stage.sv}
rtl {library/rtl/common/gb_mm2s_mode_guard.sv}
rtl {library/rtl/common/gb_mm2s_read_fence.sv}
rtl {library/rtl/common/gb_mm2s_read_retire.sv}
rtl {library/rtl/common/gb_mm2s_bridge_bd.v}
rtl {library/rtl/common/dfx_async_mailbox.sv}
rtl {library/rtl/common/snes_mailbox_regs.sv}
rtl {library/rtl/common/snes_mailbox_reset_guard.sv}
rtl {library/rtl/common/snes_mm2s_ctrl_target.sv}
rtl {library/rtl/common/snes_mm2s_mailbox_bd.v}
rtl {library/rtl/gb_gbc/gb_core_safety_src.v}
rtl {library/rtl/gb_gbc/gb_pad_vio_mux.v}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/common/gb_axis_integer_center.sv}
rtl {library/rtl/gb_gbc/gb_axis_scaler_modes_candidate.v}
rtl {library/rtl/gb_gbc/GBse.v}
rtl {library/rtl/gb_gbc/cart.v}
rtl {library/rtl/gb_gbc/eReg_SavestateV.v}
rtl {library/rtl/gb/gb.v}
rtl {library/rtl/gb_gbc/gb_camera.v}
rtl {library/rtl/gb_gbc/gb_savestates.v}
rtl {library/rtl/gb_gbc/gb_statemanager.v}
rtl {library/rtl/gb_gbc/gbc_snd.v}
rtl {library/rtl/gb_gbc/hdma.v}
rtl {library/rtl/gb_gbc/huc1.v}
rtl {library/rtl/gb_gbc/huc3.v}
rtl {library/rtl/gb_gbc/link.v}
rtl {library/rtl/gb_gbc/mappers.v}
rtl {library/rtl/gb_gbc/mbc1.v}
rtl {library/rtl/gb_gbc/mbc2.v}
rtl {library/rtl/gb_gbc/mbc3.v}
rtl {library/rtl/gb_gbc/mbc5.v}
rtl {library/rtl/gb_gbc/mbc6.v}
rtl {library/rtl/gb_gbc/mbc7.v}
rtl {library/rtl/gb_gbc/megaduck.v}
rtl {library/rtl/gb_gbc/misc.v}
rtl {library/rtl/gb_gbc/mmm01.v}
rtl {library/rtl/gb_gbc/sachen.v}
rtl {library/rtl/gb_gbc/sprites.v}
rtl {library/rtl/gb_gbc/sprites_extra.v}
rtl {library/rtl/gb_gbc/sprites_extra_store.v}
rtl {library/rtl/gb_gbc/tama.v}
rtl {library/rtl/gb_gbc/timer.v}
rtl {library/rtl/gb_gbc/tv24_gb_alu.v}
rtl {library/rtl/gb_gbc/tv24_gb_apu_dac.v}
rtl {library/rtl/gb_gbc/tv24_gb_mcode.v}
rtl {library/rtl/gb_gbc/tv24_gb_regfile.v}
rtl {library/rtl/gb_gbc/tv24_gb_t80.v}
rtl {library/rtl/gb_gbc/video.v}
rtl {library/rtl/gb_gbc/cheatcodes.sv}
rtl {library/rtl/gb_gbc/gameboy_ram.sv}
rtl {library/rtl/gb_gbc/gb_cart_axi_byte_adapter.sv}
rtl {library/rtl/gb_gbc/gb_cart_engine.sv}
rtl {library/rtl/gb_gbc/gb_cart_ram.sv}
rtl {library/rtl/gb_gbc/gb_cart_test_wrapper.sv}
rtl {library/rtl/gb_gbc/gb_cart_transaction_bridge.sv}
rtl {library/rtl/gb/gb_core_shell.sv}
rtl {library/rtl/gb_gbc/gb_full_system_candidate.sv}
rtl {library/rtl/gb_gbc/gb_loader_control.sv}
rtl {library/rtl/gb_gbc/gb_mailbox_control_bridge.sv}
rtl {library/rtl/gb_gbc/gb_phase_stall.sv}
rtl {library/rtl/gb/gb_rm_no_ram.sv}
rtl {library/rtl/gb_gbc/gb_video_axis.sv}
rtl {library/rtl/gb_gbc/gb_video_capture_cdc.sv}
rtl {library/rtl/gb_gbc/megaswizzle.sv}
rtl {library/rtl/gb_gbc/rocket.sv}
rtl {library/rtl/common/sms_frame_token.sv}
rtl {library/rtl/gb_gbc/sms_video_cdc_xpm.sv}
rtl {library/rtl/gb_gbc/gb_full_system_bd.v}
rtl {library/rtl/gb_gbc/gb_mbc1_rom_axi_guard.sv}
rtl {library/rtl/gb_gbc/gb_rom_axi_guard_bd.v}
rtl {library/rtl/gb_gbc/usb_guard9_registered.sv} file_type {Verilog}
rtl {library/rtl/common/retro_input_bridge.sv} file_type {Verilog}
rtl {library/rtl/common/fpga_usr_access.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/gb/v9_bd.v}
rtl {library/rtl/gb_gbc/v9_design_1_gb_full_candidate_1.v}
rtl {library/rtl/gb_gbc/v9_gb_full_system_bd.v}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/gb/v9_gb_core_shell.sv}
rtl {library/rtl/gb_gbc/v9_gb_full_system_candidate.sv}
rtl {library/rtl/gb/v9_gb_rm_no_ram.sv}
rtl {library/rtl/gb_gbc/v9_top.v}
rtl {library/data/gb_gbc/gb_cgb_boot.mem}
rtl {library/data/gb_gbc/gb_lcd_color_lut.mem}
design_bd {library/bd/gb_gbc/design_1.bd}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/gb_gbc/ax7020_game_cdc.xdc} used_in {implementation}
constraint {library/xdc/gb_gbc/gb_1080p30_diagnostic_clock.xdc} processing_order {EARLY} used_in {synthesis implementation}
constraint {library/xdc/gb_gbc/gb_scaler_mode_cdc_candidate.xdc} used_in {implementation}
constraint {library/xdc/common/fpga_usr_access.xdc} used_in {synthesis implementation}
hook opt_design {library/hooks/gb30_cap_lock_cdc_hook.tcl}
