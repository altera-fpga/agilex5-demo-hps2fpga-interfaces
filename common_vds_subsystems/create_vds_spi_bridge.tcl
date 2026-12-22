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

vds::create_system spi_bridge -force
vds::create_cell -properties { parameters:EXPLICIT_CLOCK_RATE {250000000}  } -vlnv altera.com:ip:altera_clock_bridge:19.2.0 clock_250m
vds::create_cell -properties { parameters:GPIN_CONSTANT {1112359251}  } -vlnv :ip:hps_gp_in_constant:1.0 gp_in_const
vds::create_cell -vlnv :ip:hps_gp_splitter:1.0 hps_gp_split
vds::create_cell -vlnv altera.com:ip:intel_onchip_memory:2.0.0 ocram_4k
vds::create_cell -properties { parameters:SYNCHRONOUS_EDGES {none}  } -vlnv altera.com:ip:altera_reset_bridge:19.2.0 reset_br
vds::create_cell -vlnv altera.com:ip:spi_slave_to_avalon_mm_master_bridge:20.0.1 samb
vds::create_cell -vlnv :ip:conduit_xlate_spi:1.0 xlate_spi
vds::connect_interface_net -dest ocram_4k|s1 -src samb|avalon_master
vds::assign_base_address -connection samb.avalon_master/ocram_4k.s1 0x0000
vds::connect_interface_net -dest xlate_spi|spi_slave_to_avmm_bridge_io -src samb|export_0
vds::export_interface_pin hps_gp_split|hps_gp hps_gp_split_hps_gp
vds::export_interface_pin xlate_spi|hps_spim0 xlate_spi_hps_spim0
vds::connect_net -src clock_250m|out_clk -dest samb|clk
vds::connect_net -src clock_250m|out_clk -dest ocram_4k|clk1
vds::export_pin clock_250m|in_clk clock_250m_in_clk
vds::connect_net -src gp_in_const|hps_gp_in -dest hps_gp_split|hps_gp_in
vds::export_pin hps_gp_split|hps_gp_out hps_gp_split_hps_gp_out
vds::connect_net -src reset_br|out_reset -dest ocram_4k|reset1
vds::connect_net -src reset_br|out_reset -dest samb|reset_n
vds::export_pin reset_br|in_reset reset_br_in_reset
vds::export_pin xlate_spi|hps_spim0_sclk_out xlate_spi_hps_spim0_sclk_out
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } samb.avalon_master

vds::validate_system
vds::save_system spi_bridge

post_message "Script completed successfully."
