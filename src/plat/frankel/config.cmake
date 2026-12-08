#
# Copyright 2026, Beneficial AI Foundation
#
# SPDX-License-Identifier: GPL-2.0-only
#

declare_platform(frankel KernelPlatformFrankel PLAT_FRANKEL KernelSel4ArchAarch64)

if(KernelPlatformFrankel)

    declare_seL4_arch(aarch64)
    set(KernelArmCortexA520 ON)
    set(KernelArchArmV8a ON)
    set(KernelArmGicV3 ON)
    config_set(KernelARMPlatform ARM_PLAT "frankel")
    list(APPEND KernelDTSList "tools/dts/lga-b0.dts")
    list(APPEND KernelDTSList "src/plat/frankel/overlay-lga-b0.dts")
    declare_default_headers(
        TIMER_FREQUENCY 38400000
        MAX_IRQ 991
        NUM_PPI 32
        KERNEL_WCET 10u
        TIMER drivers/timer/arm_generic.h
        INTERRUPT_CONTROLLER arch/machine/gic_v3.h
    )
endif()

add_sources(
    DEP "KernelPlatformFrankel"
    CFILES src/arch/arm/machine/gic_v3.c src/arch/arm/machine/l2c_nop.c
)
