#
# SPDX-FileCopyrightText: Copyright (C) 2024 Intel Corporation
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#
package require -exact qsys 24.3

# create the system "no_pins_pd_top"
source ./do_create_no_pins_pd_top.tcl

# create the system "lwh2f_bridge"
source ../../common_pd_subsystems/do_create_lwh2f_bridge.tcl

# create the system "no_periph"
source ../../common_pd_subsystems/do_create_no_periph.tcl

# create the system "no_pins_hps"
source ../hw_base/a55_do_create_no_pins_hps.tcl

# create all the systems, from bottom up
do_create_no_pins_hps
reload_ip_catalog
do_create_no_periph
reload_ip_catalog
do_create_lwh2f_bridge
reload_ip_catalog
do_create_no_pins_pd_top

