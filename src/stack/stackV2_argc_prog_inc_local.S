; AVR ASSEMBLY
; RUNTIME STACK PROGRAM
; REGISTER DESCRIPTION:
; R0 -> ALWAYS STORES 1
; R1 -> ZERO REGISTER (ALWAYS STORES 0)
; R2-R4 -> TEMP REGISTERS FOR DEBUG PURPOSES
; R6-R9 -> TEMP REGISTERS FOR THE OPERATIONS
; R10-R11 -> BASE POINTER (FRAME DELIMITER)
; R12-R15 -> HOLD CONST ADDRESSES
; R16-R17 -> ACCUMULATOR
; R20-R21 -> BASE POINTER OF STACK
; R24-R25 -> CALL STACK
; Z -> GENERAL PURPOSE REGISTER PAIR Y -> PC
; X -> STACK

#define ASSEMBLER
#include <mem_prog.h>
#include <utils.h>

#define __one_reg__     r0
#define __zero_reg__    r1

#define PC_PTR  Y
#define PC_L    r28
#define PC_H    r29

#define STACK_PTR   X
#define STACK_L     r26
#define STACK_H     r27

#define CALL_L  r24
#define CALL_H  r25

#define ABS_BL  r22
#define ABS_BH  r23

#define INI_PL  r14
#define INI_PH  r15

#define OP_ADL  r12
#define OP_ADH  r13

#define BPTR_L  r10
#define BPTR_H  r11

#define TEMP0   r18
#define TEMP1   r19
#define TEMP2   r20
#define TEMP3   r21

.section .text
.global exec

exec:
    init:
        ; Save all the callee save registers
        push    PC_L
        push    PC_H
        push    r6
        push    r7
        push    r8
        push    r9
        push    r10
        push    r11
        push    r12
        push    r13
        push    r14
        push    r15
        push    r16
        push    r17
;       push    r2
;       push    r3
;       push    r4

        ; Initialize the registers values
        ldi     PC_L,         0x1
        mov     r0,           PC_L

        ldi     PC_L,       lo8(prog)
        ldi     PC_H,       hi8(prog)
        movw    INI_PL,     PC_L
        
        ldi     STACK_L,    lo8(stack)
        ldi     STACK_H,    hi8(stack)
        movw    ABS_BL,     STACK_L
        movw    BPTR_L,     STACK_L

        ldi     CALL_L,     lo8(pm(op_table))
        ldi     CALL_H,     hi8(pm(op_table))
        movw    OP_ADL,     CALL_L

        ldi     CALL_L,     lo8(frames)
        ldi     CALL_H,     hi8(frames)

    op_head:
;       call    PREP_CALL
;       movw    r24,        PC_L
;       ldi     r22,        0x8
;       ldi     r23,        0x0
;       call    print_program
;       call    RECUP_CALL
; 
;       call    PREP_CALL
;       movw    r24,        STACK_L
;       movw    r22,        BPTR_L
;       call    print_stack
;       call    RECUP_CALL

        ; Read the instruction (store it in the temporary register) and increments PC
        movw    ZL,         OP_ADL
        ld      ZL,         PC_PTR+
        ijmp

    end:
;       call    PREP_CALL
;       movw    r24,        STACK_L
;       movw    r22,        BPTR_L
;       call    print_stack
;       call    RECUP_CALL
;       pop     r4
;       pop     r3
;       pop     r2
        pop     r17
        pop     r16
        pop     r15
        pop     r14
        pop     r13
        pop     r12
        pop     r11
        pop     r10
        pop     r9
        pop     r8
        pop     r7
        pop     r6
        pop     PC_H
        pop     PC_L
        ret

.align 9
op_table:
    rjmp    ld_const_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    alloc_local_op
    rjmp    ld_local_op
    rjmp    st_local_op
    rjmp    alloc_global_op
    rjmp    ld_global_op
    rjmp    st_global_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    add_b_op
    rjmp    sub_b_op
    rjmp    inc_op
    rjmp    inc_local_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    and_b_op
    rjmp    or_b_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    cmp_eq_op
    rjmp    cmp_ne_op
    rjmp    cmp_l_op
    rjmp    cmp_le_op
    rjmp    cmp_g_op
    rjmp    cmp_ge_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    jmp_op
    rjmp    br_op
    rjmp    br_true_op
    rjmp    br_false_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    rcall_op
    rjmp    call_op
    rjmp    return_op
    rjmp    return1_op
    rjmp    end 

ld_const_op:                            ; TOTAL: 10
    ; Most significative byte
    ld      TEMP0,     PC_PTR+          ; Cycles: 2
    st      STACK_PTR+, TEMP0           ; Cycles: 2
    ; Least significative byte
    ld      TEMP0,     PC_PTR+          ; Cycles: 2
    st      STACK_PTR+, TEMP0           ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

alloc_local_op:                         ; TOTAL: 4
    ; Only updates the stack pointer with respect to its current value
    sbiw    STACK_PTR,  0x2             ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

ld_local_op:                            ; TOTAL: 15
    ; Get argument (local variable)
    movw    ZL,     BPTR_L              ; Cycles: 1
    ld      TEMP0,  PC_PTR+             ; Cycles: 2
    lsl     TEMP0                       ; Cycles: 1
    ; Once again, stack aligned to 16 bits
    add     ZL,     TEMP0               ; Cycles: 1
    ld      TEMP0,  Z+                  ; Cycles: 2
    ld      TEMP1,  Z                   ; Cycles: 2
    ; Store the variable on top of the stack
    st      STACK_PTR+, TEMP0           ; Cycles: 2
    st      STACK_PTR+, TEMP1           ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

st_local_op:                            ; TOTAL: 15
    ; Get argument (local variable)
    movw    ZL,     BPTR_L              ; Cycles: 1
    ld      TEMP0,  PC_PTR+             ; Cycles: 2
    lsl     TEMP0                          ; Cycles: 1
    ; Since the stack is 8 bit aligned and all words are 16 bits long, every stack
    ; position is stack aligned, thus it's only needed 1 add
    add     ZL,     TEMP0               ; Cycles: 1
    ld      TEMP0,  -STACK_PTR          ; Cycles: 2
    ld      TEMP1,  -STACK_PTR          ; Cycles: 2
    st      Z+,     TEMP1               ; Cycles: 2
    st      Z+,     TEMP0               ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

alloc_global_op:
    rjmp    op_head             ; Cycles: 2
ld_global_op:
    rjmp    op_head             ; Cycles: 2
st_global_op:
    rjmp    op_head             ; Cycles: 2

add_b_op:                               ; TOTAL: 16
    ld      TEMP0,  -STACK_PTR          ; Cycles: 2
    ld      TEMP1,  -STACK_PTR          ; Cycles: 2
    ld      TEMP2,  -STACK_PTR          ; Cycles: 2
    ld      TEMP3,  -STACK_PTR          ; Cycles: 2
    add     TEMP0,  TEMP2               ; Cycles: 1
    adc     TEMP1,  TEMP3               ; Cycles: 1
    st      STACK_PTR+, TEMP1           ; Cycles: 2
    st      STACK_PTR+, TEMP0           ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

sub_b_op:
    rjmp    op_head             ; Cycles: 2

inc_op:
    ld      TEMP0,  -STACK_PTR          ; Cycles: 2
    ld      TEMP1,  -STACK_PTR          ; Cycles: 2
    subi    TEMP0,  0xFF                ; Cycles: 1
    sbci    TEMP1,  0xFF                ; Cycles: 1
    st      STACK_PTR+, TEMP1           ; Cycles: 2
    st      STACK_PTR+, TEMP0           ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

; Because this implementation uses the stack to store variables
; these are in big endian form and so this function has to be different
inc_local_op:                           ; TOTAL: 18
    ld      TEMP0,  PC_PTR+             ; Cycles: 2
    lsl     TEMP0                       ; Cycles: 1
    movw    ZL,     BPTR_L              ; Cycles: 2
    add     ZL,     TEMP0               ; Cycles: 1
    ld      TEMP1,  Z+                  ; Cycles: 2
    ld      TEMP0,  Z+                  ; Cycles: 2
    subi    TEMP0,  0xFF                ; Cycles: 1
    sbci    TEMP1,  0xFF                ; Cycles: 1
    st      -Z,     TEMP0               ; Cycles: 2
    st      -Z,     TEMP1               ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

and_b_op:
    ld      TEMP0,  -STACK_PTR      ; Cycles: 2
    ld      TEMP1,  -STACK_PTR      ; Cycles: 2
    ld      TEMP2,  -STACK_PTR      ; Cycles: 2
    ld      TEMP3,  -STACK_PTR      ; Cycles: 2
    and     TEMP0,  TEMP2           ; Cycles: 1
    and     TEMP1,  TEMP3           ; Cycles: 1
    st      STACK_PTR+, TEMP1       ; Cycles: 2
    st      STACK_PTR+, TEMP0       ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

or_b_op:
    rjmp    op_head             ; Cycles: 2
    
cmp_eq_op:                              ; Total: 17 | 18
    ld      TEMP0,      -STACK_PTR      ; Cycles: 2
    ld      TEMP1,      -STACK_PTR      ; Cycles: 2
    ld      TEMP2,      -STACK_PTR      ; Cycles: 2
    ld      TEMP3,      -STACK_PTR      ; Cycles: 2
    cp      TEMP0,      TEMP2           ; Cycles: 1
    cpc     TEMP1,      TEMP3           ; Cycles: 1
    st      STACK_PTR+, __zero_reg__    ; Cycles: 2
    breq    cmp_end                     ; Cycles: 1 | 2
    st      STACK_PTR+, __zero_reg__    ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_ne_op:
    ld      TEMP0,      -STACK_PTR      ; Cycles: 2
    ld      TEMP1,      -STACK_PTR      ; Cycles: 2
    ld      TEMP2,      -STACK_PTR      ; Cycles: 2
    ld      TEMP3,      -STACK_PTR      ; Cycles: 2
    cp      TEMP0,      TEMP2           ; Cycles: 1
    cpc     TEMP1,      TEMP3           ; Cycles: 1
    st      STACK_PTR+, __zero_reg__    ; Cycles: 2
    brne    cmp_end                     ; Cycles: 1 | 2
    st      STACK_PTR+, __zero_reg__    ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_l_op:
    ld      TEMP0,      -STACK_PTR      ; Cycles: 2
    ld      TEMP1,      -STACK_PTR      ; Cycles: 2
    ld      TEMP2,      -STACK_PTR      ; Cycles: 2
    ld      TEMP3,      -STACK_PTR      ; Cycles: 2
    cp      TEMP2,      TEMP0           ; Cycles: 1
    cpc     TEMP3,      TEMP1           ; Cycles: 1
    st      STACK_PTR+, __zero_reg__    ; Cycles: 2
    brlt    cmp_end                     ; Cycles: 1 | 2
    st      STACK_PTR+, __zero_reg__     ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_le_op:
    ld      TEMP0,      -STACK_PTR      ; Cycles: 2
    ld      TEMP1,      -STACK_PTR      ; Cycles: 2
    ld      TEMP2,      -STACK_PTR      ; Cycles: 2
    ld      TEMP3,      -STACK_PTR      ; Cycles: 2
    cp      TEMP0,      TEMP2           ; Cycles: 1
    cpc     TEMP1,      TEMP3           ; Cycles: 1
    st      STACK_PTR+, __zero_reg__    ; Cycles: 2
    brge    cmp_end                     ; Cycles: 1 | 2
    st      STACK_PTR+, __zero_reg__     ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_g_op:
    ld      TEMP0,      -STACK_PTR      ; Cycles: 2
    ld      TEMP1,      -STACK_PTR      ; Cycles: 2
    ld      TEMP2,      -STACK_PTR      ; Cycles: 2
    ld      TEMP3,      -STACK_PTR      ; Cycles: 2
    cp      TEMP0,      TEMP2           ; Cycles: 1
    cpc     TEMP1,      TEMP3           ; Cycles: 1
    st      STACK_PTR+, __zero_reg__    ; Cycles: 2
    brlt    cmp_end                     ; Cycles: 1 | 2
    st      STACK_PTR+, __zero_reg__     ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2
    
cmp_ge_op:
    ld      TEMP0,      -STACK_PTR      ; Cycles: 2
    ld      TEMP1,      -STACK_PTR      ; Cycles: 2
    ld      TEMP2,      -STACK_PTR      ; Cycles: 2
    ld      TEMP3,      -STACK_PTR      ; Cycles: 2
    cp      TEMP2,      TEMP0           ; Cycles: 1
    cpc     TEMP3,      TEMP1           ; Cycles: 1
    st      STACK_PTR+, __zero_reg__    ; Cycles: 2
    brge    cmp_end                     ; Cycles: 1 | 2
    st      STACK_PTR+, __zero_reg__     ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_end:
    st      STACK_PTR+, __one_reg__     ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

jmp_op:                                     ; TOTAL: 10
    ld      TEMP0,      -STACK_PTR          ; Cycles: 2
    ld      TEMP1,      -STACK_PTR          ; Cycles: 2
    ldi     PC_L,       lo8(prog)           ; Cycles: 1
    ldi     PC_H,       hi8(prog)           ; Cycles: 1
    add     PC_L,       TEMP0               ; Cycles: 1
    adc     PC_H,       TEMP1               ; Cycles: 1
    rjmp    op_head                         ; Cycles: 2

br_op:
    ; This routine uses the Z register as auxiliary (needed for SER)
    ; Get the argument
    ld      ZL,      PC_PTR+             ; Cycles: 2
    ldi     ZH,      0x0                 ; Cycles: 1
    ; The two lines below garantie correcteness even on a negative branch
    sbrc    ZL,         7                   ; Cycles: 1 | 2
    ser     ZH                              ; Cycles: 1
    add     PC_L,       ZL                  ; Cycles: 1
    adc     PC_H,       ZH                  ; Cycles: 1
    rjmp    op_head                         ; Cycles: 2

br_true_op:                                 ; TOTAL: 8
    ; Get boolean argument from top of the stack
    ld      TEMP0,      -STACK_PTR          ; Cycles: 2
    ; Only the first byte matters. Save cycles with dec (STACK aligned 8 bits)
    dec     STACK_L                         ; Cycles: 1
    cp      TEMP0,      __one_reg__         ; Cycles: 1
    breq    br_op
    adiw    PC_L,       0x1                 ; Cycles: 2
    rjmp    op_head                         ; Cycles: 2
    
br_false_op:
    ; Get boolean argument from top of the stack
    ld      TEMP0,      -STACK_PTR          ; Cycles: 2
    ; Only the first byte matters. Save cycles with dec (STACK aligned 8 bits)
    dec     STACK_L                         ; Cycles: 1
    cp      TEMP0,      __zero_reg__        ; Cycles: 1
    breq    br_op
    adiw    PC_L,       0x1                 ; Cycles: 2

    rjmp    op_head                         ; Cycles: 2

return_op:
    ; Recover stack pointer
    movw    STACK_PTR,  BPTR_L              ; Cycles: 1
    ; The stack is aligned at 8 bits, so there is only the need to load the LSBs
    movw    ZL,         CALL_L              ; Cycles: 1
    ld      BPTR_L,     -Z                  ; Cycles: 2
    ld      PC_L,       -Z                  ; Cycles: 2
    ld      PC_H,       -Z                  ; Cycles: 2
    movw    CALL_L,     ZL                  ; Cycles: 1
    rjmp    op_head                         ; Cycles: 2

return1_op:                                 ; TOTAL: 20
    ; Store the top of the stack into the return position
    ld      TEMP0,      -STACK_PTR          ; Cycles: 2
    ld      TEMP1,      -STACK_PTR          ; Cycles: 2
    movw    ZL,         BPTR_L              ; Cycles: 1
    st      Z+,         TEMP1               ; Cycles: 2
    st      Z+,         TEMP0               ; Cycles: 2

    ; Recover stack pointer
    movw    STACK_L,    ZL                  ; Cycles: 1

    ; The stack is aligned at 8 bits, so there is only the need to load the LSBs
    movw    ZL,         CALL_L              ; Cycles: 1
    ld      BPTR_L,     -Z                  ; Cycles: 2
    ld      PC_L,       -Z                  ; Cycles: 2
    ld      PC_H,       -Z                  ; Cycles: 2
    movw    CALL_L,     ZL                  ; Cycles: 1
    rjmp    op_head                         ; Cycles: 2

rcall_op:                                   ; TOTAL: 22
    ; This routine uses the Z index register as 2 separate temporary registers
    ld      TEMP0,      PC_PTR+             ; Cycles: 2
    ; Load the argc argument
    ld      TEMP1,      PC_PTR+             ; Cycles: 2
    lsl     TEMP1                           ; Cycles: 1

    ; Store current PC
    movw    ZL,         CALL_L              ; Cycles: 1
    st      Z+,         PC_H                ; Cycles: 2
    st      Z+,         PC_L                ; Cycles: 2
    st      Z+,         BPTR_L              ; Cycles: 2
    movw    CALL_L,     ZL                  ; Cycles: 1

    ; Move base pointer to new stack frame
    movw    BPTR_L,     STACK_L             ; Cycles: 1
    sub     BPTR_L,     TEMP1               ; Cycles: 1

    ; Load new PC
    ldi     ZH,         0x0                 ; Cycles: 1
    sbrc    TEMP0,      7                   ; Cycles: 1 | 2
    ser     ZH                              ; Cycles: 1
    add     PC_L,       TEMP0               ; Cycles: 1
    adc     PC_H,       ZH                  ; Cycles: 1
    rjmp op_head                            ; Cycles: 2

call_op:                                    ; TOTAL: 22
	ld      TEMP0,      -STACK_PTR          ; Cycles: 2
	ld      TEMP1,      -STACK_PTR          ; Cycles: 2
    ld      TEMP2,      PC_PTR+             ; Cycles: 2
    lsl     TEMP2                           ; Cycles: 1

    ; Store current PC
    movw    ZL,         CALL_L              ; Cycles: 1
    st      Z+,         PC_H                ; Cycles: 2
    st      Z+,         PC_L                ; Cycles: 2
    st      Z+,         BPTR_L              ; Cycles: 2
    movw    CALL_L,     ZL                  ; Cycles: 1

    ; Move base pointer to new stack frame
    movw    BPTR_L,     STACK_L             ; Cycles: 1
    sub     BPTR_L,     TEMP2               ; Cycles: 1

    ; Load new PC
    movw    PC_L,       INI_PL              ; Cycles: 1
    add     PC_L,       TEMP0               ; Cycles: 1
    adc     PC_H,       TEMP1               ; Cycles: 1
    rjmp op_head                            ; Cycles: 2


PREP_CALL:
; Unfortunatly I have to sacrifice some registers to store the return address (they are not used either way)
    pop r2
    pop r3
    pop r4

    push r0
    push r22
    push r23
    push r24
    push r25
    push r26
    push r27
    push r30
    push r31
    push r4
    push r3
    push r2
    ret

RECUP_CALL:
    pop r2
    pop r3
    pop r4
    pop r31
    pop r30
    pop r27
    pop r26
    pop r25
    pop r24
    pop r23
    pop r22
    pop r0

    push r4
    push r3
    push r2
    ret
