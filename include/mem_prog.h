#include <cfg.h>

#ifndef ASSEMBLER
#include <stdint.h>
// Temporary memory space for program data
extern uint8_t prog[];
extern uint8_t prog_size;

// Memory reserved for the stack
#if defined(STACK)
extern uint16_t stack[64];
extern uint16_t names[64];
extern uint8_t frames[64];
#elif defined(REGISTER)
extern uint16_t registers[64];
extern uint16_t frames[64];
#else
extern uint16_t stack[128];
extern uint16_t names[64];
extern uint8_t frames[128];
#endif

#else
.extern prog
.extern prog_size
#if defined(STACK)
.extern stack
.extern names
.extern frames
#elif defined(REGISTER)
.extern registers
.extern frames
#else
.extern stack
.extern names
.extern frames
#endif

#endif
