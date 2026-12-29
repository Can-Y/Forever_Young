# PS mode bit crosses to the HDMI scaler first synchronizer stage.
set_false_path -to [get_pins -of_objects [get_cells -hier -regexp {.*scaler_0/inst/mode_meta_reg}] -filter {REF_PIN_NAME == D}]
