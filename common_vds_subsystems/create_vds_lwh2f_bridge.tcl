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

vds::create_system lwh2f_bridge -force
vds::create_cell -properties { parameters:DEFAULT_BRESP {3} parameters:DEFAULT_RDATA {4207856382} parameters:DEFAULT_RRESP {3} parameters:USE_ANY_VALID_COND {0} parameters:USE_ANY_VALID_IRQ {0} parameters:USE_ANY_VALID_RESET {0} parameters:USE_ARVALID_COND {0} parameters:USE_ARVALID_IRQ {0} parameters:USE_ARVALID_RESET {0} parameters:USE_AWVALID_COND {0} parameters:USE_AWVALID_IRQ {0} parameters:USE_AWVALID_RESET {0} parameters:USE_WVALID_COND {0} parameters:USE_WVALID_IRQ {0} parameters:USE_WVALID_RESET {0}  } -vlnv :ip:default_subordinate:1.0 def_sub
vds::create_cell -properties { parameters:GPIN_CONSTANT {843601740}  } -vlnv :ip:hps_gp_in_constant:1.0 gp_in_const
vds::create_cell -vlnv :ip:hps_gp_splitter:1.0 hps_gp_split
vds::create_cell -properties { parameters:idWidth {4} parameters:interfaceType {1} parameters:memorySize {2048}  } -vlnv altera.com:ip:intel_onchip_memory:2.0.0 ocram_2k_0
vds::create_cell -properties { parameters:idWidth {4} parameters:interfaceType {1} parameters:memorySize {2048}  } -vlnv altera.com:ip:intel_onchip_memory:2.0.0 ocram_2k_1
vds::create_cell -properties { parameters:id {843601740}  } -vlnv altera.com:ip:altera_avalon_sysid_qsys:20.0.0 sysid
vds::export_interface_pin def_sub|default_sub def_sub_default_sub
vds::export_interface_pin hps_gp_split|hps_gp hps_gp_split_hps_gp
vds::export_interface_pin ocram_2k_0|axi_s1 ocram_2k_0_axi_s1
vds::export_interface_pin ocram_2k_1|axi_s1 ocram_2k_1_axi_s1
vds::export_interface_pin sysid|control_slave sysid_control_slave
vds::export_pin def_sub|clock def_sub_clock
vds::export_pin def_sub|reset def_sub_reset
vds::connect_net -src gp_in_const|hps_gp_in -dest hps_gp_split|hps_gp_in
vds::export_pin ocram_2k_0|clk1 ocram_2k_0_clk1
vds::export_pin ocram_2k_0|reset1 ocram_2k_0_reset1
vds::export_pin ocram_2k_1|clk1 ocram_2k_1_clk1
vds::export_pin ocram_2k_1|reset1 ocram_2k_1_reset1
vds::export_pin sysid|clk sysid_clk
vds::export_pin sysid|reset sysid_reset

vds::validate_system
vds::save_system lwh2f_bridge

post_message "Script completed successfully."
