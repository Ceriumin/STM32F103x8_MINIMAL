
#include "systick.h"

volatile uint32_t s_ticks = 0;

int systick_init(uint32_t ticks)
{
    if (ticks == 0U || ticks > 0x1000000U) {
        return 0;
    }

    s_ticks = 0U;

    SYSTICK->LOAD = ticks - 1U;
    SYSTICK->VAL  = 0U;
    SYSTICK->CTRL = (1U << 0) |
                    (1U << 1) |
                    (1U << 2);

    return 1;
}

void SysTick_Handler(void)
{
    s_ticks++;
}

