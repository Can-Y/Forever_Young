# Assert the asynchronous reset exceptions only on the reset synchronizer
# preset pins; keep all functional datapaths timed.
set_property ASYNC_REG TRUE [get_cells -hier -regexp {.*nes_clock_0/inst/(system_reset_sync|lock_reset_sync)_reg\[[0-9]+\]}]
set_false_path -to [get_pins -of_objects [get_cells -hier -regexp {.*nes_clock_0/inst/(system_reset_sync|lock_reset_sync)_reg\[[0-9]+\]}] -filter {REF_PIN_NAME == PRE}]
