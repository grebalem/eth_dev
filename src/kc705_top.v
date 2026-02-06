`timescale 1ns/1ps

module kc705_top (
  input SYSCLK_P,        // 200 MHz
  input SYSCLK_N,   
// Interface with PHY
  inout PHY_MDIO,
  output PHY_MDC,
  input PHY_INT,
  output PHY_RESET,
  //
  input PHY_CRS,
  input PHY_COL,
  // 
  input PHY_RXCLK,
  input PHY_RXER,
  input PHY_RXCTL_RXDV,
  input [7:0] PHY_RXD, 
  //
  output PHY_TXC_GTXCLK,
  input PHY_TXCLK,
  output PHY_TXER,
  output PHY_TXCTL_TXEN,
  output [7:0] PHY_TXD,
  //   
  input SGMIICLK_Q0_P,
  input SGMIICLK_Q0_N,
  output SGMII_TX_P,
  output SGMII_TX_N,
  input  SGMII_RX_P,
  input  SGMII_RX_N,      
  
  output SFP_TX_P,
  output SFP_TX_N,
  input  SFP_RX_P,
  input  SFP_RX_N,
  
  output SFP_TX_DISABLE,
  input  SFP_LOS_LS,
  //LEDs
  output [7:0] GPIO_LED,
  //Pushbuttons
  input GPIO_SW_W,
  input GPIO_SW_N,
  input GPIO_SW_C,
  input GPIO_SW_S,
  input GPIO_SW_E
);                   

wire clk1_w;  // 50MHz
wire locked_w; 

reg phy_reset;

assign PHY_RESET = phy_reset; 
assign PHY_MDC = 1'b0;

wire phy_mdio_w = 1'b0;

assign PHY_MDIO = phy_mdio_w;

assign SFP_TX_DISABLE = 1'b0;   

wire [63:0] fw_date_w = 64'h0;

clk_wiz_0 clk_mgmt
 (
  // Clock out ports
  .clk_out1(clk1_w),     // output clk_out1
  // Status and control signals
  .reset(1'b0), // input reset
  .locked(locked_w),       // output locked
 // Clock in ports
  .clk_in1_p(SYSCLK_P),    // input clk_in1_p
  .clk_in1_n(SYSCLK_N)
  );    // input clk_in1_n
  
reg sys_rstn = 1'b0;
reg [5:0] sys_rstn_cnt = 6'h0;

always @ (posedge clk1_w) phy_reset <= sys_rstn;

always @ (posedge clk1_w)
  begin
    if (~locked_w)
      begin
        sys_rstn <= 1'b0;
        sys_rstn_cnt <= 6'h0;
      end                    
    else
      begin
        if (~sys_rstn_cnt[5])
          begin
            sys_rstn_cnt <= sys_rstn_cnt + 1'b1;
            sys_rstn <= 1'b0;
          end                
        else sys_rstn <= 1'b1;
      end
  end
  
wire userclk_w;
wire userclk2_w;         

wire [7:0] gmii_txd_sgmii_w;
wire gmii_tx_en_sgmii_w;
wire gmii_tx_er_sgmii_w;
wire [7:0] gmii_rxd_sgmii_w;
wire gmii_rx_dv_sgmii_w;
wire gmii_rx_er_sgmii_w;

reg [7:0] gmii_rxd_sgmii;
reg gmii_rx_dv_sgmii;
reg gmii_rx_er_sgmii;

always @ (posedge userclk2_w) gmii_rxd_sgmii <= gmii_rxd_sgmii_w;
always @ (posedge userclk2_w) gmii_rx_dv_sgmii <= gmii_rx_dv_sgmii_w;
always @ (posedge userclk2_w) gmii_rx_er_sgmii <= gmii_rx_er_sgmii_w;

assign gmii_txd_sgmii_w = gmii_rxd_sgmii;
assign gmii_tx_en_sgmii_w = gmii_rx_dv_sgmii;
assign gmii_tx_er_sgmii_w = gmii_rx_er_sgmii;

wire [4:0] configuration_vector_sgmii_w = 5'b10000;
wire [15:0] an_adv_config_vector_sgmii_w = 16'b1001_1000_0000_0001;

wire [15:0] status_vector_sgmii_w;

reg [15:0] status_vector_sgmii;

always @ (posedge userclk2_w) status_vector_sgmii <= status_vector_sgmii_w;

wire gtrefclk_out_w;
wire gtrefclk_bufg_out_w;       
wire pma_reset_out_w;               
wire mmcm_locked_out_w;           
wire rxuserclk_out_w;
wire rxuserclk2_out_w;
wire gt0_qplloutclk_out_w;
wire gt0_qplloutrefclk_out_w;


gig_ethernet_pcs_pma_0 eth_inst0 (
  .gtrefclk_p(SGMIICLK_Q0_P),                          // input wire gtrefclk_p
  .gtrefclk_n(SGMIICLK_Q0_N),                          // input wire gtrefclk_n
  .gtrefclk_out(gtrefclk_out_w),                      // output wire gtrefclk_out
  .gtrefclk_bufg_out(gtrefclk_bufg_out_w),            // output wire gtrefclk_bufg_out
  .txn(SGMII_TX_N),                                        // output wire txn
  .txp(SGMII_TX_P),                                        // output wire txp
  .rxn(SGMII_RX_N),                                        // input wire rxn
  .rxp(SGMII_RX_P),                                        // input wire rxp
  .independent_clock_bufg(clk1_w),  // input wire independent_clock_bufg
  .userclk_out(userclk_w),                        // output wire userclk_out
  .userclk2_out(userclk2_w),                      // output wire userclk2_out
  .rxuserclk_out(rxuserclk_out_w),                    // output wire rxuserclk_out
  .rxuserclk2_out(rxuserclk2_out_w),                  // output wire rxuserclk2_out
  .resetdone(),                            // output wire resetdone
  .pma_reset_out(pma_reset_out_w),                    // output wire pma_reset_out
  .mmcm_locked_out(mmcm_locked_out_w),                // output wire mmcm_locked_out
  .sgmii_clk_r(),                        // output wire sgmii_clk_r
  .sgmii_clk_f(),                        // output wire sgmii_clk_f
  .sgmii_clk_en(),                      // output wire sgmii_clk_en
  .gmii_txd(gmii_txd_sgmii_w),                              // input wire [7 : 0] gmii_txd
  .gmii_tx_en(gmii_tx_en_sgmii_w),                          // input wire gmii_tx_en
  .gmii_tx_er(gmii_tx_er_sgmii_w),                          // input wire gmii_tx_er
  .gmii_rxd(gmii_rxd_sgmii_w),                              // output wire [7 : 0] gmii_rxd
  .gmii_rx_dv(gmii_rx_dv_sgmii_w),                          // output wire gmii_rx_dv
  .gmii_rx_er(gmii_rx_er_sgmii_w),                          // output wire gmii_rx_er
  .gmii_isolate(),                      // output wire gmii_isolate
  .configuration_vector(configuration_vector_sgmii_w),      // input wire [4 : 0] configuration_vector
  .an_interrupt(),                      // output wire an_interrupt
  .an_adv_config_vector(an_adv_config_vector_sgmii_w),      // input wire [15 : 0] an_adv_config_vector
  .an_restart_config(1'b0),            // input wire an_restart_config
  .speed_is_10_100(1'b0),                // input wire speed_is_10_100
  .speed_is_100(1'b0),                      // input wire speed_is_100
  .status_vector(status_vector_sgmii_w),                    // output wire [15 : 0] status_vector
  .reset(~sys_rstn),                                    // input wire reset
  .signal_detect(1'b1),                    // input wire signal_detect
  .gt0_qplloutclk_out(gt0_qplloutclk_out_w),          // output wire gt0_qplloutclk_out
  .gt0_qplloutrefclk_out(gt0_qplloutrefclk_out_w)    // output wire gt0_qplloutrefclk_out
);                    

wire [7:0] gmii_txd_w;
wire gmii_tx_en_w;
wire gmii_tx_er_w;
wire [7:0] gmii_rxd_w;
wire gmii_rx_dv_w;
wire gmii_rx_er_w;

reg [7:0] gmii_rxd;
reg gmii_rx_dv;
reg gmii_rx_er;

always @ (posedge userclk2_w) gmii_rxd <= gmii_rxd_w;
always @ (posedge userclk2_w) gmii_rx_dv <= gmii_rx_dv_w;
always @ (posedge userclk2_w) gmii_rx_er <= gmii_rx_er_w;

assign gmii_txd_w = gmii_rxd;
assign gmii_tx_en_w = gmii_rx_dv;
assign gmii_tx_er_w = gmii_rx_er;


wire [4:0] configuration_vector_w = 5'b10000;
wire [15:0] an_adv_config_vector_w = 16'b0000_0000_0010_0000;

wire [15:0] status_vector_w;

reg [15:0] status_vector;

always @ (posedge userclk2_w) status_vector <= status_vector_w;

reg sfp_los;                          

reg an_restart_config = 1'b0;

reg [27:0] an_restart_config_cnt = 28'h0;

always @ (posedge userclk2_w)
  begin
    if (~sys_rstn) an_restart_config_cnt <= 28'h0;
    else if (an_restart_config_cnt != 28'hFFFFFF) an_restart_config_cnt <= an_restart_config_cnt + 1'b1;
  end                     
  
always @ (posedge userclk2_w)
  begin
    if (~sys_rstn) an_restart_config <= 1'b0;
    else
      begin
        if (an_restart_config_cnt == 28'hFFFFF0) an_restart_config <= 1'b1;
        else if (an_restart_config_cnt == 28'hFFFFF4) an_restart_config <= 1'b0;
      end
  end


always @ (posedge userclk2_w) sfp_los <= SFP_LOS_LS;

gig_ethernet_pcs_pma_1 eth_inst1 (
  .gtrefclk_bufg(gtrefclk_bufg_out_w),                    // input wire gtrefclk_bufg
  .gtrefclk(gtrefclk_out_w),                              // input wire gtrefclk
  .txn(SFP_TX_N),                                        // output wire txn
  .txp(SFP_TX_P),                                        // output wire txp
  .rxn(SFP_RX_N),                                        // input wire rxn
  .rxp(SFP_RX_P),                                        // input wire rxp
  .independent_clock_bufg(clk1_w),  // input wire independent_clock_bufg
  .txoutclk(),                              // output wire txoutclk
  .rxoutclk(),                              // output wire rxoutclk
  .resetdone(),                            // output wire resetdone
  .cplllock(),                              // output wire cplllock
  .mmcm_reset(),                          // output wire mmcm_reset
  .userclk(userclk_w),                                // input wire userclk
  .userclk2(userclk2_w),                              // input wire userclk2
  .pma_reset(pma_reset_out_w),                            // input wire pma_reset
  .mmcm_locked(mmcm_locked_out_w),                        // input wire mmcm_locked
  .rxuserclk(rxuserclk_out_w),                            // input wire rxuserclk
  .rxuserclk2(rxuserclk2_out_w),                          // input wire rxuserclk2
  .gmii_txd(gmii_txd_w),                              // input wire [7 : 0] gmii_txd
  .gmii_tx_en(gmii_tx_en_w),                          // input wire gmii_tx_en
  .gmii_tx_er(gmii_tx_er_w),                          // input wire gmii_tx_er
  .gmii_rxd(gmii_rxd_w),                              // output wire [7 : 0] gmii_rxd
  .gmii_rx_dv(gmii_rx_dv_w),                          // output wire gmii_rx_dv
  .gmii_rx_er(gmii_rx_er_w),                          // output wire gmii_rx_er
  .gmii_isolate(),                      // output wire gmii_isolate
  .configuration_vector(configuration_vector_w),      // input wire [4 : 0] configuration_vector
  .an_interrupt(),                      // output wire an_interrupt
  .an_adv_config_vector(an_adv_config_vector_w),      // input wire [15 : 0] an_adv_config_vector
  .an_restart_config(1'b0),//(an_restart_config),            // input wire an_restart_config
  .status_vector(status_vector_w),                    // output wire [15 : 0] status_vector
  .reset(~sys_rstn),                                    // input wire reset
  .signal_detect(~SFP_LOS_LS),                    // input wire signal_detect
  .gt0_qplloutclk_in(gt0_qplloutclk_out_w),            // input wire gt0_qplloutclk_in
  .gt0_qplloutrefclk_in(gt0_qplloutrefclk_out_w)      // input wire gt0_qplloutrefclk_in
);




endmodule