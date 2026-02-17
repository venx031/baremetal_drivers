// DMA_driver.c
//
#include <stdint.h>
// #include "stm32f411.h"

#define RCC_AHB1ENR  (* (volatile uint32_t *) 0x40023830)
#define RCC_APB1ENR  (* (volatile uint32_t *) 0x40023840)

#define GPIOA_MODER  (* (volatile uint32_t *) 0x40020000)
#define GPIOA_AFRL   (* (volatile uint32_t *) 0x40020024)

#define USART2_BASE  (* (volatile uint32_t * ) 0x40004400)
#define USART2_BRR   (* (volatile uint32_t * ) (USART2_BASE + 0x08))
#define USART2_CR1   (* (volatile uint32_t * ) (USART2_BASE + 0x0C))
#define USART2_CR3   (* (volatile uint32_t * ) (USART2_BASE + 0x14))
#define UART2_DR     (* (volatile uint32_t * ) 0x40004404)

#define DMA1_BASE     (* (volatile uint32_t * ) 0x40026000)
#define DMA1_S6CR    (* (volatile uint32_t * ) (DMA1_BASE + 0xA0))
#define DMA1_S6PAR   (* (volatile uint32_t * ) (DMA1_BASE + 0xA4))
#define DMA1_S6M0AR  (* (volatile uint32_t * ) (DMA1_BASE + 0xA8))
#define DMA1_S6NDTR  (* (volatile uint32_t * ) (DMA1_BASE + 0xAc))

// #define Wait_DMA()  while (DMA & (1 << 0x10))


void start_driver() 
{
    static uint8_t buffer[15] = {0};

    RCC_AHB1ENR |= (1U << 21);
    RCC_APB1ENR |= (1U << 17);

    GPIOA_MODER &= ~(0x3 << 4);
    GPIOA_MODER |= (0x2 << 4);

    GPIOA_AFRL &= ~(0xF << 8);
    GPIOA_AFRL |= (0x7 << 8);

    USART2_BRR = 0x0683;
    USART2_CR1 |= (1 << 13) | (1 << 3);
    USART2_CR3 |= (1 << 7);

    DMA1_S6CR = 0;
    DMA1_S6PAR  = 0x40004404;
    DMA1_S6M0AR = (uint32_t)buffer;
    DMA1_S6NDTR = 15;

    DMA1_S6CR = ((0x4 << 25) | (1 << 10) | (1 << 6) | 1);

}

int main()
{
    start_driver();

    while(1);

return 0;
}
