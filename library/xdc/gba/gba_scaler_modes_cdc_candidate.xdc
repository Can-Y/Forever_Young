# Mode values change only with MM2S stopped. Time the synchronizer stages;
# exclude only asynchronous GPIO to first stage, never the whole clock domains.
set gba_mode_first [get_cells -quiet -hier -regexp {.*scaler_0/inst/mode_meta_reg\[[01]\]}]
set_false_path -to [get_pins -of_objects $gba_mode_first -filter {REF_PIN_NAME == D}]
