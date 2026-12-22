#
# SPDX-FileCopyrightText: Copyright (C) 2024 Intel Corporation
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
set_global_assignment -name DEVICE A5ED065BB32AE5SR0
set_global_assignment -name ERROR_CHECK_FREQUENCY_DIVISOR 256
set_global_assignment -name STRATIXV_CONFIGURATION_SCHEME "ACTIVE SERIAL X4"
set_global_assignment -name ACTIVE_SERIAL_CLOCK AS_FREQ_100MHZ
set_global_assignment -name DEVICE_INITIALIZATION_CLOCK OSC_CLK_1_125MHZ
set_global_assignment -name USE_CONF_DONE SDM_IO16
set_global_assignment -name USE_INIT_DONE SDM_IO0
set_global_assignment -name USE_HPS_COLD_RESET SDM_IO10
set_global_assignment -name VID_OPERATION_MODE "PMBUS MASTER"
set_global_assignment -name USE_PWRMGT_SCL SDM_IO0
set_global_assignment -name USE_PWRMGT_SDA SDM_IO16
set_global_assignment -name PWRMGT_VOLTAGE_OUTPUT_FORMAT "LINEAR FORMAT"
set_global_assignment -name PWRMGT_LINEAR_FORMAT_N "-12"
set_global_assignment -name PWRMGT_SLAVE_DEVICE_TYPE OTHER
set_global_assignment -name ON_CHIP_BITSTREAM_DECOMPRESSION OFF
set_global_assignment -name HPS_DAP_SPLIT_MODE "SDM PINS"
set_global_assignment -name HPS_DAP_NO_CERTIFICATE on
set_global_assignment -name AUTO_RESTART_CONFIGURATION OFF
set_global_assignment -name ENABLE_SIGNALTAP OFF
set_global_assignment -name POWER_APPLY_THERMAL_MARGIN ADDITIONAL
set_global_assignment -name STRATIX_JTAG_USER_CODE 44444444
set_global_assignment -name USE_CHECKSUM_AS_USERCODE OFF
set_global_assignment -name HPS_INITIALIZATION "HPS FIRST"
set_global_assignment -name QSPI_OWNERSHIP HPS
set_global_assignment -name NUM_PARALLEL_PROCESSORS 8

set_location_assignment PIN_AG123 -to hps_io_hps_osc_clk
set_instance_assignment -name IO_STANDARD "1.8-V" -to hps_io_hps_osc_clk
set_location_assignment PIN_AK115 -to hps_io_uart0_rx
set_instance_assignment -name IO_STANDARD "1.8-V" -to hps_io_uart0_rx
set_location_assignment PIN_W134 -to hps_io_uart0_tx
set_instance_assignment -name IO_STANDARD "1.8-V" -to hps_io_uart0_tx
set_location_assignment PIN_T114 -to lpddr4_m1_ca[0]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_ca[0]
set_location_assignment PIN_P114 -to lpddr4_m1_ca[1]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_ca[1]
set_location_assignment PIN_V117 -to lpddr4_m1_ca[2]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_ca[2]
set_location_assignment PIN_T117 -to lpddr4_m1_ca[3]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_ca[3]
set_location_assignment PIN_M114 -to lpddr4_m1_ca[4]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_ca[4]
set_location_assignment PIN_K114 -to lpddr4_m1_ca[5]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_ca[5]
set_location_assignment PIN_AK104 -to lpddr4_m1_ck_c
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_ck_c
set_location_assignment PIN_V108 -to lpddr4_m1_cke[0]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_cke[0]
set_location_assignment PIN_T108 -to lpddr4_m1_cke[1]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_cke[1]
set_location_assignment PIN_AK107 -to lpddr4_m1_ck_t
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_ck_t
set_location_assignment PIN_T105 -to lpddr4_m1_cs[0]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_cs[0]
set_location_assignment PIN_P105 -to lpddr4_m1_cs[1]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_cs[1]
set_location_assignment PIN_B119 -to lpddr4_m1_dmi[0]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dmi[0]
set_location_assignment PIN_F105 -to lpddr4_m1_dmi[1]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dmi[1]
set_location_assignment PIN_H87 -to lpddr4_m1_dmi[2]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dmi[2]
set_location_assignment PIN_B97 -to lpddr4_m1_dmi[3]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dmi[3]
set_location_assignment PIN_B128 -to lpddr4_m1_dq[0]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[0]
set_location_assignment PIN_A128 -to lpddr4_m1_dq[1]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[1]
set_location_assignment PIN_F108 -to lpddr4_m1_dq[10]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[10]
set_location_assignment PIN_H108 -to lpddr4_m1_dq[11]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[11]
set_location_assignment PIN_M108 -to lpddr4_m1_dq[12]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[12]
set_location_assignment PIN_K108 -to lpddr4_m1_dq[13]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[13]
set_location_assignment PIN_H117 -to lpddr4_m1_dq[14]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[14]
set_location_assignment PIN_F117 -to lpddr4_m1_dq[15]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[15]
set_location_assignment PIN_F84 -to lpddr4_m1_dq[16]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[16]
set_location_assignment PIN_D84 -to lpddr4_m1_dq[17]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[17]
set_location_assignment PIN_F98 -to lpddr4_m1_dq[18]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[18]
set_location_assignment PIN_H98 -to lpddr4_m1_dq[19]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[19]
set_location_assignment PIN_B130 -to lpddr4_m1_dq[2]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[2]
set_location_assignment PIN_K98 -to lpddr4_m1_dq[20]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[20]
set_location_assignment PIN_M98 -to lpddr4_m1_dq[21]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[21]
set_location_assignment PIN_K87 -to lpddr4_m1_dq[22]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[22]
set_location_assignment PIN_M87 -to lpddr4_m1_dq[23]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[23]
set_location_assignment PIN_B103 -to lpddr4_m1_dq[24]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[24]
set_location_assignment PIN_A106 -to lpddr4_m1_dq[25]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[25]
set_location_assignment PIN_B106 -to lpddr4_m1_dq[26]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[26]
set_location_assignment PIN_A110 -to lpddr4_m1_dq[27]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[27]
set_location_assignment PIN_B91 -to lpddr4_m1_dq[28]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[28]
set_location_assignment PIN_A94 -to lpddr4_m1_dq[29]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[29]
set_location_assignment PIN_A130 -to lpddr4_m1_dq[3]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[3]
set_location_assignment PIN_B88 -to lpddr4_m1_dq[30]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[30]
set_location_assignment PIN_A91 -to lpddr4_m1_dq[31]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[31]
set_location_assignment PIN_B116 -to lpddr4_m1_dq[4]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[4]
set_location_assignment PIN_A116 -to lpddr4_m1_dq[5]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[5]
set_location_assignment PIN_B113 -to lpddr4_m1_dq[6]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[6]
set_location_assignment PIN_A113 -to lpddr4_m1_dq[7]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[7]
set_location_assignment PIN_K117 -to lpddr4_m1_dq[8]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[8]
set_location_assignment PIN_M117 -to lpddr4_m1_dq[9]
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_dq[9]
set_location_assignment PIN_A125 -to lpddr4_m1_dqs_c[0]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_dqs_c[0]
set_location_assignment PIN_D114 -to lpddr4_m1_dqs_c[1]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_dqs_c[1]
set_location_assignment PIN_D95 -to lpddr4_m1_dqs_c[2]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_dqs_c[2]
set_location_assignment PIN_B101 -to lpddr4_m1_dqs_c[3]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_dqs_c[3]
set_location_assignment PIN_B122 -to lpddr4_m1_dqs_t[0]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_dqs_t[0]
set_location_assignment PIN_F114 -to lpddr4_m1_dqs_t[1]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_dqs_t[1]
set_location_assignment PIN_F95 -to lpddr4_m1_dqs_t[2]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_dqs_t[2]
set_location_assignment PIN_A101 -to lpddr4_m1_dqs_t[3]
set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.1-V LVSTL" -to lpddr4_m1_dqs_t[3]
set_location_assignment PIN_M105 -to lpddr4_m1_refclk
set_instance_assignment -name IO_STANDARD "1.1-V TRUE DIFFERENTIAL SIGNALING" -to lpddr4_m1_refclk
set_location_assignment PIN_K105 -to "lpddr4_m1_refclk(n)"
set_instance_assignment -name IO_STANDARD "1.1-V TRUE DIFFERENTIAL SIGNALING" -to "lpddr4_m1_refclk(n)"
set_location_assignment PIN_AG111 -to lpddr4_m1_reset_n
set_instance_assignment -name IO_STANDARD "1.1-V LVSTL" -to lpddr4_m1_reset_n
set_location_assignment PIN_AK111 -to lpddr4_m1_rzqin
set_instance_assignment -name IO_STANDARD "1.1-V" -to lpddr4_m1_rzqin

export_assignments

project_close

