# AX7020 schematic: Bank 35 pins B20/C20 correspond to IO1_17N/P.
# AX7020 schematic page 16 shows a fixed 3.3 V regulator for Bank 35.
# Use only with joystick power and its I2C pull-ups at 3.3 V.
# Connect to open-drain bidirectional ports, never actively drive logic 1.
set_property PACKAGE_PIN B20 [get_ports joystick_scl]
set_property IOSTANDARD LVCMOS33 [get_ports joystick_scl]
set_property PACKAGE_PIN C20 [get_ports joystick_sda]
set_property IOSTANDARD LVCMOS33 [get_ports joystick_sda]
