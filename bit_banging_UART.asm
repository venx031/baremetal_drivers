.equ GPIOA_BASE,  0x40020000
.equ GPIO_ODR,    0x14
.equ GPIO_BSRR,   0x18
.equ PIN0_MASK,   (1 << 0)      @ Пина PA0
.equ SET_PA0,     (1 << 0)      @ Бит для установки в BSRR
.equ CLR_PA0,     (1 << 16)     @ Бит для сброса в BSRR (верхняя полуслово)

.syntax unified
.thumb
.section .text

.global uart_tx_byte

@ R0 - передаваемый байт
uart_tx_byte:
    push {r4-r6, lr}
    mov  r6, r0                 @ Сохраняем байт в R6
    ldr  r4, =GPIOA_BASE        @ Базовый адрес GPIOA
    ldr  r5, =PIN0_MASK         @ Маска пина (для логики)

    @ --- 1. СТАРТ-БИТ (0) ---
    ldr  r1, =CLR_PA0           @ Маска для сброса пина
    str  r1, [r4, #GPIO_BSRR]   @ PA0 -> 0
    bl   delay                  @ Задержка 1 бит-тайм

    @ --- 2. ДАННЫЕ (8 бит, LSB first) ---
    mov  r2, #8                 @ Счетчик бит
tx_loop:
    tst  r6, #1                 @ Проверяем младший бит
    ite  ne                     @ If-Then-Else блок (для Thumb-2)
    ldrne r1, =SET_PA0          @ Если бит=1, загружаем маску установки
    ldreq r1, =CLR_PA0          @ Если бит=0, загружаем маску сброса
    
    str  r1, [r4, #GPIO_BSRR]   @ Применяем к пину
    
    lsrs r6, r6, #1             @ Сдвиг байта вправо
    bl   delay                  @ Задержка 1 бит-тайм
    
    subs r2, r2, #1             @ Декремент счетчика
    bne  tx_loop

    @ --- 3. СТОП-БИТ (1) ---
    ldr  r1, =SET_PA0           @ Маска для установки пина
    str  r1, [r4, #GPIO_BSRR]   @ PA0 -> 1
    bl   delay                  @ Задержка 1 бит-тайм

    pop  {r4-r6, pc}

@ Пример простейшей задержки (нужно настроить под тактовую частоту)
delay:
    ldr  r3, =400               @ Константа для нужного Baudrate
delay_loop:
    subs r3, r3, #1
    bne  delay_loop
    bx   lr