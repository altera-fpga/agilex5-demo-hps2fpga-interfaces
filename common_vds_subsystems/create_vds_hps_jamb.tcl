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

vds::create_system hps_jamb -force
vds::create_cell -vlnv altera.com:ip:altera_clock_bridge:19.2.0 clock_bridge
vds::create_cell -vlnv :ip:f2sdram_adapter_64:1.0 f2sdram_adapt_64
vds::create_cell -vlnv altera.com:ip:altera_jtag_avalon_master:19.1 f2sdram_jamb
vds::create_cell -properties { parameters:GPIN_CONSTANT {1112359242}  } -vlnv :ip:hps_gp_in_constant:1.0 hps_gp_in_const
vds::create_cell -vlnv :ip:hps_gp_splitter:1.0 hps_gp_split
vds::create_cell -properties { parameters:SYNCHRONOUS_EDGES {none}  } -vlnv altera.com:ip:altera_reset_bridge:19.2.0 reset_bridge
vds::connect_interface_net -dest f2sdram_adapt_64|axi4_sub -src f2sdram_jamb|master
vds::assign_base_address -connection f2sdram_jamb.master/f2sdram_adapt_64.axi4_sub 0x0000
vds::export_interface_pin f2sdram_adapt_64|axi4_man f2sdram_adapt_64_axi4_man
vds::export_interface_pin hps_gp_split|hps_gp hps_gp_split_hps_gp
vds::connect_net -src clock_bridge|out_clk -dest f2sdram_jamb|clk
vds::connect_net -src clock_bridge|out_clk -dest f2sdram_adapt_64|clock
vds::export_pin clock_bridge|in_clk clock_bridge_in_clk
vds::export_pin f2sdram_jamb|master_reset f2sdram_jamb_master_reset
vds::connect_net -src hps_gp_in_const|hps_gp_in -dest hps_gp_split|hps_gp_in
vds::export_pin hps_gp_split|hps_gp_out hps_gp_split_hps_gp_out
vds::connect_net -src reset_bridge|out_reset -dest f2sdram_jamb|clk_reset
vds::connect_net -src reset_bridge|out_reset -dest f2sdram_adapt_64|reset
vds::export_pin reset_bridge|in_reset reset_bridge_in_reset
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } f2sdram_jamb.master

vds::validate_system
vds::save_system hps_jamb

post_message "Script completed successfully."
