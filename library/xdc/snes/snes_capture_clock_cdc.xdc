# Capture MMCM reset output feeds the boot lock supervisor. Preserve the
# asynchronously asserted / synchronously released reset chain and audit it.
set capture_reset_cells [get_cells -hier -regexp {.*nes_clock_0/inst/reset_pipe_reg\[[0-9]+\]}]
set_property ASYNC_REG TRUE $capture_reset_cells
set capture_reset_pins [get_pins -of_objects $capture_reset_cells -filter {REF_PIN_NAME == PRE}]
set_false_path -to $capture_reset_pins
