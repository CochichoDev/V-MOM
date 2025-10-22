#include <uart.h>
#include <menu.h>
#include <utils.h>
#include <runtime.h>

#include <string.h>

bool usr_opt() {
    char buffer[10];
    printf("What do you wish to perform?\n(type help for more info)\n");
    fgets(buffer, sizeof(buffer), stdin);

    if (!strncmp(strlwr(buffer), "help", 4)) {
        printf("run -> Run program in memory\n");
        printf("test -> Run the program in debug mode\n");
        printf("upload -> Uploads a new program, replacing the existing one\n");
        printf("quit -> Quits the VM\n");
    } else if(!strncmp(strlwr(buffer), "upload", 6)) {
        printf("Input the new program\n");
        int c;
        while((c = uart_getchar(NULL))) {
            uart_putchar(c, NULL);
        }
    } else if(!strncmp(strlwr(buffer), "run", 3)) {
        //exec(true);
        exec();
    } else if(!strncmp(strlwr(buffer), "test", 3)) {
        uint16_t n_cycles = get_cycles(exec);
        printf("The program took %u x 1024 cycles to run\n", n_cycles);
    } else if(!strncmp(strlwr(buffer), "quit", 4)) {
        return false;
    }
    

    return true;
}
