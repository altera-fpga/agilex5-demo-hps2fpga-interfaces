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

vds::create_system no_periph -force
vds::create_cell -vlnv :ip:f2h_terminator_256:1.1 f2h_term
vds::create_cell -vlnv :ip:f2sdram_terminator_64:1.0 f2sdram_term
vds::export_interface_pin f2h_term|ace5lite_manager f2h_term_ace5lite_manager
vds::export_interface_pin f2sdram_term|axi4_man f2sdram_term_axi4_man
vds::export_pin f2h_term|clock f2h_term_clock
vds::export_pin f2h_term|reset f2h_term_reset
vds::export_pin f2sdram_term|clock f2sdram_term_clock
vds::export_pin f2sdram_term|reset f2sdram_term_reset

vds::validate_system
vds::save_system no_periph

post_message "Script completed successfully."
