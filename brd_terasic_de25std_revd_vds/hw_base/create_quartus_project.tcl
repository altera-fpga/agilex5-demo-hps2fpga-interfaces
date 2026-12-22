#
# SPDX-FileCopyrightText: Copyright (C) 2025 Altera Corporation
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#

#
# This script is created by first going into Quartus and select the menu:
# Project -> Organize Quartus Prime Settings File
#
# Then export the project to TCL:
# Project -> Generate Tcl File for Project...
#
# We then take that TCL file and reformat it for our needs.  We discard ancilary
# settings that are of no real use and we remove all .qsys and .ip references
# because we will restore those into future project creations as we reconstruct
# the project from raw source.
#
# The default format of the pin assignments may or may not be desirable, it will
# list all pin locations first followed by all pin instance assignments.  If we
# wish to sort this list placing all assignments for a given pin together, we
# can do this:
#
# Duplicate the original generated TCL file and call it pins_only.tcl. Edit the
# file to remove all entries but the pin assignments. Also remove any entity
# references at the ends of any lines, each line should end with the
# "-to <target>" value. Then we can run this command line to sort the pin
# assignments:
#
# []$ awk '{print $NF,$0}' pins_only.tcl | sort -s -k 1,1 | cut -f2- -d' ' > sorted_pins_only.tcl
#

package require ::quartus::project

set PROJECT_NAME "no_pins_top"
if [project_exists $PROJECT_NAME] {
        post_message -type error "project already exists..."
        post_message -type error "'$PROJECT_NAME'"
        qexit -error
}
project_new $PROJECT_NAME

set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files
set_global_assignment -name VERILOG_FILE ../hw_base/no_pins_top.v
set_global_assignment -name MIN_CORE_JUNCTION_TEMP 0
set_global_assignment -name MAX_CORE_JUNCTION_TEMP 100
set_global_assignment -name FAMILY "Agilex 5"
set_global_assignment -name TOP_LEVEL_ENTITY no_pins_top
set_global_assignment -name BOARD default
set_global_assignment -name DEVICE A5ED013BB32AE4SCS
set_global_assignment -name ERROR_CHECK_FREQUENCY_DIVISOR 256
set_global_assignment -name STRATIXV_CONFIGURATION_SCHEME "ACTIVE SERIAL X4"
set_global_assignment -name ACTIVE_SERIAL_CLOCK AS_FREQ_100MHZ
set_global_assignment -name DEVICE_INITIALIZATION_CLOCK OSC_CLK_1_125MHZ
set_global_assignment -name USE_HPS_COLD_RESET SDM_IO11
set_global_assignment -name USE_CONF_DONE SDM_IO16
set_global_assignment -name USE_INIT_DONE SDM_IO13
set_global_assignment -name PWRMGT_VOLTAGE_OUTPUT_FORMAT "LINEAR FORMAT"
set_global_assignment -name PWRMGT_LINEAR_FORMAT_N "-12"
set_global_assignment -name NUMBER_OF_SLAVE_DEVICE 2
set_global_assignment -name ON_CHIP_BITSTREAM_DECOMPRESSION OFF
set_global_assignment -name HPS_DAP_SPLIT_MODE "SDM PINS"
set_global_assignment -name HPS_DAP_NO_CERTIFICATE on
set_global_assignment -name AUTO_RESTART_CONFIGURATION OFF
set_global_assignment -name ENABLE_SIGNALTAP OFF
set_global_assignment -name POWER_APPLY_THERMAL_MARGIN ADDITIONAL
set_global_assignment -name STRATIX_JTAG_USER_CODE 88888888
set_global_assignment -name USE_CHECKSUM_AS_USERCODE OFF
set_global_assignment -name HPS_INITIALIZATION "HPS FIRST"
set_global_assignment -name QSPI_OWNERSHIP HPS
set_global_assignment -name INI_VARS "asm_enable_advanced_devices=on"
set_global_assignment -name NUM_PARALLEL_PROCESSORS 8

set_instance_assignment -name IO_STANDARD "1.2-V TRUE DIFFERENTIAL SIGNALING" -to DDR4_REFCLK_p
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[0]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[1]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[2]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[3]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[4]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[5]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[6]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[7]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[8]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[9]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[10]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[11]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[12]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[13]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[14]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[15]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_A[16]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_BA[0]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_BA[1]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_BG[0]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V SSTL" -to DDR4_CK
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V SSTL" -to DDR4_CK_n
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_CKE
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to DDR4_DQS[0]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to DDR4_DQS[1]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to DDR4_DQS[2]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to DDR4_DQS[3]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to DDR4_DQS_n[0]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to DDR4_DQS_n[1]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to DDR4_DQS_n[2]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to DDR4_DQS_n[3]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[0]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[1]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[2]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[3]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[4]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[5]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[6]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[7]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[8]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[9]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[10]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[11]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[12]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[13]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[14]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[15]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[16]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[17]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[18]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[19]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[20]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[21]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[22]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[23]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[24]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[25]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[26]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[27]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[28]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[29]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[30]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DQ[31]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DBI_n[0]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DBI_n[1]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DBI_n[2]
set_instance_assignment -name IO_STANDARD "1.2-V POD" -to DDR4_DBI_n[3]
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_CS_n
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_RESET_n
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_ODT
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_PAR
set_instance_assignment -name IO_STANDARD "1.2-V" -to DDR4_ALERT_n
set_instance_assignment -name IO_STANDARD "SSTL-12" -to DDR4_ACT_n
set_instance_assignment -name IO_STANDARD "1.2-V" -to DDR4_RZQ
set_location_assignment PIN_AB117 -to DDR4_REFCLK_p
set_location_assignment PIN_T114  -to DDR4_A[0]
set_location_assignment PIN_P114  -to DDR4_A[1]
set_location_assignment PIN_V117  -to DDR4_A[2]
set_location_assignment PIN_T117  -to DDR4_A[3]
set_location_assignment PIN_M114  -to DDR4_A[4]
set_location_assignment PIN_K114  -to DDR4_A[5]
set_location_assignment PIN_V108  -to DDR4_A[6]
set_location_assignment PIN_T108  -to DDR4_A[7]
set_location_assignment PIN_T105  -to DDR4_A[8]
set_location_assignment PIN_P105  -to DDR4_A[9]
set_location_assignment PIN_M105  -to DDR4_A[10]
set_location_assignment PIN_K105  -to DDR4_A[11]
set_location_assignment PIN_AG111 -to DDR4_A[12]
set_location_assignment PIN_Y114  -to DDR4_A[13]
set_location_assignment PIN_AB114 -to DDR4_A[14]
set_location_assignment PIN_AK107 -to DDR4_A[15]
set_location_assignment PIN_AK104 -to DDR4_A[16]
set_location_assignment PIN_AB108 -to DDR4_BA[0]
set_location_assignment PIN_Y105  -to DDR4_BA[1]
set_location_assignment PIN_AB105 -to DDR4_BG[0]
set_location_assignment PIN_H108  -to DDR4_CK
set_location_assignment PIN_F108  -to DDR4_CK_n
set_location_assignment PIN_F105  -to DDR4_CKE
set_location_assignment PIN_B122  -to DDR4_DQS[0]
set_location_assignment PIN_AG90  -to DDR4_DQS[1]
set_location_assignment PIN_K95   -to DDR4_DQS[2]
set_location_assignment PIN_F95   -to DDR4_DQS[3]
set_location_assignment PIN_A125  -to DDR4_DQS_n[0]
set_location_assignment PIN_AG93  -to DDR4_DQS_n[1]
set_location_assignment PIN_M95   -to DDR4_DQS_n[2]
set_location_assignment PIN_D95   -to DDR4_DQS_n[3]
set_location_assignment PIN_B128  -to DDR4_DQ[0]
set_location_assignment PIN_A116  -to DDR4_DQ[1]
set_location_assignment PIN_A128  -to DDR4_DQ[2]
set_location_assignment PIN_B116  -to DDR4_DQ[3]
set_location_assignment PIN_B130  -to DDR4_DQ[4]
set_location_assignment PIN_B113  -to DDR4_DQ[5]
set_location_assignment PIN_A130  -to DDR4_DQ[6]
set_location_assignment PIN_A113  -to DDR4_DQ[7]
set_location_assignment PIN_AG100 -to DDR4_DQ[8]
set_location_assignment PIN_Y98   -to DDR4_DQ[9]
set_location_assignment PIN_AG104 -to DDR4_DQ[10]
set_location_assignment PIN_Y95   -to DDR4_DQ[11]
set_location_assignment PIN_AC96  -to DDR4_DQ[12]
set_location_assignment PIN_Y87   -to DDR4_DQ[13]
set_location_assignment PIN_AC100 -to DDR4_DQ[14]
set_location_assignment PIN_Y84   -to DDR4_DQ[15]
set_location_assignment PIN_T95   -to DDR4_DQ[16]
set_location_assignment PIN_K84   -to DDR4_DQ[17]
set_location_assignment PIN_P95   -to DDR4_DQ[18]
set_location_assignment PIN_M84   -to DDR4_DQ[19]
set_location_assignment PIN_T98   -to DDR4_DQ[20]
set_location_assignment PIN_V98   -to DDR4_DQ[21]
set_location_assignment PIN_T84   -to DDR4_DQ[22]
set_location_assignment PIN_P84   -to DDR4_DQ[23]
set_location_assignment PIN_M98   -to DDR4_DQ[24]
set_location_assignment PIN_D84   -to DDR4_DQ[25]
set_location_assignment PIN_K98   -to DDR4_DQ[26]
set_location_assignment PIN_K87   -to DDR4_DQ[27]
set_location_assignment PIN_F98   -to DDR4_DQ[28]
set_location_assignment PIN_F84   -to DDR4_DQ[29]
set_location_assignment PIN_H98   -to DDR4_DQ[30]
set_location_assignment PIN_M87   -to DDR4_DQ[31]
set_location_assignment PIN_B119  -to DDR4_DBI_n[0]
set_location_assignment PIN_AC90  -to DDR4_DBI_n[1]
set_location_assignment PIN_V87   -to DDR4_DBI_n[2]
set_location_assignment PIN_H87   -to DDR4_DBI_n[3]
set_location_assignment PIN_K117  -to DDR4_CS_n
set_location_assignment PIN_H117  -to DDR4_RESET_n
set_location_assignment PIN_F114  -to DDR4_ODT
set_location_assignment PIN_K108  -to DDR4_PAR
set_location_assignment PIN_Y108  -to DDR4_ALERT_n
set_location_assignment PIN_M117  -to DDR4_ACT_n
set_location_assignment PIN_AK111 -to DDR4_RZQ
set_instance_assignment -name IO_STANDARD "1.8-V" -to HPS_CLK_25
set_instance_assignment -name IO_STANDARD "1.8-V" -to HPS_UART_RX
set_instance_assignment -name IO_STANDARD "1.8-V" -to HPS_UART_TX
set_location_assignment PIN_AG123 -to HPS_CLK_25
set_location_assignment PIN_AB127 -to HPS_UART_RX
set_location_assignment PIN_M124  -to HPS_UART_TX

export_assignments

project_close

