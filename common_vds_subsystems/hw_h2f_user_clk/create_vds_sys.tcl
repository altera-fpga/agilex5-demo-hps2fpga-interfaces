#
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#
project_open -revision no_pins_top no_pins_top

source ../../common_vds_subsystems/create_vds_h2f_user_clk.tcl
vds::close_system h2f_user_clk

source ../../common_vds_subsystems/create_vds_no_periph.tcl
vds::close_system no_periph

source ../hw_base/a55_create_vds_no_pins_hps.tcl
vds::close_system no_pins_hps

source ./create_vds_no_pins_vds_top.tcl
vds::close_system no_pins_vds_top

project_close

