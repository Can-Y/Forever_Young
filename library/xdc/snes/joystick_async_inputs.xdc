# These are asynchronous open-drain I2C input levels. In the routed s4
# candidate each input fans out only to the first stage of its ASYNC_REG
# synchronizer. Do not exempt stage-to-stage or I2C output timing paths.
set_false_path -from [get_ports joystick_scl] -to [get_pins {design_1_i/joystick_interface_0/inst/reader/scl_sync_reg[0]/D}]
set_false_path -from [get_ports joystick_sda] -to [get_pins {design_1_i/joystick_interface_0/inst/reader/sda_sync_reg[0]/D}]
