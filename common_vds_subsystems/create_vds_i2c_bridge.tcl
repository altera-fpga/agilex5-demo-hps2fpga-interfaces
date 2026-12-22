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

vds::create_system i2c_bridge -force
vds::create_cell -properties { parameters:EXPLICIT_CLOCK_RATE {250000000}  } -vlnv altera.com:ip:altera_clock_bridge:19.2.0 clk_250m
vds::create_cell -properties { parameters:GPIN_CONSTANT {1112359241}  } -vlnv :ip:hps_gp_in_constant:1.0 gp_in_const
vds::create_cell -vlnv :ip:hps_gp_splitter:1.0 hps_gp_split
vds::create_cell -properties { parameters:BYTE_ADDRESSING {4}  } -vlnv altera.com:ip:altera_i2cslave_to_avlmm_bridge:19.1.6 iamb
vds::create_cell -vlnv altera.com:ip:intel_onchip_memory:2.0.0 ocram_4k
vds::create_cell -properties { parameters:SYNCHRONOUS_EDGES {none}  } -vlnv altera.com:ip:altera_reset_bridge:19.2.0 reset_br
vds::create_cell -vlnv :ip:conduit_xlate_i2c:1.0 xlate_i2c
vds::connect_interface_net -dest ocram_4k|s1 -src iamb|avalon_master
vds::assign_base_address -connection iamb.avalon_master/ocram_4k.s1 0x0000
vds::connect_interface_net -dest xlate_i2c|i2cmaster_to_avmm_bridge_io -src iamb|conduit_end
vds::export_interface_pin hps_gp_split|hps_gp hps_gp_split_hps_gp
vds::export_interface_pin xlate_i2c|hps_i2c0 xlate_i2c_hps_i2c0
vds::connect_net -src clk_250m|out_clk -dest ocram_4k|clk1
vds::connect_net -src clk_250m|out_clk -dest iamb|clock
vds::export_pin clk_250m|in_clk clk_250m_in_clk
vds::connect_net -src gp_in_const|hps_gp_in -dest hps_gp_split|hps_gp_in
vds::export_pin hps_gp_split|hps_gp_out hps_gp_split_hps_gp_out
vds::connect_net -src reset_br|out_reset -dest iamb|reset
vds::connect_net -src reset_br|out_reset -dest ocram_4k|reset1
vds::export_pin reset_br|in_reset reset_br_in_reset
vds::export_pin xlate_i2c|hps_i2c0_scl_in xlate_i2c_hps_i2c0_scl_in
vds::export_pin xlate_i2c|hps_i2c0_clk xlate_i2c_hps_i2c0_clk
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } iamb.avalon_master

vds::validate_system
vds::save_system i2c_bridge

post_message "Script completed successfully."
