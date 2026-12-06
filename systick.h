
#ifndef SYSTICK_H
#define SYSTICK_H

#include <stdint.h>

struct systick {
    volatile uint32_t CTRL;
    volatile uint32_t LOAD;
    volatile uint32_t VAL;
    volatile uint32_t CALIB;
};

#define SYSTICK ((struct systick *)0xE000E010U)

extern volatile uint32_t s_ticks;

int systick_init(uint32_t ticks);

void SysTick_Handler(void);

#endif

