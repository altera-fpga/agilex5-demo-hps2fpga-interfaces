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

# prep the source that requires config clock frequency
[ "$(basename $(dirname $(pwd)))" == "brd_altera_a5e065_modular_es_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_altera_a5e065_premium_es_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_criticallink_mitysbc_es_vds" ] && {
	sed \
	-e "s/250000000/200000000/" \
	../../common_vds_subsystems/create_vds_uart.tcl \
	> local_create_vds_uart.tcl \
		|| { echo "ERROR" ; exit 1 ; }
}

[ "$(basename $(dirname $(pwd)))" == "brd_altera_a5e013cs_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_altera_a5e065a_modular_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_altera_a5e065a_premium_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_altera_a5e065_modular_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_altera_a5e065_premium_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_arrow_axe5_eagle_es_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_macnica_sulfur_es_125_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_macnica_sulfur_es_25_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_terasic_de25nano_revb_vds" ] ||
[ "$(basename $(dirname $(pwd)))" == "brd_terasic_de25std_revd_vds" ] && {
	sed \
	-e "s/200000000/250000000/" \
	../../common_vds_subsystems/create_vds_uart.tcl \
	> local_create_vds_uart.tcl \
		|| { echo "ERROR" ; exit 1 ; }
}

# build the hardware
(
ln -s ../hw_base/custom_ip.ipx . && \
mkdir -p ./src/ip && \
quartus_sh --script=../hw_base/create_quartus_project.tcl && \
quartus_sh --script=./create_vds_sys.tcl && \
vds-generate --quartus-project=no_pins_top ./src/vds/no_pins_vds_top/no_pins_vds_top.vds --synthesis=VERILOG --parallel=8 && \
niosv-shell <<< './niosv_software/niosv_shell.src' && \
cp ./niosv_software/niosv_app/build/main.hex ./gen/vds/uart/ip/uart_ocram_8k/intel_onchip_memory_200/synth/uart_ocram_8k_ocram_8k.hex && \
quartus_sh --flow compile no_pins_top && \
echo Build flow completed successfully... || \
echo Build flow encountered errors...
) > build_hw.log 2>&1

