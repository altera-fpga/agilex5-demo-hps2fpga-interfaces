/*
 * SPDX-FileCopyrightText: Copyright (C) 2024 Intel Corporation
 * SPDX-FileCopyrightText: Copyright (C) 2025 Altera Corporation
 * SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
 * SPDX-License-Identifier: MIT-0
 */

`timescale 1ns/10ps

module no_pins_top (

	input         HPS_CLK_25,

	output        HPS_UART_TX,
	input         HPS_UART_RX,

	input  wire         DDR4_REFCLK_p,
	output wire [16: 0] DDR4_A,
	output wire [ 1: 0] DDR4_BA,
	output wire [ 0: 0] DDR4_BG,
	output wire         DDR4_CK,
	output wire         DDR4_CK_n,
	output wire         DDR4_CKE,
	inout  wire [ 3: 0] DDR4_DQS,
	inout  wire [ 3: 0] DDR4_DQS_n,
	inout  wire [31: 0] DDR4_DQ,
	inout  wire [ 3: 0] DDR4_DBI_n,
	output wire         DDR4_CS_n,
	output wire         DDR4_RESET_n,
	output wire         DDR4_ODT,
	output wire         DDR4_PAR,
	input  wire         DDR4_ALERT_n,
	output wire         DDR4_ACT_n,
	input  wire         DDR4_RZQ
);

no_pins_vds_top hps_system (

	.hps_io_hps_osc_clk (HPS_CLK_25),

	.hps_io_uart1_tx    (HPS_UART_TX),
	.hps_io_uart1_rx    (HPS_UART_RX),

	.emif_bank3a_hps_ref_clk_clk             (DDR4_REFCLK_p),
	.emif_bank3a_hps_mem_0_mem_cke           (DDR4_CKE),
	.emif_bank3a_hps_mem_0_mem_odt           (DDR4_ODT),
	.emif_bank3a_hps_mem_0_mem_cs_n          (DDR4_CS_n),
	.emif_bank3a_hps_mem_0_mem_a             (DDR4_A),
	.emif_bank3a_hps_mem_0_mem_ba            (DDR4_BA),
	.emif_bank3a_hps_mem_0_mem_bg            (DDR4_BG),
	.emif_bank3a_hps_mem_0_mem_act_n         (DDR4_ACT_n),
	.emif_bank3a_hps_mem_0_mem_par           (DDR4_PAR),
	.emif_bank3a_hps_mem_0_mem_dq            (DDR4_DQ),
	.emif_bank3a_hps_mem_0_mem_dqs_t         (DDR4_DQS),
	.emif_bank3a_hps_mem_0_mem_dqs_c         (DDR4_DQS_n),
	.emif_bank3a_hps_mem_0_mem_alert_n       (DDR4_ALERT_n),
	.emif_bank3a_hps_mem_0_mem_dbi_n         (DDR4_DBI_n),
	.emif_bank3a_hps_mem_ck_0_mem_ck_t       (DDR4_CK),
	.emif_bank3a_hps_mem_ck_0_mem_ck_c       (DDR4_CK_n),
	.emif_bank3a_hps_mem_reset_n_mem_reset_n (DDR4_RESET_n),
	.emif_bank3a_hps_oct_0_oct_rzqin         (DDR4_RZQ)

);

endmodule
