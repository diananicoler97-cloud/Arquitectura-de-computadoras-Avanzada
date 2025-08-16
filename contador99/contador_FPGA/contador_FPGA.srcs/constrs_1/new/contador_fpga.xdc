## Clock
set_property PACKAGE_PIN E3 [get_ports clk]   # CLK100MHZ
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.0 -name sys_clk_pin [get_ports clk]

## Reset (botón central)
set_property PACKAGE_PIN N17 [get_ports reset]   # BTNC
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## Display unidades (CA a CG)
set_property PACKAGE_PIN T10 [get_ports {seg_unidades[0]}]  # CA
set_property PACKAGE_PIN R10 [get_ports {seg_unidades[1]}]  # CB
set_property PACKAGE_PIN K16 [get_ports {seg_unidades[2]}]  # CC
set_property PACKAGE_PIN K13 [get_ports {seg_unidades[3]}]  # CD
set_property PACKAGE_PIN P15 [get_ports {seg_unidades[4]}]  # CE
set_property PACKAGE_PIN T11 [get_ports {seg_unidades[5]}]  # CF
set_property PACKAGE_PIN L18 [get_ports {seg_unidades[6]}]  # CG

## Display decenas (CA a CG)
set_property PACKAGE_PIN T14 [get_ports {seg_decenas[0]}]  # CA
set_property PACKAGE_PIN K2  [get_ports {seg_decenas[1]}]  # CB
set_property PACKAGE_PIN U13 [get_ports {seg_decenas[2]}]  # CC
set_property PACKAGE_PIN J14 [get_ports {seg_decenas[3]}]  # CD
set_property PACKAGE_PIN P14 [get_ports {seg_decenas[4]}]  # CE
set_property PACKAGE_PIN T15 [get_ports {seg_decenas[5]}]  # CF
set_property PACKAGE_PIN R16 [get_ports {seg_decenas[6]}]  # CG

## IO Standard para los segmentos
set_property IOSTANDARD LVCMOS33 [get_ports {seg_unidades[*] seg_decenas[*]}]
