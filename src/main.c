// My own implementation of the communication protocol
#include <uart.h>
#include <menu.h>
#include <mem_prog.h>
#include <stdio.h>

int main(void) {
    // Always needed to assure serial communication
    uart_init();
    
    while(usr_opt());

    return 0;
}