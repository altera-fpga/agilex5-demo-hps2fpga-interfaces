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
vds::create_cell -properties { parameters:EMAC0_Mode {RGMII} parameters:EMAC0_PinMuxing {FPGA} parameters:EMIF_AXI_Enable {true} parameters:EMIF_Topology {1} parameters:F2H_IRQ_Enable {true} parameters:GP_Enable {true} parameters:H2F_Width {32} parameters:HPS_IO_Enable {{NONE} {NONE} {UART0:TX} {UART0:RX} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {HCLK:HPS_OSC_CLK} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE} {NONE}} parameters:I2C0_Mode {default} parameters:I2C0_PinMuxing {FPGA} parameters:MPU_Events_Enable {false} parameters:Pwr_boot_core_sel {0} parameters:SPIM0_Mode {Single_slave_selects} parameters:SPIM0_PinMuxing {FPGA} parameters:UART0_Mode {No_flow_control} parameters:UART0_PinMuxing {IO} parameters:UART1_Mode {Flow_control} parameters:UART1_PinMuxing {FPGA} parameters:User0_clk_enable {true} parameters:User0_clk_freq {350.0} parameters:User0_clk_src_select {1} parameters:User1_clk_enable {true} parameters:User1_clk_freq {175.0} parameters:User1_clk_src_select {1} parameters:f2s_SMMU {true} parameters:f2s_address_width {32} parameters:f2sdram_address_width {32}  } -vlnv altera.com:ip:intel_agilex_5_soc:14.2.0 agilex_5_soc
vds::create_cell -vlnv altera.com:ip:emif_io96b_ecc_hps:1.0 emif_io96b_hps
vds::set_properties {emif_0_lpddr4|CTRL_ECC_INLINE_EN true emif_0_lpddr4|CTRL_PLACEMENT_EN false emif_0_lpddr4|CTRL_SCRAMBLER_EN true emif_0_lpddr4|EMIF_INST_NAME emif_0_lpddr4 emif_0_lpddr4|EX_DESIGN_USER_PLL_OUTPUT_FREQ_MHZ 275.0 emif_0_lpddr4|IS_HPS true emif_0_lpddr4|MEM_CA_VREF 13 emif_0_lpddr4|MEM_CHANNEL_DATA_DQ_WIDTH 32 emif_0_lpddr4|MEM_CL_CYC 24 emif_0_lpddr4|MEM_CWL_CYC 22 emif_0_lpddr4|MEM_DIE_DENSITY_GBITS 8 emif_0_lpddr4|MEM_DQ_VREF 20 emif_0_lpddr4|MEM_MINNUMREFSREQ 8192.0 emif_0_lpddr4|MEM_NUM_CHANNELS 1 emif_0_lpddr4|MEM_ODT_CA_X_CA_COMM 3 emif_0_lpddr4|MEM_ODT_CA_X_CA_ENABLE true emif_0_lpddr4|MEM_ODT_CA_X_CK_ENABLE true emif_0_lpddr4|MEM_ODT_CA_X_CS_ENABLE true emif_0_lpddr4|MEM_ODT_DQ_X_IDLE off emif_0_lpddr4|MEM_ODT_DQ_X_RON 6 emif_0_lpddr4|MEM_ODT_DQ_X_TGT_WR 5 emif_0_lpddr4|MEM_OPERATING_FREQ_MHZ 1333.333 emif_0_lpddr4|MEM_OPERATING_FREQ_MHZ_AUTOSET_EN false emif_0_lpddr4|MEM_PER_BANK_REF_EN 1 emif_0_lpddr4|MEM_TCCD_NS 6.0 emif_0_lpddr4|MEM_TCKCKEH_NS 2.25 emif_0_lpddr4|MEM_TCKCKEL_NS 5.0 emif_0_lpddr4|MEM_TCKEHCMD_NS 7.5 emif_0_lpddr4|MEM_TCKELCK_NS 5.0 emif_0_lpddr4|MEM_TCKELCMD_NS 5.0 emif_0_lpddr4|MEM_TCKE_NS 7.5 emif_0_lpddr4|MEM_TCMDCKE_NS 2.25 emif_0_lpddr4|MEM_TCSCKEH_NS 1.75 emif_0_lpddr4|MEM_TCSCKE_NS 1.75 emif_0_lpddr4|MEM_TDQSCK_MAX_NS 3.5 emif_0_lpddr4|MEM_TDQSCK_MIN_NS 1.5 emif_0_lpddr4|MEM_TESCKE_NS 2.25 emif_0_lpddr4|MEM_TFAW_NS 40.0 emif_0_lpddr4|MEM_TMRD_NS 14.0 emif_0_lpddr4|MEM_TMRR_NS 6.0 emif_0_lpddr4|MEM_TMRWCKEL_NS 14.0 emif_0_lpddr4|MEM_TMRW_NS 10.0 emif_0_lpddr4|MEM_TPPD_CYC 4.0 emif_0_lpddr4|MEM_TRAS_NS 42.0 emif_0_lpddr4|MEM_TRCD_NS 18.0 emif_0_lpddr4|MEM_TRC_NS 63.0 emif_0_lpddr4|MEM_TREFI_NS 3904.0 emif_0_lpddr4|MEM_TREFW_NS 3.2E7 emif_0_lpddr4|MEM_TRFCAB_NS 280.0 emif_0_lpddr4|MEM_TRFCPB_NS 140.0 emif_0_lpddr4|MEM_TRPAB_NS 21.0 emif_0_lpddr4|MEM_TRPPB_NS 18.0 emif_0_lpddr4|MEM_TRRD_NS 10.0 emif_0_lpddr4|MEM_TRTP_NS 7.5 emif_0_lpddr4|MEM_TSR_NS 15.0 emif_0_lpddr4|MEM_TWR_NS 18.0 emif_0_lpddr4|MEM_TWTR_NS 10.0 emif_0_lpddr4|MEM_TXP_NS 7.5 emif_0_lpddr4|MEM_TXSR_NS 287.5 emif_0_lpddr4|MEM_TZQCAL_NS 1000.0 emif_0_lpddr4|MEM_TZQCKE_NS 2.25 emif_0_lpddr4|MEM_TZQLAT_NS 30.0 emif_0_lpddr4|MEM_VREF_CA_X_CA_VALUE 27.2 emif_0_lpddr4|MEM_VREF_DQ_X_VALUE 18.0 emif_0_lpddr4|MEM_WLS 1.0 emif_0_lpddr4|PHY_AC_TX_EQUALIZATION OFF emif_0_lpddr4|PHY_CK_TX_EQUALIZATION OFF emif_0_lpddr4|PHY_CS_TX_EQUALIZATION OFF emif_0_lpddr4|PHY_DQ_TX_EQUALIZATION OFF emif_0_lpddr4|PHY_MAINBAND_ACCESS_MODE HARD_PATH emif_0_lpddr4|PHY_REFCLK_ADVANCED_SELECT_EN true emif_0_lpddr4|PHY_REFCLK_FREQ_MHZ 166.6666 emif_0_lpddr4|PHY_REFCLK_FREQ_MHZ_AUTOSET_EN false emif_0_lpddr4|PHY_SIDEBAND_ACCESS_MODE HARD_PATH emif_0_lpddr4|PHY_SWIZZLE_MAP {BYTE_SWIZZLE_CH0=3 2 X X X X 1 0;PIN_SWIZZLE_CH0_DQS0=1 0 3 2 4 7 6 5;PIN_SWIZZLE_CH0_DQS1=9 15 14 13 8 11 10 12;PIN_SWIZZLE_CH0_DQS2=19 18 20 21 16 23 22 17;PIN_SWIZZLE_CH0_DQS3=26 27 24 25 30 31 28 29;} emif_0_lpddr4|PHY_TERM_X_AC_OUTPUT_IO_STD_TYPE LVSTL emif_0_lpddr4|PHY_TERM_X_AC_SLEW_RATE FASTEST emif_0_lpddr4|PHY_TERM_X_CK_OUTPUT_IO_STD_TYPE DF_LVSTL emif_0_lpddr4|PHY_TERM_X_CK_SLEW_RATE FASTEST emif_0_lpddr4|PHY_TERM_X_CS_OUTPUT_IO_STD_TYPE LVSTL emif_0_lpddr4|PHY_TERM_X_CS_SLEW_RATE FASTEST emif_0_lpddr4|PHY_TERM_X_DQS_IO_STD_TYPE DF_LVSTL emif_0_lpddr4|PHY_TERM_X_DQ_IO_STD_TYPE LVSTL emif_0_lpddr4|PHY_TERM_X_DQ_SLEW_RATE FASTEST emif_0_lpddr4|PHY_TERM_X_DQ_VREF 17.5 emif_0_lpddr4|PHY_TERM_X_GPIO_IO_STD_TYPE LVCMOS emif_0_lpddr4|PHY_TERM_X_REFCLK_IO_STD_TYPE TRUE_DIFF emif_0_lpddr4|PHY_TERM_X_R_S_AC_OUTPUT_OHM SERIES_40_OHM_CAL emif_0_lpddr4|PHY_TERM_X_R_S_CK_OUTPUT_OHM SERIES_40_OHM_CAL emif_0_lpddr4|PHY_TERM_X_R_S_CS_OUTPUT_OHM SERIES_40_OHM_CAL emif_0_lpddr4|PHY_TERM_X_R_S_DQ_OUTPUT_OHM SERIES_40_OHM_CAL emif_0_lpddr4|PHY_TERM_X_R_T_DQ_INPUT_OHM RT_50_OHM_CAL emif_0_lpddr4|PHY_TERM_X_R_T_GPIO_INPUT_OHM RT_OFF emif_0_lpddr4|PHY_TERM_X_R_T_REFCLK_INPUT_OHM RT_DIFF parameters:EMIF_PROTOCOL LPDDR4 parameters:EMIF_TOPOLOGY 1x32 refclk_bridge|CONNECTIONS {{refclk_in\ \ \ \ \ \ \ \ refclk_in_gpio} {refclk_out_gpio\ \ refclk_out}} refclk_bridge|INTERFACES {{refclk_in\ \ \ \ \ \ \ \ clock\ \ \ \ sink} {refclk_out\ \ \ \ \ \ \ clock\ \ \ \ source} {refclk_in_gpio\ \ \ conduit\ \ end} {refclk_out_gpio\ \ conduit\ \ start}} refclk_bridge|PORTS {{refclk_in\ \ \ \ \ \ \ \ refclk_in\ \ \ \ \ \ \ \ \ clk\ \ \ \ \ \ input\ \ \ \ 1} {refclk_out\ \ \ \ \ \ \ refclk_out\ \ \ \ \ \ \ \ clk\ \ \ \ \ \ output\ \ \ 1} {refclk_in_gpio\ \ \ refclk_in_gpio\ \ \ \ export\ \ \ output\ \ \ 1} {refclk_out_gpio\ \ refclk_out_gpio\ \ \ export\ \ \ input\ \ \ \ 1}} refclk_gpio|PIN_TYPE_GUI Input refclk_gpio|SIZE 1} [vds::get_cells emif_io96b_hps]
vds::connect_interface_net -dest emif_io96b_hps|io96b0_to_hps -src agilex_5_soc|io96b0_to_hps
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
vds::export_interface_pin emif_io96b_hps|mem_0 emif_bank3a_hps_mem_0
vds::export_interface_pin emif_io96b_hps|mem_ck_0 emif_bank3a_hps_mem_ck_0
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
vds::export_pin emif_io96b_hps|oct_0 emif_bank3a_hps_oct_0
vds::export_pin emif_io96b_hps|ref_clk emif_bank3a_hps_ref_clk
vds::export_pin emif_io96b_hps|mem_reset_n emif_bank3a_hps_mem_reset_n

vds::validate_system
vds::save_system no_pins_hps

post_message "Script completed successfully."
