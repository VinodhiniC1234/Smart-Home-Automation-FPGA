# Clock

set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]


# Reset

set_property PACKAGE_PIN V17 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]


# Inputs Switches

set_property PACKAGE_PIN W16 [get_ports motion_sensor]
set_property IOSTANDARD LVCMOS33 [get_ports motion_sensor]


set_property PACKAGE_PIN W17 [get_ports dark_sensor]
set_property IOSTANDARD LVCMOS33 [get_ports dark_sensor]


set_property PACKAGE_PIN W15 [get_ports temp_high]
set_property IOSTANDARD LVCMOS33 [get_ports temp_high]


set_property PACKAGE_PIN V16 [get_ports door_open]
set_property IOSTANDARD LVCMOS33 [get_ports door_open]



# Outputs LEDs

set_property PACKAGE_PIN U16 [get_ports light]
set_property IOSTANDARD LVCMOS33 [get_ports light]


set_property PACKAGE_PIN E19 [get_ports fan]
set_property IOSTANDARD LVCMOS33 [get_ports fan]


set_property PACKAGE_PIN U19 [get_ports ac]
set_property IOSTANDARD LVCMOS33 [get_ports ac]


set_property PACKAGE_PIN V19 [get_ports alarm]
set_property IOSTANDARD LVCMOS33 [get_ports alarm]


set_property PACKAGE_PIN W18 [get_ports energy_mode]
set_property IOSTANDARD LVCMOS33 [get_ports energy_mode]