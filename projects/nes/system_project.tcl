# AX7020 / NES
set top v9_top
set repo library/ip
set drp {library/rtl/fds_nes/mmcme2_drp.v}
rtl {library/rtl/common/joystick_decode.sv}
rtl {library/rtl/common/joystick_i2c.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/common/nes_clock_7series.v}
rtl {library/rtl/fds_nes/nes_scaler_modes_candidate.v}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/common/gb_axis_integer_center.sv}
rtl {library/rtl/fds_nes/axis_scaler_mux_candidate.v}
rtl {library/rtl/fds_nes/T65.v}
rtl {library/rtl/fds_nes/T65_ALU.v}
rtl {library/rtl/fds_nes/T65_MCode.v}
rtl {library/rtl/fds_nes/eReg_SavestateV.v}
rtl {library/rtl/fds_nes/regs_savestates.sv}
rtl {library/rtl/nes/MMC1.sv}
rtl {library/rtl/nes/MMC3.sv}
rtl {library/rtl/nes/Mapper18.sv}
rtl {library/rtl/nes/Mapper28.sv}
rtl {library/rtl/fds_nes/apu_xilinx.sv}
rtl {library/rtl/fds_nes/axis_video_fifo.sv}
rtl {library/rtl/nes/cart_ddr_cache.sv}
rtl {library/rtl/fds_nes/cheatcodes_xilinx.sv}
rtl {library/rtl/fds_nes/composite_board.sv}
rtl {library/rtl/fds_nes/joypad_probe.sv}
rtl {library/rtl/fds_nes/nes_axis_capture.sv}
rtl {library/rtl/fds_nes/nes_capture_frontend.sv}
rtl {library/rtl/nes/nes_cart_control_ddr_experiment.sv}
rtl {library/rtl/fds_nes/nes_joypad.sv}
rtl {library/rtl/fds_nes/nes_palette.sv}
rtl {library/rtl/nes/nes_to_vdma_ddr_experiment.sv}
rtl {library/rtl/nes/nes_xilinx.sv}
rtl {library/rtl/nes/nrom_cart.sv}
rtl {library/rtl/nes/nrom_ddr_memory_experiment.sv}
rtl {library/rtl/fds_nes/ppu_xilinx.sv}
rtl {library/rtl/fds_nes/nes_game_subsystem_ddr_buttons_candidate.sv} file_type {Verilog}
rtl {library/rtl/fds_nes/joystick_vio_mux.sv} file_type {Verilog}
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
rtl {library/rtl/fds_nes/usb_joystick_guard.sv} file_type {Verilog}
rtl {library/rtl/common/retro_input_bridge.sv} file_type {Verilog}
rtl {library/rtl/common/fpga_usr_access.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/nes/v9_bd.v}
rtl {library/rtl/nes/v9_design_1_nes_game_0_3.v}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/nes/v9_nes_game_subsystem_ddr_buttons_candidate.sv}
rtl {library/rtl/nes/v9_nes_to_vdma_ddr_experiment.sv}
rtl {library/rtl/fds_nes/v9_top.v}
design_bd {library/bd/fds_nes/design_1.bd}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc} used_in {synthesis implementation}
constraint {library/xdc/nes_snes/ax7020_game_cdc.xdc} used_in {implementation}
constraint {library/xdc/nes_snes/ddr_base_cdc.xdc} processing_order {LATE} used_in {synthesis implementation}
constraint {library/xdc/fds_nes/nes_scaler_cdc_candidate.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/fpga_usr_access.xdc} used_in {synthesis implementation}
hook opt_design {library/hooks/nes_usb_impl_pre.tcl}
