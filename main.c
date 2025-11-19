#include <stdint.h>

#define APB2ENR    (*(volatile uint32_t*)0x40021018)
#define GPIOC_CRL  (*(volatile uint32_t*)0x40011000) 
#define GPIOC_CRH  (*(volatile uint32_t*)0x40011004) 
#define GPIOC_ODR  (*(volatile uint32_t*)0x4001100C)

void delay(volatile int count) {
    while(count--) {}
}

int main(void)
{
    APB2ENR |= (1 << 4);

    GPIOC_CRL = 0x11111111;
    GPIOC_CRH = 0x11111111;
    while (1) {
        GPIOC_ODR = 0xFFFF;  
        delay(500000);
        
        GPIOC_ODR = 0x0000;  
    }
}
