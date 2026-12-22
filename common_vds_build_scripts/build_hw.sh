#!/bin/bash
#
# SPDX-FileCopyrightText: Copyright (C) 2024 Intel Corporation
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#

# change into the directory of this script
cd "$(dirname "${0}")" || exit 1

# source the hardware build directories variable declaration
. ./hw_build_dirs.src

# Retry support is enabled only when BUILD_RETRY is set to a non-empty value.
#   BUILD_RETRY_MAX  retries after the first attempt (default 3)
#   BUILD_TIMEOUT    per build_hw.sh timeout        (default 30m)
BUILD_RETRY_MAX="${BUILD_RETRY_MAX:-3}"
BUILD_TIMEOUT="${BUILD_TIMEOUT:-30m}"
RETRY_LOG_DIR="$(pwd)/retry_logs"

build_one() {
	local dir="${1:?}" rc
	( cd "${dir}" && ./init_proj.sh ) || return 1
	if [ -n "${BUILD_RETRY:-}" ]
	then
		timeout -k 60 "${BUILD_TIMEOUT}" "${dir}"/build_hw.sh
		rc=$?
		[ ${rc} -eq 124 ] && echo "WARN: '${dir}' timed out after ${BUILD_TIMEOUT}"
	else
		"${dir}"/build_hw.sh
	fi
	[ -f "${dir}"/output_files/no_pins_top.sof ]
}

save_log() {
	local dir="${1:?}" attempt="${2:?}"
	mkdir -p "${RETRY_LOG_DIR}"
	[ -f "${dir}/build_hw.log" ] && \
		cp "${dir}/build_hw.log" \
		"${RETRY_LOG_DIR}/$(basename "${dir}").attempt${attempt}.log"
}

reset_one() {
	local dir="${1:?}" link
	# capture the relative init_proj.sh link target before wiping
	link="$(readlink "${dir}/init_proj.sh")" || return 1
	find "${dir}" -mindepth 1 -delete || return 1
	ln -s "${link}" "${dir}/init_proj.sh"
}

FAILED_DIRS=""
for NEXT_BUILD_DIR in ${HW_BUILD_DIRECTORIES:?}
do
	echo "Building hardware directory: '${NEXT_BUILD_DIR:?}'"
	ATTEMPT=0
	until build_one "${NEXT_BUILD_DIR}"
	do
		save_log "${NEXT_BUILD_DIR}" "${ATTEMPT}"
		if [ -z "${BUILD_RETRY:-}" ] || [ ${ATTEMPT} -ge ${BUILD_RETRY_MAX} ]
		then
			echo "ERROR: '${NEXT_BUILD_DIR}' failed; giving up"
			FAILED_DIRS="${FAILED_DIRS} ${NEXT_BUILD_DIR}"
			continue 2
		fi
		ATTEMPT=$((ATTEMPT + 1))
		echo "WARN: retry ${ATTEMPT}/${BUILD_RETRY_MAX} for '${NEXT_BUILD_DIR}'"
		reset_one "${NEXT_BUILD_DIR}" || {
			echo "ERROR: could not reset '${NEXT_BUILD_DIR}'"
			FAILED_DIRS="${FAILED_DIRS} ${NEXT_BUILD_DIR}"
			continue 2
		}
	done
done

[ -z "${FAILED_DIRS}" ] || {
	echo "ERROR: failed builds:${FAILED_DIRS}"
	exit 1
}

