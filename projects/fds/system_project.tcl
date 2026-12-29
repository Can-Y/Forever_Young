# AX7020 / FDS
set top v9_top
set repo library/ip
set drp {library/rtl/fds_nes/mmcme2_drp.v}
rtl {library/rtl/fds_nes/regs_savestates.sv}
rtl {library/rtl/fds_nes/apu_xilinx.sv}
rtl {library/rtl/fds_nes/axis_video_fifo.sv}
rtl {library/rtl/fds_nes/cheatcodes_xilinx.sv}
rtl {library/rtl/fds_nes/composite_board.sv}
rtl {library/rtl/fds_nes/joypad_probe.sv}
rtl {library/rtl/fds_nes/nes_axis_capture.sv}
rtl {library/rtl/fds_nes/nes_capture_frontend.sv}
rtl {library/rtl/fds_nes/nes_joypad.sv}
rtl {library/rtl/fds_nes/nes_palette.sv}
rtl {library/rtl/fds_nes/ppu_xilinx.sv}
rtl {library/rtl/common/joystick_decode.sv}
rtl {library/rtl/common/joystick_i2c.sv}
rtl {library/rtl/common/axis_bilinear.sv}
rtl {library/rtl/common/gb_axis_integer_center.sv}
rtl {library/rtl/common/gb_mm2s_ar_stage.sv}
rtl {library/rtl/common/gb_mm2s_mode_guard.sv}
rtl {library/rtl/common/gb_mm2s_read_fence.sv}
rtl {library/rtl/common/gb_mm2s_read_retire.sv}
rtl {library/rtl/common/dfx_async_mailbox.sv}
rtl {library/rtl/common/snes_mailbox_regs.sv}
rtl {library/rtl/common/snes_mailbox_reset_guard.sv}
rtl {library/rtl/common/snes_mm2s_ctrl_target.sv}
rtl {library/rtl/common/pcm_axi.sv}
rtl {library/rtl/common/joystick_interface.v}
rtl {library/rtl/common/nes_clock_7series.v}
rtl {library/rtl/fds_nes/nes_scaler_modes_candidate.v}
rtl {library/rtl/fds_nes/axis_scaler_mux_candidate.v}
rtl {library/rtl/fds_nes/nes_game_subsystem_ddr_buttons_candidate.sv} file_type {Verilog}
rtl {library/rtl/fds_nes/joystick_vio_mux.sv} file_type {Verilog}
rtl {library/rtl/common/gb_mm2s_bridge_bd.v}
rtl {library/rtl/common/snes_mm2s_mailbox_bd.v}
rtl {library/rtl/fds_nes/usb_joystick_guard.sv} file_type {Verilog}
rtl {library/rtl/common/retro_input_bridge.sv} file_type {Verilog}
rtl {library/rtl/common/fpga_usr_access.v}
rtl {library/rtl/fds_nes/v9_top.v}
rtl {library/rtl/fds_nes/eReg_SavestateV.v}
rtl {library/rtl/fds_nes/T65_ALU.v}
rtl {library/rtl/fds_nes/T65_MCode.v}
rtl {library/rtl/fds_nes/T65.v}
rtl {library/rtl/fds/iir_xilinx.v} file_type {SystemVerilog}
rtl {library/rtl/fds/fds_xilinx.sv}
rtl {library/rtl/fds/nes_fds.sv}
rtl {library/rtl/fds/fds_cart.sv}
rtl {library/rtl/fds/fds_core.sv}
rtl {library/rtl/fds/fds_ddr_top.sv}
rtl {library/rtl/fds/k06_board.sv}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/fds/k06_bd.v}
design_bd {library/bd/fds_nes/design_1.bd}
constraint {library/xdc/common/hdmi_out.xdc}
constraint {library/xdc/common/ax7020_joystick_3v3.xdc}
constraint {library/xdc/fds_nes/nes_scaler_cdc_candidate.xdc}
constraint {library/xdc/common/fpga_usr_access.xdc}
constraint {library/xdc/fds/k06.xdc}
hook opt_design {library/hooks/nes_usb_impl_pre.tcl}
exclude_xdc {design_1_cart_ddr_smc_0/*.xdc} is_enabled
exclude_xdc {design_1_vio_joystick_0/*.xdc} is_enabled
exclude_xdc {design_1_fpga_version_gpio_0/*.xdc} is_enabled
