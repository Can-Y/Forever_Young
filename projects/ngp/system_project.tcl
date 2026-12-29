# AX7020 / NGP
set top ngp_top
set repo library/ip
set drp {library/ip/ip/axi_dynclk_v1_0/src/mmcme2_drp.v}
rtl {library/rtl/ngp_ngpc/joystick_decode.sv}
rtl {library/rtl/ngp_ngpc/joystick_i2c.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/common/axis_scaler_mux.v}
rtl {library/rtl/ngp/T80s.v}
rtl {library/rtl/ngp/jt12_comb.v}
rtl {library/rtl/ngp/jt12_interpol.v}
rtl {library/rtl/ngp/jt89.v}
rtl {library/rtl/ngp/jt89_mixer.v}
rtl {library/rtl/ngp/jt89_noise.v}
rtl {library/rtl/ngp/jt89_tone.v}
rtl {library/rtl/ngp/jt89_vol.v}
rtl {library/rtl/ngp/jt900h.v}
rtl {library/rtl/ngp/jt900h_alu.v}
rtl {library/rtl/ngp/jt900h_ctrl.v}
rtl {library/rtl/ngp/jt900h_div.v}
rtl {library/rtl/ngp/jt900h_mem.v}
rtl {library/rtl/ngp/jt900h_regs.v}
rtl {library/rtl/ngp/jt900h_udma.v}
rtl {library/rtl/ngp/jt95c061.v}
rtl {library/rtl/ngp/jt95c061_timer.v}
rtl {library/rtl/ngp/jtframe_countup.v}
rtl {library/rtl/ngp/jtframe_dual_ram16.v}
rtl {library/rtl/ngp/jtframe_dualwr_ram.v}
rtl {library/rtl/ngp/jtframe_edge.v}
rtl {library/rtl/ngp/jtframe_ff.v}
rtl {library/rtl/ngp/jtframe_obj_buffer.v}
rtl {library/rtl/ngp/jtframe_rtc.v}
rtl {library/rtl/ngp/jtframe_z80.v}
rtl {library/rtl/ngp/jtngp_chram.v}
rtl {library/rtl/ngp/jtngp_colmix.v}
rtl {library/rtl/ngp/jtngp_flash.v}
rtl {library/rtl/ngp/jtngp_main.v}
rtl {library/rtl/ngp/jtngp_mmr.v}
rtl {library/rtl/ngp/jtngp_obj.v}
rtl {library/rtl/ngp/jtngp_psg.v}
rtl {library/rtl/ngp/jtngp_pwr.v}
rtl {library/rtl/ngp/jtngp_scroll.v}
rtl {library/rtl/ngp/jtngp_snd.v}
rtl {library/rtl/ngp/jtngp_video.v}
rtl {library/rtl/ngp/jtngp_vtimer.v}
rtl {library/rtl/ngp/ngp_axi.sv}
rtl {library/rtl/ngp/ngp_axis.sv}
rtl {library/rtl/ngp/ngp_boot.sv}
rtl {library/rtl/ngp/ngp_cart.sv}
rtl {library/rtl/ngp/ngp_core.sv}
rtl {library/rtl/ngp/ngp_mailbox.sv}
rtl {library/rtl/ngp/ngp_main.sv}
rtl {library/rtl/ngp/ngp_tv11.sv}
rtl {library/rtl/ngp/ram_adapter.sv}
rtl {library/rtl/common/sms_async_mailbox.sv}
rtl {library/rtl/common/sms_frame_token.sv}
rtl {library/rtl/ngp_ngpc/sms_ram.sv}
rtl {library/rtl/ngp_ngpc/sms_video_cdc_xpm.sv}
rtl {library/rtl/ngp_ngpc/sms_managed_bd_v2.v}
rtl {library/rtl/ngp/sms_mailbox_regs.sv}
rtl {library/rtl/common/sms_mailbox_bd.v}
rtl {library/rtl/common/sms_button_cdc.v}
rtl {library/rtl/ngp_ngpc/sms_capture_regs.v}
rtl {library/rtl/common/sms_capture_release_guard.v}
rtl {library/rtl/common/sms_vdma_write_monitor.v}
rtl {library/rtl/common/gba_axi_write_fence.sv}
rtl {library/rtl/ngp_ngpc/sms_axi_write_tap.v}
rtl {library/rtl/common/sms_write_status_cdc.v}
rtl {library/rtl/common/sms_fault_or.v}
rtl {library/rtl/ngp_ngpc/sms_clock_monitored.v}
rtl {library/rtl/ngp_ngpc/sms_lock_supervisor.v}
rtl {library/rtl/common/sms_rom_fail_guard.sv}
rtl {library/rtl/ngp_ngpc/sms_rom_guard_bd.v}
rtl {library/rtl/ngp_ngpc/sms_static_clock_monitored.v}
rtl {library/rtl/common/sms_ready_and.v}
rtl {library/rtl/common/sms_clock_watchdog.v}
rtl {library/rtl/common/sms_capture_inhibit.v}
rtl {library/rtl/common/sms_axi_read_retire.sv}
rtl {library/rtl/ngp_ngpc/sms_axi_read_tap.v}
rtl {library/rtl/ngp_ngpc/sms_usb_abi32.sv} file_type {Verilog}
rtl {library/rtl/ngp_ngpc/sms_usr_access.v}
rtl {library/rtl/ngp_ngpc/sms_usb_full_select.v}
rtl {library/rtl/common/sms_fatal_source.v}
rtl {library/rtl/ngp_ngpc/sms_boot_reset_source.v}
rtl {library/rtl/ngp_ngpc/sms_vdma_boot_reset.v}
rtl {library/rtl/ngp_ngpc/sms_vdma_axis_boot_gate.v}
rtl {library/rtl/common/sms_axil_fence_ctrl.v}
rtl {library/rtl/ngp_ngpc/sms_vdma_halted_evidence.v}
rtl {library/rtl/common/sms_vdma_lite_tap.v}
rtl {library/rtl/common/sms_vdma_resetn_sync.v}
rtl {library/rtl/common/sms_vdma_converter_reset.v}
rtl {library/rtl/ngp_ngpc/snes_capture_transaction.sv}
rtl {library/rtl/ngp_ngpc/sms_capture_transaction_bd.v}
rtl {library/rtl/common/sms_capture_stop_proof.v}
rtl {library/rtl/common/sms_capture_arm_source.v}
rtl {library/rtl/ngp_ngpc/sms_mm_lite_tap.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/ngp/au9.v}
design_bd {library/bd/ngp_ngpc/design_1.bd}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/ngp_ngpc/ax7020_scaler_cdc.xdc} used_in {implementation}
constraint {library/xdc/ngp_ngpc/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/ngp_ngpc/sms_candidate_cdc_timing.xdc} used_in {implementation}
constraint {library/xdc/common/sms_hdmi_serial_clock.xdc} used_in {implementation}
constraint {library/xdc/ngp_ngpc/sms_usb_abi32_cdc.xdc} used_in {implementation}
constraint {library/xdc/ngp/sms_usr_access_timestamp.xdc} used_in {implementation}
hook synth_design {library/hooks/ngp_microcode.tcl}
