# AX7020 / NEOGEO
set top tv24_neo_wrapper
set repo library/ip
rtl {library/rtl/neogeo/neogeo_jtag_status.v}
rtl {library/rtl/neogeo/cpu_z80.v}
rtl {library/rtl/neogeo/neo_t80_core.v}
rtl {library/rtl/neogeo/neo_t80pa.v}
rtl {library/rtl/neogeo/autoanim.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/bd3.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/clocks.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/fast_cycle.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/fx68k.sv}
rtl {library/rtl/neogeo/fx68kAlu.sv}
rtl {library/rtl/neogeo/hshrink.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/irq.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_acc.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcm.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcm_acc.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcm_cnt_xilinx.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcm_div.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcm_drvA_xilinx.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcm_drvB.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcm_gain.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcma_lut.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcmb.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcmb_cnt.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcmb_gain.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt10_adpcmb_interpol_xilinx.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_acc.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_csr.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_div.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_dout.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_eg.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_eg_cnt.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_eg_comb.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_eg_ctrl.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_eg_final.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_eg_pure.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_eg_step.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_exprom.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_kon.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_lfo.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_logsin.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_mmr.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_mod.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_op.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_pg.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_pg_comb.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_pg_dt.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_pg_inc.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_pg_sum.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_pm.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_reg_ch.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_reg_xilinx.sv}
rtl {library/rtl/neogeo/jt12_rst.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_sh.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_sh_rst.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_single_acc.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_sumch.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_timers.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt12_top.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt49.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt49_cen.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt49_div.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt49_eg.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt49_exp.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/jt49_noise.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/linebuffer.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/lspc2_clk.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/lspc2_reset_candidate.sv}
rtl {library/rtl/neogeo/lspc_regs_xilinx.sv}
rtl {library/rtl/neogeo/lspc_timer_xilinx.sv}
rtl {library/rtl/neogeo/neo_273.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/neo_b1.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/neo_cmc.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/neo_fix_rom_store.sv}
rtl {library/rtl/neogeo/neo_jt10_audio_candidate.sv}
rtl {library/rtl/neogeo/neo_lspc_fix_fabric.sv}
rtl {library/rtl/neogeo/neo_lspc_fix_rom_candidate.sv}
rtl {library/rtl/neogeo/neo_lspc_reset_guard.sv}
rtl {library/rtl/neogeo/neo_machine.sv}
rtl {library/rtl/neogeo/neo_machine_assets.sv}
rtl {library/rtl/neogeo/neo_machine_ctrl.sv}
rtl {library/rtl/neogeo/neo_machine_ddr.sv}
rtl {library/rtl/neogeo/neo_machine_pl.sv}
rtl {library/rtl/neogeo/neo_machine_reader.sv}
rtl {library/rtl/neogeo/neo_native_axis.sv}
rtl {library/rtl/neogeo/neo_z80_jt10_candidate.sv}
rtl {library/rtl/neogeo/neogeo_dpram_xilinx.sv}
rtl {library/rtl/neogeo/neogeo_ram_compat.sv}
rtl {library/rtl/neogeo/neogeo_spram_xilinx.sv}
rtl {library/rtl/neogeo/neogeo_usb_abi32.sv}
rtl {library/rtl/neogeo/neogeo_usb_buttons.sv}
rtl {library/rtl/neogeo/register.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/resetp.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/slow_cycle.v} file_type {SystemVerilog}
rtl {library/rtl/md_neogeo/uaddrPla.sv}
rtl {library/rtl/neogeo/videosync.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/watchdog.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/z80ctrl.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/zmc.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/zmc2_dot.v} file_type {SystemVerilog}
rtl {library/rtl/neogeo/neogeo_shell_v9.v}
rtl {library/rtl/common/fpga_usr_access.v}
rtl {library/rtl/neogeo/neo_hdmi_timing.sv}
rtl {library/rtl/neogeo/neo_hdmi_scanout_v4.v}
rtl {library/rtl/neogeo/neo_vdma_retire.sv}
rtl {library/rtl/neogeo/neo_vdma_status_bd.v}
rtl {library/rtl/neogeo/neo_clock48.v}
rtl {library/rtl/common/tv24_link.v}
rtl {library/rtl/common/tv24_pixels.v}
rtl {library/rtl/common/tv24_regs.v}
rtl {library/rtl/neogeo/wrapper.v}
rtl {library/rtl/neogeo/hdmi.v}
rtl {library/data/common/microrom.mem}
rtl {library/data/common/nanorom.mem}
design_bd {library/bd/neogeo/neo.bd}
constraint {library/xdc/common/hdmi_out.xdc} used_in {synthesis implementation}
constraint {library/xdc/common/fpga_usr_access.xdc} used_in {implementation}
