.section .isr_vector
.word _estack
.word Reset_Handler

.section .text
Reset_Handler:
    ldr r0, =_estack
    mov sp, r0
    
    bl init_clock    @ Настройка частоты (100MHz для F411)
    bl init_uart     @ Настройка UART1 (PA9/PA10)
    bl init_flash    @ Разблокировка Flash (KEYR)

main_loop:
    bl uart_rx_byte  @ Ждем байт
    @ Здесь логика записи во Flash:
    @ 1. Стирание сектора (Erase)
    @ 2. Программирование (Program)
    b main_loop

jump_to_app:
    ldr r0, =0x08004000 @ Адрес начала приложения
    ldr r1, [r0]        @ Читаем новый MSP
    mov sp, r1
    ldr r1, [r0, #4]    @ Читаем Reset_Handler приложения
    bx r1               @ Прыжок