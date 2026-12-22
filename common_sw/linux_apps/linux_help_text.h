/*
 * SPDX-FileCopyrightText: Copyright (C) 2024 Intel Corporation
 * SPDX-FileCopyrightText: Copyright (C) 2026 Altera Corporation
 * SPDX-License-Identifier: MIT-0
 */

#ifndef __LINUX_HELP_TEXT_H__
#define __LINUX_HELP_TEXT_H__

#include "help_text.h"

//------------------------------------------------------------------------------
#define linux_s_menu_HELP_TEXT s_menu_HELP_TEXT

//------------------------------------------------------------------------------
#define linux_a_menu_HELP_TEXT a_menu_HELP_TEXT

//------------------------------------------------------------------------------
#define linux_v_menu_HELP_TEXT v_menu_HELP_TEXT

//------------------------------------------------------------------------------
#define linux_g_menu_HELP_TEXT g_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_i_menu_HELP_TEXT i_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_l_menu_HELP_TEXT l_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses and the FPGA IRQ mappings that it uses."

//------------------------------------------------------------------------------
#define linux_z_menu_HELP_TEXT z_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_y_menu_HELP_TEXT y_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_x_menu_HELP_TEXT x_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_w_menu_HELP_TEXT w_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_t_menu_HELP_TEXT t_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_r_menu_HELP_TEXT r_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_p_menu_HELP_TEXT p_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_b_menu_HELP_TEXT b_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses.  FPGA DMAs into a non-cacheable memory buffer."

//------------------------------------------------------------------------------
#define linux_B_menu_HELP_TEXT b_menu_HELP_TEXT \
"\n\n\
    Uses VFIO drivers to map the HPS peripheral addresses that it\n\
    accesses.  FPGA DMAs into a coherent cacheable memory buffer\n\
    and no cache flush."

//------------------------------------------------------------------------------
#define linux_C_menu_HELP_TEXT b_menu_HELP_TEXT \
"\n\n\
    Uses VFIO drivers to map the HPS peripheral addresses that it\n\
    accesses.  FPGA DMAs into a coherent cacheable memory buffer\n\
    with a cache flush."

//------------------------------------------------------------------------------
#define linux_D_menu_HELP_TEXT D_menu_HELP_TEXT \
"\n\n\
    FPGA DMAs into a coherent cacheable memory buffer and no cache flush."

//------------------------------------------------------------------------------
#define linux_G_menu_HELP_TEXT D_menu_HELP_TEXT \
"\n\n\
    FPGA DMAs into a coherent cacheable memory buffer with a cache flush."

//------------------------------------------------------------------------------
#define linux_k_menu_HELP_TEXT k_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_K_menu_HELP_TEXT k_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses.  The demo uses the native linux driver for the HPS UART."

//------------------------------------------------------------------------------
#define linux_f_menu_HELP_TEXT f_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_F_menu_HELP_TEXT f_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses.  The demo uses the native linux driver for the HPS SPI."

//------------------------------------------------------------------------------
#define linux_e_menu_HELP_TEXT e_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_E_menu_HELP_TEXT e_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses.  The demo uses the native linux driver for the HPS I2C."

//------------------------------------------------------------------------------
#define linux_T_menu_HELP_TEXT T_menu_HELP_TEXT \
"\n\n\
    The demo uses UIO drivers to map the HPS peripheral addresses that\n\
    it accesses."

//------------------------------------------------------------------------------
#define linux_c_menu_HELP_TEXT \
"Exit to the linux console."

//------------------------------------------------------------------------------
#define linux_m_menu_HELP_TEXT m_menu_HELP_TEXT

//------------------------------------------------------------------------------
#define linux_m5_menu_HELP_TEXT m5_menu_HELP_TEXT

//------------------------------------------------------------------------------
#define linux_m7_menu_HELP_TEXT m7_menu_HELP_TEXT

//------------------------------------------------------------------------------
#define linux_n_menu_HELP_TEXT n_menu_HELP_TEXT

//------------------------------------------------------------------------------
#define linux_j_menu_HELP_TEXT j_menu_HELP_TEXT

//------------------------------------------------------------------------------
#define linux_R_menu_HELP_TEXT \
"Execute the toybox reboot command, which will cold reset the HPS CPU."

//------------------------------------------------------------------------------
#define linux_P_menu_HELP_TEXT \
"Execute the toybox poweroff command, which will shutdown and halt the\n\
HPS CPU."

#endif  /* __LINUX_HELP_TEXT_H__ */
