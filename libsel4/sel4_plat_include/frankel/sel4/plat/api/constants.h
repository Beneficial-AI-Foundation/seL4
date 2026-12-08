/*
 * Copyright 2026, Beneficial AI Foundation
 *
 * SPDX-License-Identifier: BSD-2-Clause
 */

#pragma once

#include <sel4/config.h>

/* The frankel (Pixel 10) uses a Tensor G5 SoC with
 * A520/A725/X4 big.LITTLE design.
 * TODO: Currently only A520 supported.
 */
#if defined(CONFIG_ARM_CORTEX_A520)
#include <sel4/arch/constants_cortex_a520.h>
#else
#error "unsupported core"
#endif
