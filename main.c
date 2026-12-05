#define REG(addr) (*(volatile unsigned int *)(addr))
#define RCC_APB2ENR REG(0x40021018)

#define GPIOC_CRH   REG(0x40011004)
#define GPIOC_ODR   REG(0x4001100C)

void delay(volatile unsigned int count){
    while(count--){
        __asm volatile ("nop");
    }
}

int main(void){
    RCC_APB2ENR |= (1 << 4);

    GPIOC_CRH &= ~(0XF << 20);
    GPIOC_CRH |= (0X2 << 20);

    while(1){
        GPIOC_ODR &= ~(1 << 13);
        delay(500000);
        GPIOC_ODR |= (1 << 13);
        delay(500000);
    }
}

