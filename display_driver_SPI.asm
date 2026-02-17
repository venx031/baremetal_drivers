; Адреса регистров
RCC_BASE    EQU 0x40023800
GPIOA_BASE  EQU 0x40020000
SPI1_BASE   EQU 0x40013000

Init_SPI1:
    ; 1. Включаем тактирование GPIOA и SPI1
    ldr r0, =RCC_BASE
    ldr r1, [r0, #0x30]          ; RCC_AHB1ENR
    orr r1, #(1 << 0)            ; GPIOA EN
    str r1, [r0, #0x30]
    
    ldr r1, [r0, #0x44]          ; RCC_APB2ENR
    orr r1, #(1 << 12)           ; SPI1 EN
    str r1, [r0, #0x44]

    ; 2. Настройка пинов PA5, PA7 (Alternate Function)
    ldr r0, =GPIOA_BASE
    ldr r1, [r0, #0x00]          ; MODER
    bic r1, #(0xF << 10)         ; Clear PA5, PA7
    orr r1, #(0xA << 10)         ; Set AF mode (10)
    str r1, [r0, #0x00]

    ldr r1, [r0, #0x24]          ; AFRL (Low)
    bic r1, #(0xF << 20)         ; Clear AF PA5
    bic r1, #(0xF << 28)         ; Clear AF PA7
    orr r1, #(0x5 << 20)         ; SPI1 AF5 for PA5
    orr r1, #(0x5 << 28)         ; SPI1 AF5 for PA7
    str r1, [r0, #0x24]

    ; 3. Конфигурация SPI1
    ldr r0, =SPI1_BASE
    ; CR1: Master, CPOL=0, CPHA=0, FPCLK/2, 8-bit, SSM/SSI
    ldr r1, =( (1 << 2) | (1 << 9) | (1 << 8) ) 
    str r1, [r0, #0x00]          ; SPI1_CR1
    
    ; Включение SPI
    orr r1, #(1 << 6)            ; SPE = 1
    str r1, [r0, #0x00]
    
    bx lr

    ; r0:x, r1:y, r2:color
DrawPixel:
    push {lr}
    ; 1. Установить Column Address (CASET)
    ; 2. Установить Row Address (RASET)
    ; 3. Запись в RAM (RAMWR)
    ; 4. SPI_Send(color_high), SPI_Send(color_low)
    pop {pc}

    SPI_SEND:
    ldr r1, =0x40013000          ; SPI1 Base
wait_txe:
    ldr r2, [r1, #0x08]          ; Читаем SR
    tst r2, #(1 << 1)            ; Проверка TXE (Буфер пуст?)
    beq wait_txe                 ; Если нет — ждем
    
    strb r0, [r1, #0x0C]         ; Пишем байт в DR
    
; Добавляем ожидание здесь, чтобы Си-код не побежал менять пины раньше времени
wait_bsy:
    ldr r2, [r1, #0x08]          ; Читаем SR
    tst r2, #(1 << 7)            ; Проверка BSY (SPI занят?)
    bne wait_bsy                 ; Если занят — ждем
    bx lr