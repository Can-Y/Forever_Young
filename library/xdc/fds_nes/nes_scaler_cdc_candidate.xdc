# Cut each asynchronous mode input only to its first synchronizer stage.
# The first-to-second stage remains timed. Post-synthesis must verify exactly
# two target pins and must not treat the exception as proof of safe switching.
set_false_path -to [get_pins -hier -regexp {.*scaler_0/inst/scaler/meta_reg\[[01]\]/D}]
