create_clock -period 8 -name sgmii_clk [get_ports SGMIICLK_Q0_P]


set_property PACKAGE_PIN AD12 [get_ports SYSCLK_P]
set_property IOSTANDARD LVDS [get_ports SYSCLK_P]
set_property PACKAGE_PIN AD11 [get_ports SYSCLK_N]
set_property IOSTANDARD LVDS [get_ports SYSCLK_N]

#-------------------------PHY interface------------------------------
set_property PACKAGE_PIN J21 [get_ports PHY_MDIO]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_MDIO]

set_property PACKAGE_PIN R23 [get_ports PHY_MDC]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_MDC]

set_property PACKAGE_PIN N30 [get_ports PHY_INT]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_INT]

set_property PACKAGE_PIN L20 [get_ports PHY_RESET]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_RESET]

set_property PACKAGE_PIN R30 [get_ports PHY_CRS]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_CRS]

set_property PACKAGE_PIN W19 [get_ports PHY_COL]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_COL]

set_property PACKAGE_PIN U27 [get_ports PHY_RXCLK]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_RXCLK]

set_property PACKAGE_PIN V26 [get_ports PHY_RXER]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_RXER]

set_property PACKAGE_PIN R28 [get_ports PHY_RXCTL_RXDV]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_RXCTL_RXDV]

set_property PACKAGE_PIN T28 [get_ports {PHY_RXD[7]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_RXD[7]}]
set_property PACKAGE_PIN T26 [get_ports {PHY_RXD[6]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_RXD[6]}]
set_property PACKAGE_PIN T27 [get_ports {PHY_RXD[5]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_RXD[5]}]
set_property PACKAGE_PIN R19 [get_ports {PHY_RXD[4]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_RXD[4]}]
set_property PACKAGE_PIN U28 [get_ports {PHY_RXD[3]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_RXD[3]}]
set_property PACKAGE_PIN T25 [get_ports {PHY_RXD[2]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_RXD[2]}]
set_property PACKAGE_PIN U25 [get_ports {PHY_RXD[1]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_RXD[1]}]
set_property PACKAGE_PIN U30 [get_ports {PHY_RXD[0]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_RXD[0]}]

set_property PACKAGE_PIN K30 [get_ports PHY_TXC_GTXCLK]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_TXC_GTXCLK]

set_property PACKAGE_PIN M28 [get_ports PHY_TXCLK]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_TXCLK]

set_property PACKAGE_PIN N29 [get_ports PHY_TXER]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_TXER]

set_property PACKAGE_PIN M27 [get_ports PHY_TXCTL_TXEN]
set_property IOSTANDARD LVCMOS25 [get_ports PHY_TXCTL_TXEN]

set_property PACKAGE_PIN J28 [get_ports {PHY_TXD[7]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_TXD[7]}]
set_property PACKAGE_PIN L30 [get_ports {PHY_TXD[6]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_TXD[6]}]
set_property PACKAGE_PIN K26 [get_ports {PHY_TXD[5]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_TXD[5]}]
set_property PACKAGE_PIN J26 [get_ports {PHY_TXD[4]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_TXD[4]}]
set_property PACKAGE_PIN L28 [get_ports {PHY_TXD[3]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_TXD[3]}]
set_property PACKAGE_PIN M29 [get_ports {PHY_TXD[2]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_TXD[2]}]
set_property PACKAGE_PIN N25 [get_ports {PHY_TXD[1]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_TXD[1]}]
set_property PACKAGE_PIN N27 [get_ports {PHY_TXD[0]}]
set_property IOSTANDARD LVCMOS25 [get_ports {PHY_TXD[0]}]

set_property PACKAGE_PIN G8 [get_ports SGMIICLK_Q0_P]
set_property PACKAGE_PIN G7 [get_ports SGMIICLK_Q0_N]

set_property PACKAGE_PIN J4 [get_ports SGMII_TX_P]
set_property PACKAGE_PIN H6 [get_ports SGMII_RX_P]
set_property PACKAGE_PIN J3 [get_ports SGMII_TX_N]
set_property PACKAGE_PIN H5 [get_ports SGMII_RX_N]

set_property PACKAGE_PIN H2 [get_ports SFP_TX_P]
set_property PACKAGE_PIN H1 [get_ports SFP_TX_N]
set_property PACKAGE_PIN G4 [get_ports SFP_RX_P]
set_property PACKAGE_PIN G3 [get_ports SFP_RX_N]

set_property PACKAGE_PIN Y20 [get_ports SFP_TX_DISABLE]
set_property IOSTANDARD LVCMOS25 [get_ports SFP_TX_DISABLE]
set_property PACKAGE_PIN P19 [get_ports SFP_LOS_LS]
set_property IOSTANDARD LVCMOS25 [get_ports SFP_LOS_LS]

#------------------------------LEDs------------------------------
set_property PACKAGE_PIN AB8 [get_ports {GPIO_LED[0]}]
set_property IOSTANDARD LVCMOS15 [get_ports {GPIO_LED[0]}]
set_property PACKAGE_PIN AA8 [get_ports {GPIO_LED[1]}]
set_property IOSTANDARD LVCMOS15 [get_ports {GPIO_LED[1]}]
set_property PACKAGE_PIN AC9 [get_ports {GPIO_LED[2]}]
set_property IOSTANDARD LVCMOS15 [get_ports {GPIO_LED[2]}]
set_property PACKAGE_PIN AB9 [get_ports {GPIO_LED[3]}]
set_property IOSTANDARD LVCMOS15 [get_ports {GPIO_LED[3]}]
set_property PACKAGE_PIN AE26 [get_ports {GPIO_LED[4]}]
set_property IOSTANDARD LVCMOS25 [get_ports {GPIO_LED[4]}]
set_property PACKAGE_PIN G19 [get_ports {GPIO_LED[5]}]
set_property IOSTANDARD LVCMOS25 [get_ports {GPIO_LED[5]}]
set_property PACKAGE_PIN E18 [get_ports {GPIO_LED[6]}]
set_property IOSTANDARD LVCMOS25 [get_ports {GPIO_LED[6]}]
set_property PACKAGE_PIN F16 [get_ports {GPIO_LED[7]}]
set_property IOSTANDARD LVCMOS25 [get_ports {GPIO_LED[7]}]
#---------------------------Pushbuttons---------------------------
set_property PACKAGE_PIN AC6 [get_ports GPIO_SW_W]
set_property IOSTANDARD LVCMOS15 [get_ports GPIO_SW_W]
set_property PACKAGE_PIN AA12 [get_ports GPIO_SW_N]
set_property IOSTANDARD LVCMOS15 [get_ports GPIO_SW_N]
set_property PACKAGE_PIN G12 [get_ports GPIO_SW_C]
set_property IOSTANDARD LVCMOS25 [get_ports GPIO_SW_C]
set_property PACKAGE_PIN AB12 [get_ports GPIO_SW_S]
set_property IOSTANDARD LVCMOS15 [get_ports GPIO_SW_S]
set_property PACKAGE_PIN AG5 [get_ports GPIO_SW_E]
set_property IOSTANDARD LVCMOS15 [get_ports GPIO_SW_E]




