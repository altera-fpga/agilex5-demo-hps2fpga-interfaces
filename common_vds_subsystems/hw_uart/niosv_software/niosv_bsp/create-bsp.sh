#!/bin/bash -x
#
# SPDX-FileCopyrightText: Copyright (C) 2024 Intel Corporation
# SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
# SPDX-License-Identifier: MIT-0
#

niosv-bsp \
  settings.bsp \
  --create \
  --cpu-instance=niosv_c \
  --type=hal \
  --system=../../src/vds/uart/uart.vds \
  --quartus-project=../../no_pins_top.qpf \
  --script=create_bsp.tcl

