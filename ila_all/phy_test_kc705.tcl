# Requred line - number of ila_cores in the design. Maximum value - 5
set ila_qty         1
set ila_gen_name "phy_test_kc705"

# phy_test_kc705
# First item in every data list must be register
# dbg_hub_clk is set as clock for data_lst_obj0	
# list_of_files=kc705_top.v  

set data_lst_obj0  "gmii_rxd[*]
                    gmii_rx_dv
		            gmii_rx_er
					status_vector[*]
					sfp_los
					gmii_rxd_sgmii[*]
					gmii_rx_dv_sgmii
					gmii_rx_er_sgmii
					status_vector_sgmii[*]	
					an_restart_config_cnt[*]
					an_restart_config
				   "																								  
