.data
message:    .ascii "DMA Transfer Complete!\r\n"
msg_len = . - message

// Секция кода
.text
.global _start

_start:
    // 1. Включаем тактирование GPIOA, UART2 и DMA1
    ldr r0, =0x40023830          @ RCC_AHB1ENR
    ldr r1, [r0]
    orr r1, r1, #0x00200001      @ DMA1EN (bit 21) + GPIOAEN (bit 0)
    str r1, [r0]

    ldr r0, =0x40023840          @ RCC_APB1ENR
    ldr r1, [r0]
    orr r1, r1, #0x00020000      @ USART2EN (bit 17)
    str r1, [r0]

    // 2. Настройка GPIOA (PA2 -> UART2_TX)
    ldr r0, =0x40020000          @ GPIOA_MODER
    ldr r1, [r0]
    bic r1, r1, #(0x3 << 4)      @ Сброс PA2
    orr r1, r1, #(0x2 << 4)      @ Альтернативная функция
    str r1, [r0]

    ldr r0, =0x40020024          @ GPIOA_AFRL
    ldr r1, [r0]
    bic r1, r1, #(0xF << 8)
    orr r1, r1, #(0x7 << 8)      @ AF7 (USART2)
    str r1, [r0]

    // 3. Настройка UART2
    ldr r0, =0x40004400          @ USART2_BASE
    mov r1, #0x0683              @ 9600 бод (при 16МГц)
    str r1, [r0, #0x08]          @ USART2_BRR
    
    mov r1, #0x2008              @ UE (bit 13) + TE (bit 3)
    str r1, [r0, #0x0C]          @ USART2_CR1
    
    mov r1, #0x80                @ DMAT (бит 7) - запрос DMA при передаче
    str r1, [r0, #0x10]          @ USART2_CR3

    // 4. Настройка DMA1 Stream 6
    ldr r0, =0x40026000 + 0x10*6 + 0x10 @ DMA1_S6CR (Base + Offset)
    
    mov r1, #0                   @ Сброс управления
    str r1, [r0]
wait_dma:
    ldr r1, [r0]                 @ Ждем, пока EN станет 0
    tst r1, #1
    bne wait_dma

    ldr r1, =message             @ Адрес памяти
    str r1, [r0, #0x0C]          @ DMA1_S6M0AR
    
    ldr r1, =0x40004404          @ Адрес UART2_DR
    str r1, [r0, #0x08]          @ DMA1_S6PAR
    
    mov r1, #msg_len             @ Количество байт
    str r1, [r0, #0x04]          @ DMA1_S6NDTR

    // Конфигурация управления: Channel 4, Memory Inc, Dir: M-to-P, EN
    ldr r1, =(0x4 << 25) | (1 << 10) | (1 << 6) | 1
    str r1, [r0]

loop:
    b loop                       @ Бесконечный цикл