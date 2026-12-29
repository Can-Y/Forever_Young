# Asynchronous reset assertion to the specific two-stage destination reset
# synchronizers; downstream functional state and all D paths stay timed.
# CDC-10 and minimum reset pulse width still require separate verification.
set_false_path -to [get_pins -quiet -of_objects [get_cells -hier -quiet -regexp -filter {ASYNC_REG == TRUE} {.*snes_full_candidate/inst/core/video/src_reset_pipe_reg\[[01]\]$}] -filter {REF_PIN_NAME == PRE || REF_PIN_NAME == CLR}]
set_false_path -to [get_pins -quiet -of_objects [get_cells -hier -quiet -regexp -filter {ASYNC_REG == TRUE} {.*snes_mm2s_mailbox/inst/reset_guard/reset_sync_reg\[[01]\]$}] -filter {REF_PIN_NAME == PRE || REF_PIN_NAME == CLR}]
