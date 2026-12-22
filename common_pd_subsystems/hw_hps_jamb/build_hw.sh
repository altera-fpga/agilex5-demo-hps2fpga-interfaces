#!/bin/bash
#
# SPDX-FileCopyrightText: Copyright (C) 2024 Intel Corporation
# SPDX-FileCopyrightText: Copyright (C) 2025 Altera Corporation
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#

# verify that the tools we need are available in the environment
TOOLS_REQUIRED="
quartus_sh \
qsys-script \
qsys-generate
"
ERROR_DETECTED=0
for NEXT_TOOL in ${TOOLS_REQUIRED:?}
do
	type -P "${NEXT_TOOL}" > /dev/null 2>&1 || {
		echo "ERROR: required tool is not avaialble in environment"
		echo "'${NEXT_TOOL}'"
		ERROR_DETECTED=1
	}
done
[ ${ERROR_DETECTED} -ne 0 ] && {
	exit 1
}

# change into the directory of this script
cd $(dirname ${0})

# check if an SOF already exists
[ -f ./output_files/no_pins_top.sof ] && {
	echo "INFO: SOF file already exists"
	exit 0
}

# create a TCL script to add EMIF IP file to project
cat << EOF > ./set_ip_file.tcl
package require ::quartus::project
project_open -revision no_pins_top no_pins_top
set_global_assignment -name IP_FILE ip/emif_bank3a_hps.ip
export_assignments
project_close
EOF

# build the hardware
(
ln -s ../hw_base/custom_ip.ipx . && \
mkdir ./ip && \
cp ../hw_base/emif_bank3a_hps.ip ./ip/ && \
quartus_sh --script=../hw_base/create_quartus_project.tcl && \
quartus_sh --script=./set_ip_file.tcl && \
quartus_sh --script=add_jtag_sdc.tcl && \
qsys-script --quartus-project=no_pins_top --script=create_pd_sys.tcl && \
qsys-script --qpf=none --script=../../scripts/update_sysid.tcl --system-file=no_pins_pd_top.qsys && \
qsys-script --qpf=none --script=../../scripts/sync_sysid.tcl --system-file=no_pins_pd_top.qsys && \
qsys-generate --quartus-project=no_pins_top no_pins_pd_top.qsys --synthesis=VERILOG --parallel=8 && \
rm -rf ./ip/emif_bank3a_hps && \
quartus_ipgenerate --generate_ip_file --ip_file=./ip/emif_bank3a_hps.ip --parallel=8 no_pins_top && \
quartus_sh --flow compile no_pins_top && \
echo Build flow completed successfully... || \
echo Build flow encountered errors...
) > build_hw.log 2>&1

