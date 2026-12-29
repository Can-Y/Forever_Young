# Four registered status crossings into the first observer synchronizer stage.
# The pixel-domain mode bus remains stable during its ready handshake. Keep
# first-to-second stages timed; do not false-path entire clock domains.
set_false_path -from [get_pins -hier -regexp {.*scaler_observer/inst/hb_reg/C}] -to [get_pins -hier -regexp {.*scaler_observer/inst/hb_sync_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*scaler_0/inst/status_ready_reg/C}] -to [get_pins -hier -regexp {.*scaler_observer/inst/ready_sync_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*scaler_0/inst/status_mode_reg\[0\]/C}] -to [get_pins -hier -regexp {.*scaler_observer/inst/mode_meta_reg\[0\]/D}]
set_false_path -from [get_pins -hier -regexp {.*scaler_0/inst/status_mode_reg\[1\]/C}] -to [get_pins -hier -regexp {.*scaler_observer/inst/mode_meta_reg\[1\]/D}]
