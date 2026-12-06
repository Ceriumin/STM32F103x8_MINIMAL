
#include <stdint.h>
#include "systick.h"

#define REG(addr) (*(volatile uint32_t *)(addr))

#define RCC_APB2ENR REG(0x40021018U)
#define GPIOC_CRH   REG(0x40011004U)
#define GPIOC_ODR   REG(0x4001100CU)

void delay_ms(uint32_t ms)
{
    uint32_t start = s_ticks;

    while ((uint32_t)(s_ticks - start) < ms) {
        /* Wait for SysTick */
    }
}

int main(void)
{
    RCC_APB2ENR |= (1U << 4);

    GPIOC_CRH &= ~(0xFU << 20);
    GPIOC_CRH |=  (0x2U << 20);

    if (!systick_init(8000000 / 1000)) {
        while (1) {
        }
    }

    while (1) {
        GPIOC_ODR &= ~(1U << 13);  /* LED on */
        delay_ms(1000U);

        GPIOC_ODR |= (1U << 13);   /* LED off */
        delay_ms(1000U);
    }
}

