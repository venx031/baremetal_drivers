// instruction_trace_macrocell.c
//
#include <stdint.h>
// #include <stm32f411.h>

#define ITM_STIM0 (* (volatile uint32_t *) 0xE0000000)
#define ITM_TER   (* (volatile uint32_t *) 0xE0000E00)
#define ITM_TCR   (* (volatile uint32_t *) 0xE0000E80)
#define DHCSR     (* (volatile uint32_t *) 0xE000EDF0)

void init_itm()
{
    ITM_TCR |= (1 << 0);
    ITM_TER |= (1 << 0);
}

void send_char()
{
    uint8_t my_char = 'c';

    if (DHCSR & 1)
    {
    while( (ITM_STIM0 & 1) == 0 );
    ITM_STIM0 = my_char;
    }
}

int main()
{
    init_itm();
    send_char('A');

    while(1);
}