# AX7020 / MD
set top tv24_design_1_wrapper
set repo library/ip
set drp {library/ip/ip/axi_dynclk_v1_0/src/mmcme2_drp.v}
rtl {library/rtl/common/d78a5c64/joystick_decode.sv}
rtl {library/rtl/common/joystick_i2c.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/common/axis_scaler_mux.v}
rtl {library/rtl/md/md_ports.v}
rtl {library/rtl/md/md_ram.v}
rtl {library/rtl/md/md_t80.v}
rtl {library/rtl/md/md_vdp.v}
rtl {library/rtl/md/EEPROM_STM95.sv}
rtl {library/rtl/md/audio_iir_filter.v} file_type {SystemVerilog}
rtl {library/rtl/md/fourway.v} file_type {SystemVerilog}
rtl {library/rtl/md/fx68k.sv}
rtl {library/rtl/md/fx68kAlu.sv}
rtl {library/rtl/md/gen_io.sv}
rtl {library/rtl/md/genesis_lpf.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt10_adpcm_div.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_acc.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_comb.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_csr.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_decim.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_div.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_dout.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_eg.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_eg_cnt.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_eg_comb.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_eg_ctrl.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_eg_final.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_eg_pure.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_eg_step.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_exprom.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_fm_uprate.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_genmix.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_interpol.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_kon.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_lfo.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_logsin.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_mmr.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_mod.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_op.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_pcm_interpol.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_pg.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_pg_comb.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_pg_dt.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_pg_inc.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_pg_sum.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_pm.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_reg.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_rst.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_sh.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_sh_rst.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_single_acc.v} file_type {SystemVerilog}
rtl {library/rtl/gng_md/jt12_sumch.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_timers.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt12_top.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt89.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt89_mixer.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt89_noise.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt89_tone.v} file_type {SystemVerilog}
rtl {library/rtl/md/jt89_vol.v} file_type {SystemVerilog}
rtl {library/rtl/md/md_cart.sv}
rtl {library/rtl/md/md_core.sv}
rtl {library/rtl/md/md_ram.sv}
rtl {library/rtl/md/md_services.sv}
rtl {library/rtl/md/md_system.sv}
rtl {library/rtl/md/md_video.sv}
rtl {library/rtl/md/multitap.sv}
rtl {library/rtl/common/sms_async_mailbox.sv}
rtl {library/rtl/common/sms_frame_token.sv}
rtl {library/rtl/md/sms_mailbox_control.sv}
rtl {library/rtl/md/sms_platform_candidate.sv}
rtl {library/rtl/common/sms_video_cdc_xpm.sv}
rtl {library/rtl/md/teamplayer.sv}
rtl {library/rtl/md_neogeo/uaddrPla.sv}
rtl {library/rtl/md/sms_managed_bd_v2.v}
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
rtl {library/rtl/md_sms/sms_clock_monitored.v}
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
rtl {library/rtl/md/sms_capture_transaction_bd.v}
rtl {library/rtl/common/sms_capture_stop_proof.v}
rtl {library/rtl/common/sms_capture_arm_source.v}
rtl {library/rtl/common/sms_mm_lite_tap.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/md/wrapper.v}
rtl {library/data/common/sms_mboot.mem}
rtl {library/data/common/sms_nvram_ff.mem}
rtl {library/data/common/microrom.mem}
rtl {library/data/common/nanorom.mem}
design_bd {library/bd/md_sms/design_1.bd}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_scaler_cdc.xdc} used_in {implementation}
constraint {library/xdc/common/sms_usr_access_timestamp.xdc} used_in {implementation}
constraint {library/xdc/common/sms_usb_abi32_cdc.xdc} used_in {implementation}
constraint {library/xdc/common/sms_hdmi_serial_clock.xdc} used_in {implementation}
constraint {library/xdc/common/sms_candidate_cdc_timing.xdc} used_in {implementation}
