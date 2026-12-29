# Only CLR/PRE pins of explicitly identified ASYNC_REG reset synchronizers.
# Functional-state async reset pins and synchronizer data paths remain timed.
# The target list must be independently checked in the implemented netlist.
set_false_path -to [get_pins -quiet -of_objects [get_cells -hier -quiet -regexp -filter {ASYNC_REG == TRUE} {.*(src_rst|dst_rst|srst_pipe|mrst_pipe|s_rst|m_rst|fast_local_reset|axi_local_reset|guard_reset_pipe|ctrl_rst|cap_rst)_reg\[[01]\]$}] -filter {REF_PIN_NAME == CLR || REF_PIN_NAME == PRE}]
set_false_path -to [get_pins -quiet -of_objects [get_cells -hier -quiet -regexp -filter {ASYNC_REG == TRUE} {.*snes_capture_reset_pair/inst/[cd]_reg\[[01]\]$}] -filter {REF_PIN_NAME == CLR || REF_PIN_NAME == PRE}]
