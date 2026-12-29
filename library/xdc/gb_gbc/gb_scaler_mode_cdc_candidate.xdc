# Both PS GPIO mode bits change together only while the MM2S channel is halted.
# Cut only the asynchronous inputs of their first synchronizer stages; the
# first-to-second stages remain timed in the video clock domain.
set gb_mode_first [get_cells -quiet -hier -regexp {.*scaler_0/inst/mode_meta_reg\[[01]\]}]
set_false_path -to [get_pins -of_objects $gb_mode_first -filter {REF_PIN_NAME == D}]
