# Diagnostic only. Applicable solely when PS configures the 100 MHz-input
# axi_dynclk to serial = 100 MHz * 26 / 7 and BUFR divide-by-five.
# This must be read before VTC's 10 ns cross-domain constraints. It must never
# be used to sign off 1080p60 or any other dynamically configured mode.
create_generated_clock -name gb30_serial_root -source [get_pins design_1_i/axi_dynclk_0/inst/Inst_mmcme2_drp/mmcm_adv_inst/CLKIN1] -multiply_by 26 -divide_by 7 [get_pins design_1_i/axi_dynclk_0/inst/Inst_mmcme2_drp/mmcm_adv_inst/CLKOUT0]
