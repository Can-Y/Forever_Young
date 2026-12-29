# Preserved capture clock reset synchronizer; NES game endpoints removed from this isolated GB candidate.
set_property ASYNC_REG TRUE [get_cells -hier -regexp {.*nes_clock_0/inst/reset_pipe_reg\[[0-9]+\]}]
set_false_path -to [get_pins -of_objects [get_cells -hier -regexp {.*nes_clock_0/inst/reset_pipe_reg\[[0-9]+\]}] -filter {REF_PIN_NAME == PRE}]
