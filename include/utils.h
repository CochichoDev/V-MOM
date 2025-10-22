#ifndef ASSEMBLER
#include <stdint.h>
#include <runtime.h>
uint16_t get_cycles(void (*execution)());
#if defined(STACK)
void print_stack(TOS tos, uint8_t n);
#elif defined(ACCUMULATOR)
void print_stack(uint16_t acc, TOS tos, TOS bptr);
#endif
#ifndef ACCUMULATOR
void print_names(uint8_t n); 
void print_program(PC pc, uint8_t n);
void print_registers(uint8_t n);
void print_int(uint16_t n);
#endif
#else
.extern print_stack
.extern print_names
.extern print_program
.extern print_int
#endif
