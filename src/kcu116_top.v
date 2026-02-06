`timescale 1ns/1ps

module kcu116_top (
  input SYSCLK_P,        // 300 MHz
  input SYSCLK_N,   
// Interface with PHY
  inout PHY_MDIO,
  output PHY_MDC,
  output PHY_INT,
  output PHY_RESET,
  //
  input SGMIICLK_Q0_P,
  input SGMIICLK_Q0_N,
  output SGMII_TX_P,
  output SGMII_TX_N,
  input  SGMII_RX_P,
  input  SGMII_RX_N,
  //
  output [1:0] gpio_led_o,
  input reset_i,
  input btn_sw_c_i
);                   

wire clk1_w;  // 50MHz
wire clk125_w;   // 125MHz
wire locked_w;

assign PHY_INT = 1'bz;

wire [63:0] fw_date_w = 64'h0;

clk_wiz_0 clk_mgmt
 (
  // Clock out ports
  .clk_out1(clk1_w),     // output clk_out1
  .clk_out2(clk125_w),   // 
  // Status and control signals
  .reset(1'b0), // input reset
  .locked(locked_w),       // output locked
 // Clock in ports
  .clk_in1_p(SYSCLK_P),    // input clk_in1_p
  .clk_in1_n(SYSCLK_N)
  );    // input clk_in1_n
  
reg sys_rstn = 1'b0;
reg [5:0] sys_rstn_cnt = 6'h0;

always @ (posedge clk1_w)
  begin
    if (~locked_w || reset_i)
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

  reg phy_reset_reg = 1'b1;

  assign PHY_RESET = phy_reset_reg;

  reg btn_sw_c_dly, btn_sw_c_dly2;

  always @ (posedge clk1_w) btn_sw_c_dly <= btn_sw_c_i;
  always @ (posedge clk1_w) btn_sw_c_dly2 <= btn_sw_c_dly;

  reg [23:0] btn_debounce = 24'h0;

  always @ (posedge clk1_w) begin
    if (~btn_sw_c_dly2) phy_reset_reg <= 1'b1;
    else if (btn_debounce[23]) phy_reset_reg <= 1'b0;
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

wire gmii_isolate_w;
wire an_interrupt_w;

wire mdio_i = PHY_MDIO;
wire mdio_o;
wire mdio_t;

assign PHY_MDIO = (mdio_t) ? 1'bz : mdio_o;

wire init_done_w;

mdio_wrapper mw_inst (
  .clk_i        (clk125_w),
  .rstn_i       (sys_rstn),
  //
  .mdc_o        (PHY_MDC),
  .mdio_i       (mdio_i),
  .mdio_o       (mdio_o),
  .mdio_t       (mdio_t),
  //
  .phy_resetn_o (),
  //
  .init_done_o  (init_done_w)
);

reg [31:0] eth_rst_cnt = 32'h0;
reg eth_rst = 1'b1;

always @(posedge clk125_w) begin
  if (~init_done_w) begin
    eth_rst <= 1'b1;
    eth_rst_cnt <= 32'h0;
  end else begin
    if (eth_rst_cnt != 32'h100000) eth_rst_cnt <= eth_rst_cnt + 1'b1;
    else eth_rst <= 1'b0;
  end
end


gig_ethernet_pcs_pma_0 eth_inst0 (
  .txn_0(SGMII_TX_N),                                        // output wire txn
  .txp_0(SGMII_TX_P),                                        // output wire txp
  .rxn_0(SGMII_RX_N),                                        // input wire rxn
  .rxp_0(SGMII_RX_P),                                        // input wire rxp
  .sgmii_clk_r_0(),                        // output wire sgmii_clk_r
  .sgmii_clk_f_0(),                        // output wire sgmii_clk_f
  .sgmii_clk_en_0(),                      // output wire sgmii_clk_en
  .clk125_out(userclk2_w), 
  .refclk625_n(SGMIICLK_Q0_N), 
  .refclk625_p(SGMIICLK_Q0_P), 
  .gmii_txd_0(gmii_txd_sgmii_w),                              // input wire [7 : 0] gmii_txd
  .gmii_tx_en_0(gmii_tx_en_sgmii_w),                          // input wire gmii_tx_en
  .gmii_tx_er_0(gmii_tx_er_sgmii_w),                          // input wire gmii_tx_er
  .gmii_rxd_0(gmii_rxd_sgmii_w),                              // output wire [7 : 0] gmii_rxd
  .gmii_rx_dv_0(gmii_rx_dv_sgmii_w),                          // output wire gmii_rx_dv
  .gmii_rx_er_0(gmii_rx_er_sgmii_w),                          // output wire gmii_rx_er
  .gmii_isolate_0(gmii_isolate_w),                      // output wire gmii_isolate
  .configuration_vector_0(configuration_vector_sgmii_w),      // input wire [4 : 0] configuration_vector
  .an_interrupt_0(an_interrupt_w),                      // output wire an_interrupt
  .an_adv_config_vector_0(an_adv_config_vector_sgmii_w),      // input wire [15 : 0] an_adv_config_vector
  .an_restart_config_0(1'b0),            // input wire an_restart_config
  .speed_is_10_100_0(1'b0),                // input wire speed_is_10_100
  .speed_is_100_0(1'b0),                      // input wire speed_is_100
  .status_vector_0(status_vector_sgmii_w),                    // output wire [15 : 0] status_vector
  .reset(eth_rst),                                    // input wire reset
  .signal_detect_0(~eth_rst),                    // input wire signal_detect
  .riu_rddata_3 (16'b0),
  .riu_valid_3  (1'b0),
  .riu_prsnt_3  (1'b0),
  .riu_rddata_2 (16'b0),
  .riu_valid_2  (1'b0),
  .riu_prsnt_2  (1'b0),
  .riu_rddata_1 (16'b0),
  .riu_valid_1  (1'b0),
  .riu_prsnt_1  (1'b0),
  .tx_dly_rdy_1 (1'b1),
  .rx_dly_rdy_1 (1'b1),
  .rx_vtc_rdy_1 (1'b1),
  .tx_vtc_rdy_1 (1'b1),
  .tx_dly_rdy_2 (1'b1),
  .rx_dly_rdy_2 (1'b1),
  .rx_vtc_rdy_2 (1'b1),
  .tx_vtc_rdy_2 (1'b1),
  .tx_dly_rdy_3 (1'b1),
  .rx_dly_rdy_3 (1'b1),
  .rx_vtc_rdy_3 (1'b1),
  .tx_vtc_rdy_3 (1'b1)
);  

endmodule
