set_property PACKAGE_PIN K22 [get_ports SYSCLK_P]
set_property IOSTANDARD LVDS [get_ports SYSCLK_P]
set_property PACKAGE_PIN K23 [get_ports SYSCLK_N]
set_property IOSTANDARD LVDS [get_ports SYSCLK_N]

#-------------------------PHY interface------------------------------
set_property PACKAGE_PIN P25 [get_ports PHY_MDIO]
set_property IOSTANDARD LVCMOS18 [get_ports PHY_MDIO]

set_property PACKAGE_PIN U25 [get_ports PHY_MDC]
set_property IOSTANDARD LVCMOS18 [get_ports PHY_MDC]

set_property PACKAGE_PIN R25 [get_ports PHY_INT]
set_property IOSTANDARD LVCMOS18 [get_ports PHY_INT]

set_property PACKAGE_PIN AA23 [get_ports PHY_RESET]
set_property IOSTANDARD LVCMOS18 [get_ports PHY_RESET]


set_property PACKAGE_PIN T24 [get_ports SGMIICLK_Q0_P]
set_property PACKAGE_PIN U24 [get_ports SGMIICLK_Q0_N]

set_property IOSTANDARD LVDS [get_ports SGMIICLK_Q0_P]
set_property IOSTANDARD LVDS [get_ports SGMIICLK_Q0_N]

set_property PACKAGE_PIN N24 [get_ports SGMII_TX_P]
set_property PACKAGE_PIN P24 [get_ports SGMII_TX_N]
set_property PACKAGE_PIN U26 [get_ports SGMII_RX_P]
set_property PACKAGE_PIN V26 [get_ports SGMII_RX_N]

set_property IOSTANDARD LVDS [get_ports SGMII_TX_P]
set_property IOSTANDARD LVDS [get_ports SGMII_TX_N]
set_property IOSTANDARD LVDS [get_ports SGMII_RX_P]
set_property IOSTANDARD LVDS [get_ports SGMII_RX_N]

#--------------------GPIO----------------------------
set_property PACKAGE_PIN C9 [get_ports gpio_led_o[0]]
set_property PACKAGE_PIN D9 [get_ports gpio_led_o[1]]

set_property IOSTANDARD LVCMOS33 [get_ports gpio_led_o[0]]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_led_o[1]]

set_property PACKAGE_PIN B10 [get_ports reset_i]
set_property IOSTANDARD LVCMOS33 [get_ports reset_i]

set_property PACKAGE_PIN A9 [get_ports btn_sw_c_i]
set_property IOSTANDARD LVCMOS33 [get_ports btn_sw_c_i]

set_property CONFIG_VOLTAGE 1.8 [current_design]
set_property CFGBVS GND [current_design]
