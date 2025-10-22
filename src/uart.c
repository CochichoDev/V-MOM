#define BAUD 115200

#include <util/setbaud.h>
#include <avr/io.h>
#include <uart.h>

void uart_init(void) {
    UBRR0L = UBRRL_VALUE;
    UBRR0H = UBRRH_VALUE;

#if USE_2X
    UCSR0A |= (1 << U2X0);
#else
    UCSR0A &= ~(1 << U2X0);
#endif
    
    UCSR0B |= (1 << TXEN0) | (1 << RXEN0);      // Enables transmiter and receiver
    UCSR0C |= (1 << UCSZ00) | (1 << UCSZ01);    // Enables 8-bit data transmition

    static FILE uart_in = FDEV_SETUP_STREAM(NULL, uart_getchar, _FDEV_SETUP_READ);
    static FILE uart_out = FDEV_SETUP_STREAM(uart_putchar, NULL, _FDEV_SETUP_WRITE);

    stdin = &uart_in;
    stdout = &uart_out;
}

int uart_putchar(char c, FILE *stream) {
    // Wait until USART Register is empty
    while(!(UCSR0A & (1 << UDRE0)));
    UDR0 = c;
    if(c == '\n')
        uart_putchar('\r', stream);
    return 0;   // Success
}

int uart_getchar(FILE *stream) {
    // Wait until USART Register has something to read
    while(!(UCSR0A & (1 << RXC0)));
    return UDR0;
}