## lab5_1_2 Basys3 constraints

## S -> SW0
set_property PACKAGE_PIN V17 [get_ports S]
set_property IOSTANDARD LVCMOS33 [get_ports S]

## R -> SW1
set_property PACKAGE_PIN V16 [get_ports R]
set_property IOSTANDARD LVCMOS33 [get_ports R]

## Enable -> SW2
set_property PACKAGE_PIN W16 [get_ports Enable]
set_property IOSTANDARD LVCMOS33 [get_ports Enable]

## Q -> LED0
set_property PACKAGE_PIN U16 [get_ports Q]
set_property IOSTANDARD LVCMOS33 [get_ports Q]

## Qbar -> LED1
set_property PACKAGE_PIN E19 [get_ports Qbar]
set_property IOSTANDARD LVCMOS33 [get_ports Qbar]
