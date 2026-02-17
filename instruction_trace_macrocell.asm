.equ ITM_STIM0, 0xE0000000
.equ ITM_TER,   0xE0000E00
.equ ITM_TCR,   0xE0000E80
.equ DHCSR,     0xE000EDF0

.section .text

// 1. Инициализация ITM
init_itm:
    ldr r0, =ITM_TCR
    ldr r1, [r0]
    orr r1, r1, #1          // Устанавливаем ITMENA (разрешаем ITM)
    str r1, [r0]

    ldr r0, =ITM_TER
    mov r1, #1              // Разрешаем Stimulus Port 0
    str r1, [r0]
    bx lr

// 2. Функция вывода одного символа (в R0)
send_char:
    ldr r1, =ITM_STIM0
check_ready:
    ldr r2, [r1]            // Читаем состояние порта
    tst r2, #1              // Проверяем бит готовности (FIFOREADY)
    beq check_ready         // Ждем, если занято
    
    strb r0, [r1]           // Пишем байт в порт 0
    bx lr