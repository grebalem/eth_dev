#Sync core
create_ip -name gig_ethernet_pcs_pma -vendor xilinx.com -library ip -version 16.2 -module_name gig_ethernet_pcs_pma_0
set_property -dict [list \
	CONFIG.Standard {SGMII} \
	CONFIG.Physical_Interface {LVDS} \
	CONFIG.TxLane0_Placement {DIFF_PAIR_2} \
	CONFIG.Tx_In_Upper_Nibble {0} \
	CONFIG.Management_Interface {false} \
	CONFIG.SupportLevel {Include_Shared_Logic_in_Core} \
	CONFIG.LvdsRefClk {625}] \
	[get_ips gig_ethernet_pcs_pma_0]


create_ip -name clk_wiz -vendor xilinx.com -library ip -version 6.0 -module_name clk_wiz_0
set_property -dict [list \
  CONFIG.CLKIN1_JITTER_PS {33.330000000000005} \
  CONFIG.CLKOUT1_JITTER {126.438} \
  CONFIG.CLKOUT1_PHASE_ERROR {84.520} \
  CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {50.000} \
  CONFIG.CLKOUT2_JITTER {106.400} \
  CONFIG.CLKOUT2_PHASE_ERROR {84.520} \
  CONFIG.CLKOUT2_REQUESTED_OUT_FREQ {125.000} \
  CONFIG.CLKOUT2_USED {true} \
  CONFIG.MMCM_CLKFBOUT_MULT_F {12.500} \
  CONFIG.MMCM_CLKIN1_PERIOD {3.333} \
  CONFIG.MMCM_CLKIN2_PERIOD {10.0} \
  CONFIG.MMCM_CLKOUT0_DIVIDE_F {25.000} \
  CONFIG.MMCM_CLKOUT1_DIVIDE {10} \
  CONFIG.MMCM_DIVCLK_DIVIDE {3} \
  CONFIG.NUM_OUT_CLKS {2} \
  CONFIG.PRIM_IN_FREQ {300.000} \
  CONFIG.PRIM_SOURCE {Differential_clock_capable_pin} \
] [get_ips clk_wiz_0]


