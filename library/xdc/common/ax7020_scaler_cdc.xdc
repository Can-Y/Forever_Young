# FCLK0-registered scaler mode crosses into the video-clock domain.
# The synthesized candidate was checked for exactly one marked first stage.
set_false_path -to [get_pins {design_1_i/scaler_0/inst/mode_meta_reg/D}]
