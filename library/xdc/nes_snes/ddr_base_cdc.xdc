# DDR base addresses are written only while the NES is held in reset. The PS
# waits after the final byte before releasing reset. Each bit is synchronized
# twice into core_clk; only the source-to-first-stage paths are asynchronous.
set_false_path -from [get_cells -hier -filter {NAME =~ */nes_game_0/inst/control/host_prg_base_reg* || NAME =~ */nes_game_0/inst/control/host_chr_base_reg*}] -to [get_pins -hier -filter {NAME =~ */nes_game_0/inst/prg_meta_reg*/D || NAME =~ */nes_game_0/inst/chr_meta_reg*/D}]

# Sticky cache fault crosses from core_clk into the control clock through a
# two-flop synchronizer. Only the first stage has an asynchronous input.
set_false_path -from [get_cells -hier -filter {NAME =~ */nes_game_0/inst/game/cache/fault_reg}] -to [get_pins -hier -regexp {.*\/nes_game_0\/inst\/ddr_fault_sync_reg\[0\]\/D}]

# Diagnostic bits are independent observations, synchronized into ctrl_clk.
set_false_path -to [get_pins -hier -filter {NAME =~ */nes_game_0/inst/diag_meta_reg*/D}]
