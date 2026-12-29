# Narrow asynchronous reset assertion paths only; recovery/removal checks suppressed.
# Separately verify pulse width, both-stage synchronization and no reset with outstanding AXI.
set_false_path -from [get_pins -hier -regexp {^design_1_i/rst_ps7_0_142M/U0/PR_OUT_DFF\[0\]\.FDRE_PER/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_write_fence/inst/fence/crst_reg\[0\]/PRE$}]
set_false_path -from [get_pins -hier -regexp {^design_1_i/rst_ps7_0_142M/U0/PR_OUT_DFF\[0\]\.FDRE_PER/C$}] -to [get_pins -hier -regexp {^design_1_i/gba_write_fence/inst/fence/crst_reg\[1\]/PRE$}]
