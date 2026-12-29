# Button CDC reset synchronizers only; these shift registers assert together
# and release in their own source and destination clock domains.
set_false_path -to [get_pins -quiet -of_objects [get_cells -hier -quiet -regexp -filter {ASYNC_REG == TRUE} {.*snes_full_candidate/inst/core/buttons/(srst|mrst)_reg\[[01]\]$}] -filter {REF_PIN_NAME == CLR || REF_PIN_NAME == PRE}]
