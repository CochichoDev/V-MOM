#include <counter.h>
#include <utils.h>
#include <stdio.h>
#include <mem_prog.h>

uint16_t get_cycles(void (*execution)()) {
    uint16_t end;
    
    // Initialize the timer 1
    initCounter();
    execution();
    end = getCounter();
    destroyCounter();
    
    return end;
}

#if defined(STACK)
void print_stack(TOS tos, uint8_t n) {
    printf("TOS: %p\n", tos);
    printf("Asked length: %d\n", n);
    printf("Base stack address: %p\n", stack);
    printf("--------------------------STACK--------------------------\n");
    for(; n > 0; n--) {
        if ((tos - n+1) < stack)
            continue;
		if ((n-1) == 0)
			printf("0x%04x:\t%04x <- TOS\n", (tos-stack-n+1), *(tos-n+1));
		else
			printf("0x%04x:\t%04x\n", (tos-stack-n+1), *(tos-n+1));
    }
    printf("---------------------------------------------------------\n");
}

void print_names(uint8_t n) {
    printf("--------------------------NAMES--------------------------\n");
    for(; n > 0; n--) {
        printf("0x%04x:\t%04x\n", (n-1), *(names + n-1));
    }
    printf("---------------------------------------------------------\n");
}
#elif defined(REGISTER)
void print_registers(uint8_t n) {
    printf("***************************REG***************************\n");
    for(; n > 0; n--) {
        printf("0x%04x:\t%04x\n", (n-1), *(registers + n-1));
    }
    printf("*********************************************************\n");
}
#else
void print_stack(uint16_t acc, TOS tos, TOS bptr) {
    printf("Base stack address: %p\n", bptr);
    printf("Accumulator %d\n", acc);
    printf("--------------------------STACK--------------------------\n");
    for(int n = tos - bptr; n >= 0; n--) {
        if (n == tos - bptr)
			printf("0x%04x:\t%04x <- BPTR\n", (0), *(bptr));
        else if ((n) == 0)
			printf("0x%04x:\t%04x <- TOS\n", (tos - stack), *(tos));
		else
			printf("0x%04x:\t%04x\n", (tos - n - stack), *(tos - n));
    }
    printf("---------------------------------------------------------\n");
}
void print_names(uint16_t acc, TOS bptr) {
    printf("Base stack address: %p\n", names);
    printf("Accumulator %d\n", acc);
    printf("--------------------------NAMES--------------------------\n");
    for(int n = 10; n >= 0; n--) {
        if (n == 10)
			printf("0x%04x:\t%04x <- BPTR\n", 10, *(bptr));
        else if ((n) == 0)
			printf("0x%04x:\t%04x <- TOS\n", n, *(bptr + n));
		else
			printf("0x%04x:\t%04x\n", n, *(bptr + n));
    }
    printf("---------------------------------------------------------\n");
}
#endif

void print_program(PC pc, uint8_t n) {
    printf("**************************PROGM**************************\n");
            
    for(; n > 0; n--) {
        if ((pc - n+1) < prog)
            continue;
        if ((n-1) == 0)
            printf("0x%04x:\t%02x <- PC\n", (pc-prog-n+1), *(pc-n+1));
        else
            printf("0x%04x:\t%02x\n", (pc-prog-n+1), *(pc-n+1));
    }
    printf("*********************************************************\n");
}

void print_int(uint16_t n) {
    printf("**************************INTEG**************************\n");
    printf("INTERGER: %d\n", n);
    printf("*********************************************************\n");
}
