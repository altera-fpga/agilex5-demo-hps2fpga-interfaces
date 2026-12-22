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

vds::create_system hps_gp -force
vds::create_cell -properties { parameters:GPIN_CONSTANT {1330204743}  } -vlnv :ip:hps_gp_in_constant:1.0 gp_in_const
vds::create_cell -vlnv :ip:hps_gp_in_mux:1.0 gp_in_mux
vds::create_cell -vlnv :ip:hps_gp_out_or:1.0 gp_out_or
vds::create_cell -vlnv :ip:hps_gp_splitter:1.0 hps_gp_split
vds::export_interface_pin hps_gp_split|hps_gp hps_gp_split_hps_gp
vds::connect_net -src gp_in_const|hps_gp_in -dest gp_in_mux|hps_gp_in_0
vds::connect_net -src gp_in_mux|hps_gp_in -dest hps_gp_split|hps_gp_in
vds::connect_net -src gp_out_or|hps_gp_in -dest gp_in_mux|hps_gp_in_1
vds::connect_net -src gp_out_or|mux_sel -dest gp_in_mux|mux_sel
vds::connect_net -src hps_gp_split|hps_gp_out -dest gp_out_or|hps_gp_out

vds::validate_system
vds::save_system hps_gp

post_message "Script completed successfully."
