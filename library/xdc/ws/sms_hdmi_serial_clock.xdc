# PixelClk and SerialClk are sibling branches of MMCM CLKOUT0: BUFR divides
# by 5 for PixelClk while BUFIO forwards CLKOUT0 to SerialClk. Source the
# serial generated clock from the common upstream pin, not the BUFR output.
create_generated_clock -name sms_serial_clk -source [get_pins {design_1_i/axi_dynclk_0/inst/Inst_mmcme2_drp/mmcm_adv_inst/CLKOUT0}] -divide_by 1 [get_pins {design_1_i/rgb2dvi_0/inst/SerialClk}]
