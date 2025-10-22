#include <stdint.h>
#include <avr/interrupt.h>
#include <stdio.h>
#include <stdlib.h>

/*
*   Decription: Initializes a counter with a period of 0xFF/F_CPU
*   Params: off_cycles (uint8_t) -> indicates the number of cycles so that the counter increases
*   Return: - 
*/
void initCounter() {
    /*
    * TCCR1B: 0x81
    * TCNT1H: 0x85
    * TCNT1L: 0x84
    * This timer has the maximum prescaler
    */
__asm__ __volatile__ (
    "\
    cli\n\
    ; Activate the interruption in case of overflow\n\
    sts %4, %5\n\
    ; Resets the counter register\n\
    sts %3, __zero_reg__\n\
    sts %2, __zero_reg__\n\
    ; Set the clock source with the especified prescaler\n\
    sts %0, %1\n\
    sei\n\
    "
    : 
    : "M" (0x81), "r" ((1 << CS12)|(1 << CS10)), "M" (0x84), "M" (0x85), "M" (0x71), "r" ((1 << TOIE1))
);
}

uint16_t getCounter() {
    int counter = 0;

    /*
    * TCNT1L: 0x84
    * TCNT1H: 0x85
    */
__asm__ __volatile__ (
    "\
    lds %A0, %1\n\
    lds %B0, %2\n\
    "
    : "=e" (counter)
    : "M" (0x84), "M" (0x85)
);

    return counter;
}

void destroyCounter() {
__asm__ __volatile__ (
    "\
    cli\n\
    ; Activate the interruption in case of overflow\n\
    sts %1, __zero_reg__\n\
    ; Set the clock source with the especified prescaler\n\
    sts %0, __zero_reg__\n\
    sei\n\
    "
    :
    : "M" (0x81), "M" (0x71)
);
}

ISR(TIMER1_OVF_vect) {
    printf("Timer overflowed");
    exit(1);
}