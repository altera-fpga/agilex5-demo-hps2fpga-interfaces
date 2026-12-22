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

vds::create_system f2h_irq -force
vds::create_cell -properties { parameters:GPIN_CONSTANT {542200393}  } -vlnv :ip:hps_gp_in_constant:1.0 gp_in_const
vds::create_cell -vlnv :ip:hps_gp_out_irq:1.0 gp_out_irq
vds::create_cell -vlnv :ip:hps_gp_splitter:1.0 hps_gp_split
vds::export_interface_pin gp_out_irq|f2h_irq_0 gp_out_irq_f2h_irq_0
vds::export_interface_pin gp_out_irq|f2h_irq_10 gp_out_irq_f2h_irq_10
vds::export_interface_pin gp_out_irq|f2h_irq_11 gp_out_irq_f2h_irq_11
vds::export_interface_pin gp_out_irq|f2h_irq_12 gp_out_irq_f2h_irq_12
vds::export_interface_pin gp_out_irq|f2h_irq_13 gp_out_irq_f2h_irq_13
vds::export_interface_pin gp_out_irq|f2h_irq_14 gp_out_irq_f2h_irq_14
vds::export_interface_pin gp_out_irq|f2h_irq_15 gp_out_irq_f2h_irq_15
vds::export_interface_pin gp_out_irq|f2h_irq_16 gp_out_irq_f2h_irq_16
vds::export_interface_pin gp_out_irq|f2h_irq_17 gp_out_irq_f2h_irq_17
vds::export_interface_pin gp_out_irq|f2h_irq_18 gp_out_irq_f2h_irq_18
vds::export_interface_pin gp_out_irq|f2h_irq_19 gp_out_irq_f2h_irq_19
vds::export_interface_pin gp_out_irq|f2h_irq_1 gp_out_irq_f2h_irq_1
vds::export_interface_pin gp_out_irq|f2h_irq_20 gp_out_irq_f2h_irq_20
vds::export_interface_pin gp_out_irq|f2h_irq_21 gp_out_irq_f2h_irq_21
vds::export_interface_pin gp_out_irq|f2h_irq_22 gp_out_irq_f2h_irq_22
vds::export_interface_pin gp_out_irq|f2h_irq_23 gp_out_irq_f2h_irq_23
vds::export_interface_pin gp_out_irq|f2h_irq_24 gp_out_irq_f2h_irq_24
vds::export_interface_pin gp_out_irq|f2h_irq_25 gp_out_irq_f2h_irq_25
vds::export_interface_pin gp_out_irq|f2h_irq_26 gp_out_irq_f2h_irq_26
vds::export_interface_pin gp_out_irq|f2h_irq_27 gp_out_irq_f2h_irq_27
vds::export_interface_pin gp_out_irq|f2h_irq_28 gp_out_irq_f2h_irq_28
vds::export_interface_pin gp_out_irq|f2h_irq_29 gp_out_irq_f2h_irq_29
vds::export_interface_pin gp_out_irq|f2h_irq_2 gp_out_irq_f2h_irq_2
vds::export_interface_pin gp_out_irq|f2h_irq_30 gp_out_irq_f2h_irq_30
vds::export_interface_pin gp_out_irq|f2h_irq_31 gp_out_irq_f2h_irq_31
vds::export_interface_pin gp_out_irq|f2h_irq_32 gp_out_irq_f2h_irq_32
vds::export_interface_pin gp_out_irq|f2h_irq_33 gp_out_irq_f2h_irq_33
vds::export_interface_pin gp_out_irq|f2h_irq_34 gp_out_irq_f2h_irq_34
vds::export_interface_pin gp_out_irq|f2h_irq_35 gp_out_irq_f2h_irq_35
vds::export_interface_pin gp_out_irq|f2h_irq_36 gp_out_irq_f2h_irq_36
vds::export_interface_pin gp_out_irq|f2h_irq_37 gp_out_irq_f2h_irq_37
vds::export_interface_pin gp_out_irq|f2h_irq_38 gp_out_irq_f2h_irq_38
vds::export_interface_pin gp_out_irq|f2h_irq_39 gp_out_irq_f2h_irq_39
vds::export_interface_pin gp_out_irq|f2h_irq_3 gp_out_irq_f2h_irq_3
vds::export_interface_pin gp_out_irq|f2h_irq_40 gp_out_irq_f2h_irq_40
vds::export_interface_pin gp_out_irq|f2h_irq_41 gp_out_irq_f2h_irq_41
vds::export_interface_pin gp_out_irq|f2h_irq_42 gp_out_irq_f2h_irq_42
vds::export_interface_pin gp_out_irq|f2h_irq_43 gp_out_irq_f2h_irq_43
vds::export_interface_pin gp_out_irq|f2h_irq_44 gp_out_irq_f2h_irq_44
vds::export_interface_pin gp_out_irq|f2h_irq_45 gp_out_irq_f2h_irq_45
vds::export_interface_pin gp_out_irq|f2h_irq_46 gp_out_irq_f2h_irq_46
vds::export_interface_pin gp_out_irq|f2h_irq_47 gp_out_irq_f2h_irq_47
vds::export_interface_pin gp_out_irq|f2h_irq_48 gp_out_irq_f2h_irq_48
vds::export_interface_pin gp_out_irq|f2h_irq_49 gp_out_irq_f2h_irq_49
vds::export_interface_pin gp_out_irq|f2h_irq_4 gp_out_irq_f2h_irq_4
vds::export_interface_pin gp_out_irq|f2h_irq_50 gp_out_irq_f2h_irq_50
vds::export_interface_pin gp_out_irq|f2h_irq_51 gp_out_irq_f2h_irq_51
vds::export_interface_pin gp_out_irq|f2h_irq_52 gp_out_irq_f2h_irq_52
vds::export_interface_pin gp_out_irq|f2h_irq_53 gp_out_irq_f2h_irq_53
vds::export_interface_pin gp_out_irq|f2h_irq_54 gp_out_irq_f2h_irq_54
vds::export_interface_pin gp_out_irq|f2h_irq_55 gp_out_irq_f2h_irq_55
vds::export_interface_pin gp_out_irq|f2h_irq_56 gp_out_irq_f2h_irq_56
vds::export_interface_pin gp_out_irq|f2h_irq_57 gp_out_irq_f2h_irq_57
vds::export_interface_pin gp_out_irq|f2h_irq_58 gp_out_irq_f2h_irq_58
vds::export_interface_pin gp_out_irq|f2h_irq_59 gp_out_irq_f2h_irq_59
vds::export_interface_pin gp_out_irq|f2h_irq_5 gp_out_irq_f2h_irq_5
vds::export_interface_pin gp_out_irq|f2h_irq_60 gp_out_irq_f2h_irq_60
vds::export_interface_pin gp_out_irq|f2h_irq_61 gp_out_irq_f2h_irq_61
vds::export_interface_pin gp_out_irq|f2h_irq_62 gp_out_irq_f2h_irq_62
vds::export_interface_pin gp_out_irq|f2h_irq_63 gp_out_irq_f2h_irq_63
vds::export_interface_pin gp_out_irq|f2h_irq_6 gp_out_irq_f2h_irq_6
vds::export_interface_pin gp_out_irq|f2h_irq_7 gp_out_irq_f2h_irq_7
vds::export_interface_pin gp_out_irq|f2h_irq_8 gp_out_irq_f2h_irq_8
vds::export_interface_pin gp_out_irq|f2h_irq_9 gp_out_irq_f2h_irq_9
vds::export_interface_pin hps_gp_split|hps_gp hps_gp_split_hps_gp
vds::connect_net -src gp_in_const|hps_gp_in -dest hps_gp_split|hps_gp_in
vds::connect_net -src hps_gp_split|hps_gp_out -dest gp_out_irq|hps_gp_out

vds::validate_system
vds::save_system f2h_irq

post_message "Script completed successfully."
