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

vds::create_system h2f_user_clk -force
vds::create_cell -vlnv altera.com:ip:altera_clock_bridge:19.2.0 clk_br_0
vds::create_cell -vlnv altera.com:ip:altera_clock_bridge:19.2.0 clk_br_1
vds::create_cell -properties { parameters:GPIN_CONSTANT {1263289173}  } -vlnv :ip:hps_gp_in_constant:1.0 gp_in_const
vds::create_cell -vlnv :ip:hps_gp_in_counter:1.0 gp_in_count_0
vds::create_cell -vlnv :ip:hps_gp_in_counter:1.0 gp_in_count_1
vds::create_cell -vlnv :ip:hps_gp_in_mux:1.0 gp_in_mux_0
vds::create_cell -vlnv :ip:hps_gp_in_mux:1.0 gp_in_mux_1
vds::create_cell -vlnv :ip:hps_gp_out_mux_sel:1.0 gp_out_mux_sel
vds::create_cell -vlnv :ip:hps_gp_splitter:1.0 hps_gp_split
vds::export_interface_pin hps_gp_split|hps_gp hps_gp_split_hps_gp
vds::connect_net -src clk_br_0|out_clk -dest gp_in_count_0|clock
vds::export_pin clk_br_0|in_clk clk_br_0_in_clk
vds::connect_net -src clk_br_1|out_clk -dest gp_in_count_1|clock
vds::export_pin clk_br_1|in_clk clk_br_1_in_clk
vds::connect_net -src gp_in_const|hps_gp_in -dest gp_in_mux_0|hps_gp_in_0
vds::connect_net -src gp_in_count_0|hps_gp_in -dest gp_in_mux_1|hps_gp_in_1
vds::connect_net -src gp_in_count_1|hps_gp_in -dest gp_in_mux_1|hps_gp_in_0
vds::connect_net -src gp_in_mux_0|hps_gp_in -dest hps_gp_split|hps_gp_in
vds::connect_net -src gp_in_mux_1|hps_gp_in -dest gp_in_mux_0|hps_gp_in_1
vds::connect_net -src gp_out_mux_sel|mux_sel_0 -dest gp_in_mux_0|mux_sel
vds::connect_net -src gp_out_mux_sel|mux_sel_1 -dest gp_in_mux_1|mux_sel
vds::connect_net -src gp_out_mux_sel|reset_out -dest gp_in_count_0|reset
vds::connect_net -src gp_out_mux_sel|reset_out -dest gp_in_count_1|reset
vds::connect_net -src hps_gp_split|hps_gp_out -dest gp_out_mux_sel|hps_gp_out

vds::validate_system
vds::save_system h2f_user_clk

post_message "Script completed successfully."
