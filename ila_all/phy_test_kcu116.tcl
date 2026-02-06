# Requred line - number of ila_cores in the design. Maximum value - 5
set ila_qty        2 
set ila_gen_name "phy_test_kcu116"

# phy_test_kcu116
# First item in every data list must be register
# dbg_hub_clk is set as clock for data_lst_obj0	
# list_of_files=kcu116_top.v  

set data_lst_obj0  "gmii_rxd_sgmii[*]
					gmii_rx_dv_sgmii
					gmii_rx_er_sgmii
					status_vector_sgmii[*]
          init_done_w
				   "				

set data_lst_obj1 "sys_rstn
                   sys_rstn_cnt[*]
                   phy_reset_reg
                   an_restart_config
                   an_restart_config_cnt[*]
                   init_done_w
                   "
