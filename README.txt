Buildchain Tools:
- Compiler: avr-gcc
- Flash loader: avrdude

Notes Stack implementation:
- A stack and names structures ar being used in a 16 bit fashion (big enough to store void*)
- A switch case dispatch is the only one put in place right now
- Right now the jmp and call implementations only use one byte for the representation of the address to jump to (absolute) which means it's a good idea to keep the program to only 256 bytes at most
- The calling convention is simple: The caller must push all the arguments before pushing the callee's address and then perform the call. The callee is responsible for cleaning all the arguments out of the stack aswell as pushing the return value onto the stack before calling return.

Notes Register implementation:
- A register structure is being used to store 16 bit values
- A switch case dispatch is the only put in place