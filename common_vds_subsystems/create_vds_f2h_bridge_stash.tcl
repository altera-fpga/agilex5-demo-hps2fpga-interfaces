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

vds::create_system f2h_bridge_stash -force
vds::create_cell -vlnv altera.com:ip:altera_clock_bridge:19.2.0 clock_br
vds::create_cell -properties { parameters:DEFAULT_BRESP {3} parameters:DEFAULT_RDATA {4207856382} parameters:DEFAULT_RRESP {3} parameters:USE_ANY_VALID_COND {0} parameters:USE_ANY_VALID_IRQ {0} parameters:USE_ANY_VALID_RESET {0} parameters:USE_ARVALID_COND {0} parameters:USE_ARVALID_IRQ {0} parameters:USE_ARVALID_RESET {0} parameters:USE_AWVALID_COND {0} parameters:USE_AWVALID_IRQ {0} parameters:USE_AWVALID_RESET {0} parameters:USE_WVALID_COND {0} parameters:USE_WVALID_IRQ {0} parameters:USE_WVALID_RESET {0}  } -vlnv :ip:default_subordinate:1.0 def_sub
vds::create_cell -vlnv :ip:f2h_adapter_256_stash:1.0 f2h_adapt_256b_stash
vds::create_cell -properties { parameters:GPIN_CONSTANT {1397240390}  } -vlnv :ip:hps_gp_in_constant:1.0 gp_in_const
vds::create_cell -vlnv :ip:hps_gp_splitter:1.0 hps_gp_split
vds::create_cell -vlnv :ip:msgdma2axi4_256:1.0 limiter_removal_256b
vds::create_cell -properties { parameters:BURST_ENABLE {1} parameters:DATA_FIFO_DEPTH {2048} parameters:DATA_WIDTH {256} parameters:ENHANCED_FEATURES {1} parameters:FIX_ADDRESS_WIDTH {64} parameters:MAX_BYTE {1048576} parameters:TRANSFER_TYPE {Full Word Accesses Only} parameters:USE_FIX_ADDRESS_WIDTH {1}  } -vlnv altera.com:ip:altera_msgdma:19.3.4 msgdma_256b
vds::create_cell -properties { parameters:dataWidth {256} parameters:memorySize {32768}  } -vlnv altera.com:ip:intel_onchip_memory:2.0.0 ocram_32k
vds::create_cell -properties { parameters:SYNCHRONOUS_EDGES {none}  } -vlnv altera.com:ip:altera_reset_bridge:19.2.0 reset_br
vds::create_cell -properties { parameters:id {1397240390}  } -vlnv altera.com:ip:altera_avalon_sysid_qsys:20.0.0 sysid
vds::connect_interface_net -dest f2h_adapt_256b_stash|axi4_subordinate -src limiter_removal_256b|m0
vds::assign_base_address -connection limiter_removal_256b.m0/f2h_adapt_256b_stash.axi4_subordinate 0x0000
vds::export_interface_pin def_sub|default_sub def_sub_default_sub
vds::export_interface_pin f2h_adapt_256b_stash|ace5lite_manager f2h_adapt_256b_stash_ace5lite_manager
vds::export_interface_pin hps_gp_split|hps_gp hps_gp_split_hps_gp
vds::export_interface_pin limiter_removal_256b|s0 limiter_removal_256b_s0
vds::export_interface_pin limiter_removal_256b|s1 limiter_removal_256b_s1
vds::export_interface_pin msgdma_256b|csr msgdma_256b_csr
vds::export_interface_pin msgdma_256b|csr_irq msgdma_256b_csr_irq
vds::export_interface_pin msgdma_256b|descriptor_slave msgdma_256b_descriptor_slave
vds::export_interface_pin msgdma_256b|mm_read msgdma_256b_mm_read
vds::export_interface_pin msgdma_256b|mm_write msgdma_256b_mm_write
vds::export_interface_pin ocram_32k|s1 ocram_32k_s1
vds::export_interface_pin sysid|control_slave sysid_control_slave
vds::connect_net -src clock_br|out_clk -dest sysid|clk
vds::connect_net -src clock_br|out_clk -dest ocram_32k|clk1
vds::connect_net -src clock_br|out_clk -dest def_sub|clock
vds::connect_net -src clock_br|out_clk -dest f2h_adapt_256b_stash|clock
vds::connect_net -src clock_br|out_clk -dest limiter_removal_256b|clock
vds::connect_net -src clock_br|out_clk -dest msgdma_256b|clock
vds::export_pin clock_br|in_clk clock_br_in_clk
vds::connect_net -src gp_in_const|hps_gp_in -dest hps_gp_split|hps_gp_in
vds::export_pin hps_gp_split|hps_gp_out hps_gp_split_hps_gp_out
vds::connect_net -src reset_br|out_reset -dest def_sub|reset
vds::connect_net -src reset_br|out_reset -dest f2h_adapt_256b_stash|reset
vds::connect_net -src reset_br|out_reset -dest limiter_removal_256b|reset
vds::connect_net -src reset_br|out_reset -dest sysid|reset
vds::connect_net -src reset_br|out_reset -dest ocram_32k|reset1
vds::connect_net -src reset_br|out_reset -dest msgdma_256b|reset_n
vds::export_pin reset_br|in_reset reset_br_in_reset
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } limiter_removal_256b.m0

vds::validate_system
vds::save_system f2h_bridge_stash

post_message "Script completed successfully."
