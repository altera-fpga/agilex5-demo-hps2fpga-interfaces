#
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#
load_package vds
# project_new no_pins_top
# 
# Info: Current script was exported with Quartus Prime Pro Release 26.3.1 Build 84
# 
regexp {[\.0-9]+} $quartus(version) import_release
if {$import_release != "26.3.1"} {
	post_message -type error "Cannot import script exported from Quartus Prime Pro version \"26.3.1 Build 84\" into current release \"$import_release\".\n\tOpen, upgrade, and validate the original system in VDS to ensure design correctness."
	return
}
proc get_current_hier {} {
set current_hier [vds::get_current_hier]
if {$current_hier == "|"} {
	set current_hier ""
}
return $current_hier
}

vds::create_system no_pins_hps -force
vds::create_cell -properties { parameters:EMAC0_Mode {RGMII} parameters:EMAC0_PinMuxing {FPGA} parameters:EMIF_AXI_Enable {true} parameters:EMIF_Topology {1} parameters:F2H_IRQ_Enable {true} parameters:GP_Enable {true} parameters:H2F_Width {32} parameters:HPS_IO_Enable {{NONE} {NONE} {UART0:TX} {UART0:RX} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {HCLK:HPS_OSC_CLK} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE}} parameters:I2C0_Mode {default} parameters:I2C0_PinMuxing {FPGA} parameters:MPU_Events_Enable {false} parameters:Pwr_boot_core_sel {2} parameters:Pwr_mpu_l3_cache_size {2} parameters:SPIM0_Mode {Single_slave_selects} parameters:SPIM0_PinMuxing {FPGA} parameters:UART0_Mode {No_flow_control} parameters:UART0_PinMuxing {IO} parameters:UART1_Mode {Flow_control} parameters:UART1_PinMuxing {FPGA} parameters:User0_clk_enable {true} parameters:User0_clk_freq {400.0} parameters:User0_clk_src_select {1} parameters:User1_clk_enable {true} parameters:User1_clk_freq {200.0} parameters:User1_clk_src_select {1} parameters:f2s_SMMU {true} parameters:f2s_address_width {32} parameters:f2sdram_address_width {32}  } -vlnv altera.com:ip:intel_agilex_5_soc:14.2.0 agilex_5_soc
vds::create_cell -vlnv altera.com:ip:emif_io96b_ecc_hps:1.0 emif_bank3a_hps
vds::set_properties {emif_0_ddr4comp|CTRL_ALL_STRB_EN true emif_0_ddr4comp|CTRL_DM_EN true emif_0_ddr4comp|CTRL_FIXED_PRIORITY_EN true emif_0_ddr4comp|CTRL_FIXED_R_PRIORITY 1 emif_0_ddr4comp|CTRL_PERFORMANCE_PROFILE SEQ_SIMU emif_0_ddr4comp|CTRL_PLACEMENT_EN false emif_0_ddr4comp|EMIF_INST_NAME emif_0_ddr4comp emif_0_ddr4comp|EX_DESIGN_USER_PLL_OUTPUT_FREQ_MHZ 400.0 emif_0_ddr4comp|IS_HPS true emif_0_ddr4comp|JEDEC_OVERRIDE_TABLE_PARAM_NAME {{MEM_TRAS_NS} {MEM_TCCD_S_NS} {MEM_TRRD_L_NS} {MEM_TFAW_NS} {MEM_TWTR_L_NS} {MEM_TWTR_S_NS} {MEM_TMRD_NS} {MEM_TCKSRE_NS} {MEM_TCKSRX_NS} {MEM_TCKE_NS} {MEM_TCKESR_CYC} {MEM_TMPRR_NS} {MEM_TXP_NS} {MEM_TXS_DLL_NS} {MEM_TCPDED_NS} {MEM_TMOD_NS} {MEM_TZQCS_NS}} emif_0_ddr4comp|MEM_CHANNEL_ECC_DQ_WIDTH 8 emif_0_ddr4comp|MEM_CL_CYC 19.0 emif_0_ddr4comp|MEM_CWL_CYC 14.0 emif_0_ddr4comp|MEM_DIE_DENSITY_GBITS 16 emif_0_ddr4comp|MEM_DIE_DQ_WIDTH 8 emif_0_ddr4comp|MEM_DQ_VREF 35 emif_0_ddr4comp|MEM_FINE_GRANULARITY_REFRESH_MODE 1.0 emif_0_ddr4comp|MEM_ODT_DQ_X_IDLE off emif_0_ddr4comp|MEM_ODT_DQ_X_NON_TGT_RD off emif_0_ddr4comp|MEM_ODT_DQ_X_NON_TGT_WR off emif_0_ddr4comp|MEM_ODT_DQ_X_RON 7 emif_0_ddr4comp|MEM_ODT_DQ_X_TGT_WR 4 emif_0_ddr4comp|MEM_ODT_NOM off emif_0_ddr4comp|MEM_ODT_PARK 4 emif_0_ddr4comp|MEM_ODT_WR off emif_0_ddr4comp|MEM_OPERATING_FREQ_MHZ 1333.333 emif_0_ddr4comp|MEM_OPERATING_FREQ_MHZ_AUTOSET_EN false emif_0_ddr4comp|MEM_PAGE_SIZE 1024.0 emif_0_ddr4comp|MEM_RANKS_SHARE_CK_EN true emif_0_ddr4comp|MEM_RD_PREAMBLE_MODE 1.0 emif_0_ddr4comp|MEM_SPEEDBIN 3200AA emif_0_ddr4comp|MEM_TCCD_L_NS 5.0 emif_0_ddr4comp|MEM_TCCD_S_NS 4.0 emif_0_ddr4comp|MEM_TCKESR_CYC 7.0 emif_0_ddr4comp|MEM_TCKE_NS 4.0 emif_0_ddr4comp|MEM_TCKSRE_NS 8.0 emif_0_ddr4comp|MEM_TCKSRX_NS 8.0 emif_0_ddr4comp|MEM_TCK_CL_CWL_MAX_NS 0.833 emif_0_ddr4comp|MEM_TCK_CL_CWL_MIN_NS 0.75 emif_0_ddr4comp|MEM_TCPDED_NS 4.0 emif_0_ddr4comp|MEM_TDQSCK_MAX_MIN_NS 0.16 emif_0_ddr4comp|MEM_TFAW_NS 35.0 emif_0_ddr4comp|MEM_TMOD_NS 24.0 emif_0_ddr4comp|MEM_TMPRR_NS 1.0 emif_0_ddr4comp|MEM_TMRD_NS 8.0 emif_0_ddr4comp|MEM_TRAS_MAX_NS 70200.0 emif_0_ddr4comp|MEM_TRAS_MIN_NS 32.0 emif_0_ddr4comp|MEM_TRAS_NS 35.0 emif_0_ddr4comp|MEM_TRCD_NS 13.75 emif_0_ddr4comp|MEM_TRC_NS 45.75 emif_0_ddr4comp|MEM_TREFI_NS 7800.0 emif_0_ddr4comp|MEM_TRFC_NS 550.0 emif_0_ddr4comp|MEM_TRP_NS 13.75 emif_0_ddr4comp|MEM_TRRD_L_NS 6.0 emif_0_ddr4comp|MEM_TRRD_S_NS 3.0 emif_0_ddr4comp|MEM_TRTP_NS 7.5 emif_0_ddr4comp|MEM_TWR_CRC_DM_NS 3.75 emif_0_ddr4comp|MEM_TWR_NS 15.0 emif_0_ddr4comp|MEM_TWTR_L_CRC_DM_NS 3.75 emif_0_ddr4comp|MEM_TWTR_L_NS 6.0 emif_0_ddr4comp|MEM_TWTR_S_CRC_DM_NS 3.75 emif_0_ddr4comp|MEM_TWTR_S_NS 2.0 emif_0_ddr4comp|MEM_TXP_NS 5.0 emif_0_ddr4comp|MEM_TXS_DLL_NS 597.0 emif_0_ddr4comp|MEM_TXS_NS 560.0 emif_0_ddr4comp|MEM_TZQCS_NS 128.0 emif_0_ddr4comp|MEM_TZQINIT_CYC 1024.0 emif_0_ddr4comp|MEM_TZQOPER_CYC 512.0 emif_0_ddr4comp|MEM_VREF_DQ_X_VALUE 67.75 emif_0_ddr4comp|MEM_WR_PREAMBLE_MODE 1.0 emif_0_ddr4comp|PHY_AC_TX_EQUALIZATION OFF emif_0_ddr4comp|PHY_CK_TX_EQUALIZATION OFF emif_0_ddr4comp|PHY_CS_TX_EQUALIZATION OFF emif_0_ddr4comp|PHY_DQ_TX_EQUALIZATION OFF emif_0_ddr4comp|PHY_MAINBAND_ACCESS_MODE HARD_PATH emif_0_ddr4comp|PHY_REFCLK_ADVANCED_SELECT_EN true emif_0_ddr4comp|PHY_REFCLK_FREQ_MHZ 149.9999 emif_0_ddr4comp|PHY_REFCLK_FREQ_MHZ_AUTOSET_EN false emif_0_ddr4comp|PHY_SIDEBAND_ACCESS_MODE HARD_PATH emif_0_ddr4comp|PHY_SWIZZLE_MAP {BYTE_SWIZZLE_CH0=0 X X X 1 2 3 ECC;PIN_SWIZZLE_CH0_DQS0=2 0 6 4 7 5 3 1;PIN_SWIZZLE_CH0_DQS1=14 11 12 8 10 9 13 15;PIN_SWIZZLE_CH0_DQS2=16 20 22 18 23 21 19 17;PIN_SWIZZLE_CH0_DQS3=26 30 28 24 25 27 29 31;PIN_SWIZZLE_CH0_ECC=4 6 2 0 1 7 5 3;} emif_0_ddr4comp|PHY_TERM_X_AC_OUTPUT_IO_STD_TYPE SSTL emif_0_ddr4comp|PHY_TERM_X_AC_SLEW_RATE FASTEST emif_0_ddr4comp|PHY_TERM_X_CK_OUTPUT_IO_STD_TYPE DF_SSTL emif_0_ddr4comp|PHY_TERM_X_CK_SLEW_RATE FASTEST emif_0_ddr4comp|PHY_TERM_X_CS_OUTPUT_IO_STD_TYPE SSTL emif_0_ddr4comp|PHY_TERM_X_CS_SLEW_RATE FASTEST emif_0_ddr4comp|PHY_TERM_X_DQS_IO_STD_TYPE DF_POD emif_0_ddr4comp|PHY_TERM_X_DQ_IO_STD_TYPE POD emif_0_ddr4comp|PHY_TERM_X_DQ_SLEW_RATE FASTEST emif_0_ddr4comp|PHY_TERM_X_DQ_VREF 68.3 emif_0_ddr4comp|PHY_TERM_X_GPIO_IO_STD_TYPE LVCMOS emif_0_ddr4comp|PHY_TERM_X_REFCLK_IO_STD_TYPE TRUE_DIFF emif_0_ddr4comp|PHY_TERM_X_R_S_AC_OUTPUT_OHM SERIES_34_OHM_CAL emif_0_ddr4comp|PHY_TERM_X_R_S_CK_OUTPUT_OHM SERIES_34_OHM_CAL emif_0_ddr4comp|PHY_TERM_X_R_S_CS_OUTPUT_OHM SERIES_34_OHM_CAL emif_0_ddr4comp|PHY_TERM_X_R_S_DQ_OUTPUT_OHM SERIES_34_OHM_CAL emif_0_ddr4comp|PHY_TERM_X_R_T_DQ_INPUT_OHM RT_50_OHM_CAL emif_0_ddr4comp|PHY_TERM_X_R_T_GPIO_INPUT_OHM RT_OFF emif_0_ddr4comp|PHY_TERM_X_R_T_REFCLK_INPUT_OHM RT_DIFF parameters:EMIF_PROTOCOL DDR4_COMP parameters:EMIF_TOPOLOGY 1x32 refclk_bridge|CONNECTIONS {{refclk_in\ \ \ \ \ \ \ \ refclk_in_gpio} {refclk_out_gpio\ \ refclk_out}} refclk_bridge|INTERFACES {{refclk_in\ \ \ \ \ \ \ \ clock\ \ \ \ sink} {refclk_out\ \ \ \ \ \ \ clock\ \ \ \ source} {refclk_in_gpio\ \ \ conduit\ \ end} {refclk_out_gpio\ \ conduit\ \ start}} refclk_bridge|PORTS {{refclk_in\ \ \ \ \ \ \ \ refclk_in\ \ \ \ \ \ \ \ \ clk\ \ \ \ \ \ input\ \ \ \ 1} {refclk_out\ \ \ \ \ \ \ refclk_out\ \ \ \ \ \ \ \ clk\ \ \ \ \ \ output\ \ \ 1} {refclk_in_gpio\ \ \ refclk_in_gpio\ \ \ \ export\ \ \ output\ \ \ 1} {refclk_out_gpio\ \ refclk_out_gpio\ \ \ export\ \ \ input\ \ \ \ 1}} refclk_gpio|PIN_TYPE_GUI Input refclk_gpio|SIZE 1} [vds::get_cells emif_bank3a_hps]
vds::connect_interface_net -dest emif_bank3a_hps|io96b0_to_hps -src agilex_5_soc|io96b0_to_hps
vds::export_interface_pin agilex_5_soc|emac0 agilex_5_soc_emac0
vds::export_interface_pin agilex_5_soc|f2sdram agilex_5_soc_f2sdram
vds::export_interface_pin agilex_5_soc|fpga2hps agilex_5_soc_fpga2hps
vds::export_interface_pin agilex_5_soc|fpga2hps_interrupt_irq0 agilex_5_soc_fpga2hps_interrupt_irq0
vds::export_interface_pin agilex_5_soc|fpga2hps_interrupt_irq1 agilex_5_soc_fpga2hps_interrupt_irq1
vds::export_interface_pin agilex_5_soc|hps2fpga agilex_5_soc_hps2fpga
vds::export_interface_pin agilex_5_soc|hps_gp agilex_5_soc_hps_gp
vds::export_interface_pin agilex_5_soc|hps_io agilex_5_soc_hps_io
vds::export_interface_pin agilex_5_soc|I2C0 agilex_5_soc_i2c0
vds::export_interface_pin agilex_5_soc|lwhps2fpga agilex_5_soc_lwhps2fpga
vds::export_interface_pin agilex_5_soc|spim0 agilex_5_soc_spim0
vds::export_interface_pin agilex_5_soc|uart1 agilex_5_soc_uart1
vds::export_interface_pin emif_bank3a_hps|mem_0 emif_bank3a_hps_mem_0
vds::export_interface_pin emif_bank3a_hps|mem_ck_0 emif_bank3a_hps_mem_ck_0
vds::export_pin agilex_5_soc|I2C0_scl_oe agilex_5_soc_i2c0_scl_oe
vds::export_pin agilex_5_soc|emac0_app_rst agilex_5_soc_emac0_app_rst
vds::export_pin agilex_5_soc|h2f_reset agilex_5_soc_h2f_reset
vds::export_pin agilex_5_soc|h2f_user0_clk agilex_5_soc_h2f_user0_clk
vds::export_pin agilex_5_soc|h2f_user1_clk agilex_5_soc_h2f_user1_clk
vds::export_pin agilex_5_soc|spim0_sclk_out agilex_5_soc_spim0_sclk_out
vds::export_pin agilex_5_soc|emac_ptp_clk agilex_5_soc_emac_ptp_clk
vds::export_pin agilex_5_soc|emac_timestamp_clk agilex_5_soc_emac_timestamp_clk
vds::export_pin agilex_5_soc|emac_timestamp_data agilex_5_soc_emac_timestamp_data
vds::export_pin agilex_5_soc|f2sdram_axi_clock agilex_5_soc_f2sdram_axi_clock
vds::export_pin agilex_5_soc|f2sdram_axi_reset agilex_5_soc_f2sdram_axi_reset
vds::export_pin agilex_5_soc|fpga2hps_clock agilex_5_soc_fpga2hps_clock
vds::export_pin agilex_5_soc|fpga2hps_reset agilex_5_soc_fpga2hps_reset
vds::export_pin agilex_5_soc|hps2fpga_axi_clock agilex_5_soc_hps2fpga_axi_clock
vds::export_pin agilex_5_soc|hps2fpga_axi_reset agilex_5_soc_hps2fpga_axi_reset
vds::export_pin agilex_5_soc|I2C0_scl_i agilex_5_soc_i2c0_scl_i
vds::export_pin agilex_5_soc|lwhps2fpga_axi_clock agilex_5_soc_lwhps2fpga_axi_clock
vds::export_pin agilex_5_soc|lwhps2fpga_axi_reset agilex_5_soc_lwhps2fpga_axi_reset
vds::export_pin emif_bank3a_hps|mem_reset_n emif_bank3a_hps_mem_reset_n
vds::export_pin emif_bank3a_hps|oct_0 emif_bank3a_hps_oct_0
vds::export_pin emif_bank3a_hps|ref_clk emif_bank3a_hps_ref_clk

vds::validate_system
vds::save_system no_pins_hps

post_message "Script completed successfully."
