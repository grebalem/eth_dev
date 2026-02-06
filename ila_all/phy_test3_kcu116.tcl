# Requred line - number of ila_cores in the design. Maximum value - 5
set ila_qty        3 
set ila_gen_name "phy_test3_kcu116"

# phy_test3_kcu116
# First item in every data list must be register
# dbg_hub_clk is set as clock for data_lst_obj0	
# list_of_files=mdio/mdio_wrapper.v kcu116_top.v  

set data_lst_obj0 "mw_inst/state_reg[*]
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
                   mw_inst/data_out_w[*]
                   mw_inst/data_out_valid_w
                   mw_inst/busy_w
                   "

set data_lst_obj1 "sys_rstn
                   sys_rstn_cnt[*]
                   phy_reset_reg
                   btn_sw_c_dly2
                   btn_debounce[*]
                   "

set data_lst_obj2 "gmii_rxd_sgmii[*]
                   gmii_rx_dv_sgmii
                   gmii_rx_er_sgmii
                   status_vector_sgmii[*]
                   init_done_w
                   "


