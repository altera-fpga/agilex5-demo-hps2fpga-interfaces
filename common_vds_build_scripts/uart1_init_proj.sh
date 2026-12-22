#!/bin/bash
#
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#

# change into the directory of this script
cd $(dirname ${0})

# verify that project directory exists in the common VDS subsystems directory
COMMON_VDS_SUBSYSTEMS_DIR="../../common_vds_subsystems"
PROJ_DIR="$(basename $(pwd))"

[ -d "${COMMON_VDS_SUBSYSTEMS_DIR:?}/${PROJ_DIR:?}" ] || {
	echo ""
	echo "ERROR: common VDS project directory does not exist..."
	echo "'${COMMON_VDS_SUBSYSTEMS_DIR:?}/${PROJ_DIR:?}'"
	echo ""
	exit 1
}

# copy the contents of the common VDS directory into this directory
cp -R "${COMMON_VDS_SUBSYSTEMS_DIR:?}/${PROJ_DIR:?}"/* .

# edit uart1 to uart0
sed -i "s/uart1/uart0/g" create_vds_no_pins_vds_top.tcl

