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

vds::create_system no_pins_vds_top -force
vds::create_cell -vlnv altera.com:ip:clock_tie_low:1.0.0 clock_tie_low
vds::create_cell -vlnv altera.com:ip:clock_tie_low:1.0.0 clock_tie_low_001
vds::create_cell -vlnv altera.com:ip:clock_tie_low:1.0.0 clock_tie_low_002
vds::create_cell -vlnv altera.com:ip:clock_tie_low:1.0.0 clock_tie_low_003
vds::create_cell -vlnv altera.com:ip:altera_s10_configuration_clock:19.1.7 config_clk_250m
vds::create_cell -properties { parameters:NUM_RESET_INPUTS {2} parameters:OUTPUT_RESET_SYNC_EDGES {none}  } -vlnv altera.com:ip:altera_reset_controller:19.2.5 rst_controller
vds::create_cell -properties { parameters:NUM_RESET_INPUTS {2}  } -vlnv altera.com:ip:altera_reset_controller:19.2.5 rst_controller_001
vds::create_cell -properties { parameters:NUM_RESET_INPUTS {2} parameters:OUTPUT_RESET_SYNC_EDGES {none}  } -vlnv altera.com:ip:altera_reset_controller:19.2.5 rst_controller_002
vds::create_cell -properties { parameters:NUM_RESET_INPUTS {2} parameters:OUTPUT_RESET_SYNC_EDGES {none}  } -vlnv altera.com:ip:altera_reset_controller:19.2.5 rst_controller_003
vds::create_cell -properties { parameters:NUM_RESET_INPUTS {2} parameters:OUTPUT_RESET_SYNC_EDGES {none}  } -vlnv altera.com:ip:altera_reset_controller:19.2.5 rst_controller_004
vds::create_cell -properties { parameters:outputType {Reset Interface}  } -vlnv altera.com:ip:intel_user_rst_clkgate:1.0.1 usermode_entry
vds::create_cell f2sdram_bridge -type system -ref f2sdram_bridge
vds::create_cell no_periph -type system -ref no_periph
vds::create_cell no_pins_hps -type system -ref no_pins_hps
vds::connect_interface_net -dest f2sdram_bridge|def_sub_default_sub -src no_pins_hps|agilex_5_soc_lwhps2fpga
vds::assign_base_address -connection no_pins_hps.agilex_5_soc_lwhps2fpga/f2sdram_bridge.def_sub_default_sub 0x0000
vds::set_default_connection true [vds::get_interface_pins f2sdram_bridge|def_sub_default_sub]
vds::connect_interface_net -dest no_pins_hps|agilex_5_soc_f2sdram -src f2sdram_bridge|f2sdram_adapt_256b_axi4_man
vds::assign_base_address -connection f2sdram_bridge.f2sdram_adapt_256b_axi4_man/no_pins_hps.agilex_5_soc_f2sdram 0x0000
vds::connect_interface_net -dest no_pins_hps|agilex_5_soc_hps_gp -src f2sdram_bridge|hps_gp_split_hps_gp
vds::connect_interface_net -dest f2sdram_bridge|limiter_removal_256b_s0 -src f2sdram_bridge|msgdma_256b_mm_read
vds::assign_base_address -connection f2sdram_bridge.msgdma_256b_mm_read/f2sdram_bridge.limiter_removal_256b_s0 0x0000
vds::connect_interface_net -dest f2sdram_bridge|limiter_removal_256b_s1 -src f2sdram_bridge|msgdma_256b_mm_write
vds::assign_base_address -connection f2sdram_bridge.msgdma_256b_mm_write/f2sdram_bridge.limiter_removal_256b_s1 0x0000
vds::connect_interface_net -dest f2sdram_bridge|msgdma_256b_csr -src no_pins_hps|agilex_5_soc_lwhps2fpga
vds::assign_base_address -connection no_pins_hps.agilex_5_soc_lwhps2fpga/f2sdram_bridge.msgdma_256b_csr 0x1000
vds::connect_interface_net -dest f2sdram_bridge|msgdma_256b_csr_irq -src no_pins_hps|agilex_5_soc_fpga2hps_interrupt_irq0
vds::set_interrupt_irq -connection no_pins_hps.agilex_5_soc_fpga2hps_interrupt_irq0/f2sdram_bridge.msgdma_256b_csr_irq 0
vds::connect_interface_net -dest f2sdram_bridge|msgdma_256b_descriptor_slave -src no_pins_hps|agilex_5_soc_lwhps2fpga
vds::assign_base_address -connection no_pins_hps.agilex_5_soc_lwhps2fpga/f2sdram_bridge.msgdma_256b_descriptor_slave 0x2000
vds::connect_interface_net -dest f2sdram_bridge|ocram_32k_s1 -src f2sdram_bridge|msgdma_256b_mm_read
vds::assign_base_address -connection f2sdram_bridge.msgdma_256b_mm_read/f2sdram_bridge.ocram_32k_s1 0x0000000100000000
vds::connect_interface_net -dest f2sdram_bridge|ocram_32k_s1 -src f2sdram_bridge|msgdma_256b_mm_write
vds::assign_base_address -connection f2sdram_bridge.msgdma_256b_mm_write/f2sdram_bridge.ocram_32k_s1 0x0000000100000000
vds::connect_interface_net -dest f2sdram_bridge|ocram_32k_s1 -src no_pins_hps|agilex_5_soc_lwhps2fpga
vds::assign_base_address -connection no_pins_hps.agilex_5_soc_lwhps2fpga/f2sdram_bridge.ocram_32k_s1 0x8000
vds::connect_interface_net -dest f2sdram_bridge|sysid_control_slave -src no_pins_hps|agilex_5_soc_lwhps2fpga
vds::assign_base_address -connection no_pins_hps.agilex_5_soc_lwhps2fpga/f2sdram_bridge.sysid_control_slave 0x0000
vds::connect_interface_net -dest no_pins_hps|agilex_5_soc_fpga2hps -src no_periph|f2h_term_ace5lite_manager
vds::assign_base_address -connection no_periph.f2h_term_ace5lite_manager/no_pins_hps.agilex_5_soc_fpga2hps 0x0000
vds::export_interface_pin no_pins_hps|agilex_5_soc_emac0 emac0
vds::export_interface_pin no_pins_hps|emif_bank3a_hps_mem_0 emif_bank3a_hps_mem_0
vds::export_interface_pin no_pins_hps|emif_bank3a_hps_mem_ck_0 emif_bank3a_hps_mem_ck_0
vds::export_interface_pin no_pins_hps|agilex_5_soc_fpga2hps_interrupt_irq1 fpga2hps_interrupt_irq1
vds::export_interface_pin no_pins_hps|agilex_5_soc_hps2fpga hps2fpga
vds::export_interface_pin no_pins_hps|agilex_5_soc_hps_io hps_io
vds::export_interface_pin no_pins_hps|agilex_5_soc_i2c0 i2c0
vds::export_interface_pin no_pins_hps|agilex_5_soc_spim0 spim0
vds::export_interface_pin no_pins_hps|agilex_5_soc_uart1 uart1
vds::connect_net -src config_clk_250m|clkout -dest no_pins_hps|agilex_5_soc_f2sdram_axi_clock
vds::connect_net -src config_clk_250m|clkout -dest no_pins_hps|agilex_5_soc_fpga2hps_clock
vds::connect_net -src config_clk_250m|clkout -dest no_pins_hps|agilex_5_soc_lwhps2fpga_axi_clock
vds::connect_net -src config_clk_250m|clkout -dest rst_controller_001|clk
vds::connect_net -src config_clk_250m|clkout -dest f2sdram_bridge|clock_br_in_clk
vds::connect_net -src config_clk_250m|clkout -dest no_periph|f2h_term_clock
vds::connect_net -src config_clk_250m|clkout -dest no_periph|f2sdram_term_clock
vds::export_pin no_pins_hps|agilex_5_soc_emac_ptp_clk emac_ptp_clk
vds::export_pin no_pins_hps|agilex_5_soc_emac_timestamp_clk emac_timestamp_clk
vds::export_pin no_pins_hps|agilex_5_soc_emac_timestamp_data emac_timestamp_data
vds::export_pin no_pins_hps|emif_bank3a_hps_oct_0 emif_bank3a_hps_oct_0
vds::export_pin no_pins_hps|emif_bank3a_hps_ref_clk emif_bank3a_hps_ref_clk
vds::export_pin no_pins_hps|agilex_5_soc_hps2fpga_axi_clock hps2fpga_axi_clock
vds::export_pin no_pins_hps|agilex_5_soc_hps2fpga_axi_reset hps2fpga_axi_reset
vds::export_pin no_pins_hps|agilex_5_soc_i2c0_scl_i i2c0_scl_i
vds::export_pin no_pins_hps|agilex_5_soc_emac0_app_rst emac0_app_rst
vds::connect_net -src no_pins_hps|agilex_5_soc_h2f_reset -dest rst_controller|reset_in0
vds::connect_net -src no_pins_hps|agilex_5_soc_h2f_reset -dest rst_controller_001|reset_in0
vds::connect_net -src no_pins_hps|agilex_5_soc_h2f_reset -dest rst_controller_002|reset_in0
vds::connect_net -src no_pins_hps|agilex_5_soc_h2f_reset -dest rst_controller_003|reset_in0
vds::connect_net -src no_pins_hps|agilex_5_soc_h2f_reset -dest rst_controller_004|reset_in0
vds::export_pin no_pins_hps|agilex_5_soc_h2f_user0_clk h2f_user0_clk
vds::export_pin no_pins_hps|agilex_5_soc_h2f_user1_clk h2f_user1_clk
vds::export_pin no_pins_hps|agilex_5_soc_i2c0_scl_oe i2c0_scl_oe
vds::export_pin no_pins_hps|agilex_5_soc_spim0_sclk_out spim0_sclk_out
vds::export_pin no_pins_hps|emif_bank3a_hps_mem_reset_n emif_bank3a_hps_mem_reset_n
vds::connect_net -src rst_controller|reset_out -dest f2sdram_bridge|reset_br_in_reset
vds::connect_net -src rst_controller_001|reset_out -dest no_periph|f2h_term_reset
vds::connect_net -src rst_controller_001|reset_out -dest no_periph|f2sdram_term_reset
vds::connect_net -src rst_controller_002|reset_out -dest no_pins_hps|agilex_5_soc_f2sdram_axi_reset
vds::connect_net -src rst_controller_003|reset_out -dest no_pins_hps|agilex_5_soc_fpga2hps_reset
vds::connect_net -src rst_controller_004|reset_out -dest no_pins_hps|agilex_5_soc_lwhps2fpga_axi_reset
vds::connect_net -src usermode_entry|ninit_done -dest rst_controller|reset_in1
vds::connect_net -src usermode_entry|ninit_done -dest rst_controller_001|reset_in1
vds::connect_net -src usermode_entry|ninit_done -dest rst_controller_002|reset_in1
vds::connect_net -src usermode_entry|ninit_done -dest rst_controller_003|reset_in1
vds::connect_net -src usermode_entry|ninit_done -dest rst_controller_004|reset_in1
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } f2sdram_bridge.f2sdram_adapt_256b_axi4_man
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 4 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } f2sdram_bridge.msgdma_256b_mm_read
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } no_periph.f2h_term_ace5lite_manager

vds::validate_system
vds::save_system no_pins_vds_top

post_message "Script completed successfully."
