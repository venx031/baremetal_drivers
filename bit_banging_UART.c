// bit_banging_UART.c
//
#include <stdint.h>
// #include "stm32f411.h"

#define GPIOA_BASE_ADDR  0x40020000
#define GPIO_MODER   (* (volatile uint32_t *) (GPIOA_BASE_ADDR + 0x00))
#define GPIO_ODR    (* (volatile uint32_t *) (GPIOA_BASE_ADDR + 0x14))
#define GPIO_BSRR   (* (volatile uint32_t *) (GPIOA_BASE_ADDR + 0x18))
#define PIN0_MASK   (1 << 0)
#define SET_PA0     (1 << 0)
#define CLR_PA0     (1 << 16)

volatile uint8_t count = 0;

void uart_tx_byte(uint8_t data) 
{
   GPIO_BSRR = (1 << 16);
   for(volatile int i = 400; i > 0; i--);

   for(int b = 0; b < 8; b++) 
   {
    if (data & (1 << b))
     {
        GPIO_BSRR = SET_PA0;
    }
     else
     {
        GPIO_BSRR = CLR_PA0;
    }
    
    for(volatile int i = 400; i > 0; i--);
}
    
    GPIO_BSRR = (1 << 0);
    for(volatile int i = 400; i > 0; i--);
}

int main()
{
    GPIO_MODER = 0x1;
    while (1) 
    {
        uart_tx_byte(0x41);

        for(volatile int i = 0; i < 1000000; i++);
    }

    return 0;
}