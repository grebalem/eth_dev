create_ip -name gig_ethernet_pcs_pma -vendor xilinx.com -library ip -version 16.2 -module_name gig_ethernet_pcs_pma_0
set_property -dict [list \
	CONFIG.Standard {SGMII} \
	CONFIG.Physical_Interface {Transceiver} \
	CONFIG.Management_Interface {false} \
	CONFIG.SupportLevel {Include_Shared_Logic_in_Core}] \
	[get_ips gig_ethernet_pcs_pma_0]

create_ip -name gig_ethernet_pcs_pma -vendor xilinx.com -library ip -version 16.2 -module_name gig_ethernet_pcs_pma_1
set_property -dict [list \
        CONFIG.Standard {1000BASEX} \
        CONFIG.Physical_Interface {Transceiver} \
        CONFIG.Management_Interface {false}] \
        [get_ips gig_ethernet_pcs_pma_1]

create_ip -name clk_wiz -vendor xilinx.com -library ip -version 6.0 -module_name clk_wiz_0
set_property -dict [list \
	CONFIG.PRIM_SOURCE {Differential_clock_capable_pin} \
	CONFIG.PRIM_IN_FREQ {200.000} \
	CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {50.000} \
	CONFIG.CLKIN1_JITTER_PS {50.0} \
	CONFIG.MMCM_CLKFBOUT_MULT_F {5.000} \
	CONFIG.MMCM_CLKIN1_PERIOD {5.000} \
	CONFIG.MMCM_CLKIN2_PERIOD {10.0} \
	CONFIG.MMCM_CLKOUT0_DIVIDE_F {20.000} \
	CONFIG.CLKOUT1_JITTER {129.198} \
	CONFIG.CLKOUT1_PHASE_ERROR {89.971}] \
	[get_ips clk_wiz_0]


