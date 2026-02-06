# Requred line - number of ila_cores in the design. Maximum value - 5
set ila_qty         3
set ila_gen_name "phy_test2_kcu116"

# phy_test_kcu116
# First item in every data list must be register
# dbg_hub_clk is set as clock for data_lst_obj0	
# list_of_files=kcu116_top.v mdio/mdio_wrapper.v  

set data_lst_obj0  "sys_rstn
                    sys_rstn_cnt[*]
				   "											

set data_lst_obj1 "mw_inst/state_reg[*]
                   mw_inst/init_done_o
                   mw_inst/mdio_cmd_reg_addr[*]
                   mw_inst/mdio_cmd_data[*]
                   mw_inst/mdio_cmd_opcode[*]
                   mw_inst/mdio_cmd_valid
                   mw_inst/mdio_cmd_ready
                   mw_inst/mdio_i
                   mw_inst/mdio_o
                   mw_inst/mdio_t
                   mw_inst/mdc_o
                   "

set data_lst_obj2 "gmii_rxd_sgmii[*]
                   gmii_rx_dv_sgmii
                   gmii_rx_er_sgmii
                   status_vector_sgmii_w[*]
                   "
