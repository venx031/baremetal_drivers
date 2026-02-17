// display_driver_SPI.c
//
#include <stdint.h>
// #include "stm32f411.h"

#define RCC_BASE    (* (volatile uint32_t *) 0x40023800)
#define RCC_AB1ENR   (* (volatile uint32_t *) (RCC_BASE + 0x30))
#define RCC_APB2ENR   (* (volatile uint32_t *) (RCC_BASE + 0x44))

#define GPIOA_BASE  (* (volatile uint32_t *) 0x40020000)
#define GPIO_MODER   (* (volatile uint32_t *) (GPIOA_BASE + 0x00))
#define GPIO_AFRL    (* (volatile uint32_t *) (GPIOA_BASE + 0x24))
#define GPIO_BSSR   (* (volatile uint32_t *) (GPIOA_BASE + 0x18))

#define SPI1_BASE   (* (volatile uint32_t *) 0x40013000)
#define SPI_CR1     (* (volatile uint32_t *) (SPI1_BASE + 0x00))
#define SPI_SR      (* (volatile uint32_t *) (SPI1_BASE + 0x08))
#define SPI_SEND(d) (* (volatile uint8_t *) (SPI1_BASE + 0x0C)) = (d)
#define Wait_SPI_BSY()  while (SPI_SR & (1 << 7))

void init_SPI1()
{
    RCC_AB1ENR |= (1 << 0); // Enabel GPIOA clock
    RCC_APB2ENR |= (1 << 12); // Enable SPI1 clock

    GPIO_MODER &= ~((0xF << 10)); // Clear PA5, PA7 mode
    GPIO_MODER |= (0xA << 10); // Set PA5, PA7 to Alternate Function mode (10)
    GPIO_AFRL &= ~((0xF << 20) | (0xF << 28)); // Clear AF for PA5, PA7
    GPIO_AFRL |= (0x5 << 20) | (0x5 << 28); // Set AF5 (SPI1) for PA5 and PA7

    SPI_CR1 = ((1 << 2) | (1 << 9) | (1 << 8)); // Master, CPOL=0, CPHA=0, FPCLK/2, 8-bit, SSM/SSI
    SPI_CR1 |= (1 << 6); // Enable SPI
    
}

void DrawPixel(uint8_t x, uint8_t y, uint8_t color)
{
    // 1. Set Column Address (CASET)
    volatile uint8_t column_address_command = 0x2A;

    // 2. Set Row Address (RASET)
    volatile uint8_t row_address_command = 0x2B;

    // 3. Write to RAM (RAMWR)
volatile uint8_t rarwwr_command = 0x2C;

    // 4. SPI_Send(color_high), SPI_Send(color_low)
    volatile uint8_t color_high = (color >> 8) & 0xFF;
    volatile uint8_t color_low = color & 0xFF;

    GPIO_BSSR = (1 << (0 + 16));

    GPIO_BSSR = (1 << (3 + 16));
    SPI_SEND(column_address_command);
    GPIO_BSSR = (1 << 3);
    SPI_SEND(x >> 8); // High byte of column
    SPI_SEND(x & 0xFF); // Low byte of column
    SPI_SEND(x >> 8); // High byte of row
    SPI_SEND(x & 0xFF); // Low byte of row
    Wait_SPI_BSY();

    GPIO_BSSR = (1 << (3 + 16));
    SPI_SEND(row_address_command);
    GPIO_BSSR = (1 << 3);

    SPI_SEND(y >> 8); // High byte of column
    SPI_SEND(y & 0xFF); // Low byte of column
    SPI_SEND(y >> 8); // High byte of row
    SPI_SEND(y & 0xFF); // Low byte of row
    Wait_SPI_BSY();

    GPIO_BSSR = (1 << (3 + 16));
    SPI_SEND(rarwwr_command);

    GPIO_BSSR = (1 << 3);
    SPI_SEND(color_high);
    SPI_SEND(color_low);
    
    GPIO_BSSR = (1 << 0);

}

int main()
{
    init_SPI1();
    DrawPixel(10, 10, 0xFF);
    DrawPixel(11, 10, 0xFF);
    DrawPixel(10, 11, 0xFF);
    DrawPixel(11, 11, 0xFF);
    
    while(1)
    {

    };

return 0;
}