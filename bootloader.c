// bootloader.c
//
#include <stdint.h>

#define RCC_BASE    0x40023800UL
#define RCC_AHB1ENR (* (volatile uint32_t *) (RCC_BASE + 0x30) )
#define RCC_APB2ENR (* (volatile uint32_t *) (RCC_BASE + 0x44) )

#define FLASH_R_BASE    0x40023C00UL
#define FLASH_KEYR  (* (volatile uint32_t *) (FLASH_R_BASE + 0x04) )
#define FLASH_SR    (* (volatile uint32_t *) (FLASH_R_BASE + 0x0c) )
#define FLASH_CR    (* (volatile uint32_t *) (FLASH_R_BASE + 0x10) )

#define UART1_BASE  0x40011000UL
#define UART1_SR    (* (volatile uint32_t *) (UART1_BASE + 0x00) )
#define UART1_DR    (* (volatile uint32_t *) (UART1_BASE + 0x04) )
#define UART1_BRR   (* (volatile uint32_t *) (UART1_BASE + 0x08) )
#define UART1_CR1    (* (volatile uint32_t *) (UART1_BASE + 0x0c) )

#define GPIOA_BASE  0x40020000UL
#define GPIOA_MODER (* (volatile uint32_t *) (GPIOA_BASE + 0x00) )
#define GPIOA_AFRH  (* (volatile uint32_t *) (GPIOA_BASE + 0x24) )


void Reset_Handler()
{
    RCC_AHB1ENR |= (1U << 0);

    GPIOA_MODER &= ~((3U << (9 * 2)) | (3U << (10 * 2)));
    GPIOA_MODER |= (2U << (9 * 2)) | (2U << (10 * 2));
    GPIOA_AFRH &= ~((0xFU << ((9 - 8) * 4)) | (0xFU << ((10 - 8) * 4)));
    GPIOA_AFRH |= (7U << ((9 - 8) * 4)) | (7U << ((10 - 8) * 4));
    
    RCC_APB2ENR |= (1U << 4);
    UART1_BRR = 0x8B;
    
    FLASH_KEYR = 0x45670123;
    FLASH_KEYR = 0xCDEF89AB;

    while(FLASH_SR & (1U << 16));

    FLASH_CR |= (1U << 0);
    UART1_CR1 |= (1U << 13) | (1U << 3) | (1U << 2);

}

int main()
{
    Reset_Handler();

    uint32_t app_stack_ptr = * (volatile uint32_t *)(0x08004000);
    uint32_t reset_handler_adress = *(volatile uint32_t *)(0x08004000+4);

    __asm volatile ("msr msp, %0" : : "r" (app_stack_ptr) : );

    void (*app_reset)(void) = (void (*) (void))reset_handler_adress;
    app_reset();

return 0;
}