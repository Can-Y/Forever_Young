# PS GPIO and joystick levels enter explicitly marked two-flop synchronizers.
# Mapper and size bits are changed while the game is held in reset, and remain
# stable until after reset is released. Do not cut the second-stage paths.
set_false_path -to [get_pins -of_objects [get_cells -hier -regexp {.*nes_game_0/inst/game/(btn_meta_reg|mapper_meta_reg|sizes_meta_reg|features_meta_reg)\[[0-9]+\]}] -filter {REF_PIN_NAME == D}]
set_false_path -to [get_pins -of_objects [get_cells -hier -regexp {.*nes_game_0/inst/game/(pause_sync_reg|reset_sync_reg|chr_sync_reg|mirror_sync_reg|clear_sync_reg)\[0\]}] -filter {REF_PIN_NAME == D}]
set_false_path -to [get_pins -of_objects [get_cells -hier -regexp {.*nes_game_0/inst/(cap_sync_reg|fault_sync_reg)\[0\]}] -filter {REF_PIN_NAME == D}]
set_false_path -to [get_pins -of_objects [get_cells -hier -regexp {.*nes_game_0/inst/control/(paused_sync_reg|held_sync_reg|dirty_sync_reg)\[0\]}] -filter {REF_PIN_NAME == D}]

# These three stages asynchronously assert reset and synchronously release it
# on the NES clock; recovery/removal to the async preset is not a data path.
set_property ASYNC_REG TRUE [get_cells -hier -regexp {.*nes_clock_0/inst/reset_pipe_reg\[[0-9]+\]}]
set_false_path -to [get_pins -of_objects [get_cells -hier -regexp {.*nes_clock_0/inst/reset_pipe_reg\[[0-9]+\]}] -filter {REF_PIN_NAME == PRE}]
