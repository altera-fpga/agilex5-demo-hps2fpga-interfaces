#!/bin/bash
#
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#

# verify that the tools we need are available in the environment
TOOLS_REQUIRED="
quartus_sh \
quartus_ipgenerate \
vds-generate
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

# build the hardware
(
ln -s ../hw_base/custom_ip.ipx . && \
mkdir -p ./src/ip && \
quartus_sh --script=../hw_base/create_quartus_project.tcl && \
quartus_sh --script=add_jtag_sdc.tcl && \
quartus_sh --script=./create_vds_sys.tcl && \
vds-generate --quartus-project=no_pins_top ./src/vds/no_pins_vds_top/no_pins_vds_top.vds --synthesis=VERILOG --parallel=8 && \
quartus_sh --flow compile no_pins_top && \
echo Build flow completed successfully... || \
echo Build flow encountered errors...
) > build_hw.log 2>&1

