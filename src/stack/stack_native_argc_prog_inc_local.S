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

#define PC_PTR  X
#define PC_L    r26
#define PC_H    r27

#define CALL_L  r24
#define CALL_H  r25

#define ABS_BL  r22
#define ABS_BH  r23

#define INI_PL  r14
#define INI_PH  r15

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
        push    YL
        push    YH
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
        
        ldi     ABS_BL,     lo8(names)
        ldi     ABS_BH,     hi8(names)
        movw    BPTR_L,     ABS_BL

        ldi     CALL_L,     lo8(frames)
        ldi     CALL_H,     hi8(frames)

        ldi     ZH,         hi8(pm(op_table))

    op_head:
;       push r0
;       push r22
;       push r23
;       push r24
;       push r25
;       push r26
;       push r27
;       push r30
;       push r31
;       movw    r24,        PC_L
;       ldi     r22,        0x8
;       ldi     r23,        0x0
;       call    print_program
;       pop r31
;       pop r30
;       pop r27
;       pop r26
;       pop r25
;       pop r24
;       pop r23
;       pop r22
;       pop r0
; 
;       push r0
;       push r22
;       push r23
;       push r24
;       push r25
;       push r26
;       push r27
;       push r30
;       push r31
;       call    PREP_CALL
;       ldi     r25,        0x0
;       ldi     r24,        0xA
;       call    print_names
;       call    RECUP_CALL
;       pop r31
;       pop r30
;       pop r27
;       pop r26
;       pop r25
;       pop r24
;       pop r23
;       pop r22
;       pop r0

        ; Read the instruction (store it in the temporary register) and increments PC
        ld      ZL,         PC_PTR+
        ijmp

    end:
;       call    PREP_CALL
;       ldi     r25,        0x0
;       ldi     r24,        0xA
;       call    print_names
;       call    RECUP_CALL
;       pop    r4
;       pop    r3
;       pop    r2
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
        pop     YH
        pop     YL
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
    push    TEMP0                       ; Cycles: 2
    ; Least significative byte
    ld      TEMP0,     PC_PTR+          ; Cycles: 2
    push    TEMP0                       ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

alloc_local_op:                         ; TOTAL: 4
    rjmp    op_head                     ; Cycles: 2

ld_local_op:                            ; TOTAL: 15
    ; Get argument (local variable)
    movw    YL,     BPTR_L              ; Cycles: 1
    ld      TEMP0,  PC_PTR+             ; Cycles: 2
    lsl     TEMP0                       ; Cycles: 1
    ; Once again, stack aligned to 16 bits
    add     YL,     TEMP0               ; Cycles: 1
    ld      TEMP0,  Y+                  ; Cycles: 2
    ld      TEMP1,  Y                   ; Cycles: 2
    ; Store the variable on top of the stack
    push    TEMP1                       ; Cycles: 2
    push    TEMP0                       ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

st_local_op:                            ; TOTAL: 15
    ; Get argument (local variable)
    movw    YL,     BPTR_L              ; Cycles: 1
    ld      TEMP0,  PC_PTR+             ; Cycles: 2
    lsl     TEMP0                       ; Cycles: 1
    ; Since the stack is 8 bit aligned and all words are 16 bits long, every stack
    ; position is stack aligned, thus it's only needed 1 add
    add     YL,     TEMP0               ; Cycles: 1
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    st      Y+,     TEMP0               ; Cycles: 2
    st      Y,      TEMP1               ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

alloc_global_op:
    rjmp    op_head             ; Cycles: 2
ld_global_op:
    rjmp    op_head             ; Cycles: 2
st_global_op:
    rjmp    op_head             ; Cycles: 2

add_b_op:                               ; TOTAL: 16
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    pop     TEMP2                       ; Cycles: 2
    pop     TEMP3                       ; Cycles: 2
    add     TEMP0,  TEMP2               ; Cycles: 1
    adc     TEMP1,  TEMP3               ; Cycles: 1
    push    TEMP1                       ; Cycles: 2
    push    TEMP0                       ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

sub_b_op:
    rjmp    op_head             ; Cycles: 2

inc_op:                                 ; TOTAL: 12
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    subi    TEMP0,  0xFF                ; Cycles: 1
    sbci    TEMP1,  0xFF                ; Cycles: 1
    push    TEMP1                       ; Cycles: 2
    push    TEMP0                       ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

inc_local_op:                           ; TOTAL: 18
    ld      TEMP0,  PC_PTR+             ; Cycles: 2
    lsl     TEMP0                       ; Cycles: 1
    movw    YL,     BPTR_L              ; Cycles: 2
    add     YL,     TEMP0               ; Cycles: 1
    ld      TEMP0,  Y+                  ; Cycles: 2
    ld      TEMP1,  Y+                  ; Cycles: 2
    subi    TEMP0,  0xFF                ; Cycles: 1
    sbci    TEMP1,  0xFF                ; Cycles: 1
    st      -Y,     TEMP1               ; Cycles: 2
    st      -Y,     TEMP0               ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

and_b_op:                               ; TOTAL: 16
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    pop     TEMP2                       ; Cycles: 2
    pop     TEMP3                       ; Cycles: 2
    and     TEMP0,  TEMP2               ; Cycles: 1
    and     TEMP1,  TEMP3               ; Cycles: 1
    push    TEMP1                       ; Cycles: 2
    push    TEMP0                       ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

or_b_op:
    rjmp    op_head             ; Cycles: 2
    
cmp_eq_op:                              ; Total: 17 | 18
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    pop     TEMP2                       ; Cycles: 2
    pop     TEMP3                       ; Cycles: 2
    cp      TEMP0,      TEMP2           ; Cycles: 1
    cpc     TEMP1,      TEMP3           ; Cycles: 1
    push    __zero_reg__                ; Cycles: 2
    breq    cmp_end                     ; Cycles: 1 | 2
    push    __zero_reg__                ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_ne_op:
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    pop     TEMP2                       ; Cycles: 2
    pop     TEMP3                       ; Cycles: 2
    cp      TEMP0,      TEMP2           ; Cycles: 1
    cpc     TEMP1,      TEMP3           ; Cycles: 1
    push    __zero_reg__                ; Cycles: 2
    brne    cmp_end                     ; Cycles: 1 | 2
    push    __zero_reg__                ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_l_op:
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    pop     TEMP2                       ; Cycles: 2
    pop     TEMP3                       ; Cycles: 2
    cp      TEMP2,      TEMP0           ; Cycles: 1
    cpc     TEMP3,      TEMP1           ; Cycles: 1
    push    __zero_reg__                ; Cycles: 2
    brlt    cmp_end                     ; Cycles: 1 | 2
    push    __zero_reg__                ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_le_op:
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    pop     TEMP2                       ; Cycles: 2
    pop     TEMP3                       ; Cycles: 2
    cp      TEMP0,      TEMP2           ; Cycles: 1
    cpc     TEMP1,      TEMP3           ; Cycles: 1
    push    __zero_reg__                ; Cycles: 2
    brge    cmp_end                     ; Cycles: 1 | 2
    push    __zero_reg__                ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_g_op:
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    pop     TEMP2                       ; Cycles: 2
    pop     TEMP3                       ; Cycles: 2
    cp      TEMP0,      TEMP2           ; Cycles: 1
    cpc     TEMP1,      TEMP3           ; Cycles: 1
    push    __zero_reg__                ; Cycles: 2
    brlt    cmp_end                     ; Cycles: 1 | 2
    push    __zero_reg__                ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2
    
cmp_ge_op:
    pop     TEMP0                       ; Cycles: 2
    pop     TEMP1                       ; Cycles: 2
    pop     TEMP2                       ; Cycles: 2
    pop     TEMP3                       ; Cycles: 2
    cp      TEMP2,      TEMP0           ; Cycles: 1
    cpc     TEMP3,      TEMP1           ; Cycles: 1
    push    __zero_reg__                ; Cycles: 2
    brge    cmp_end                     ; Cycles: 1 | 2
    push    __zero_reg__                ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

cmp_end:
    push    __one_reg__                 ; Cycles: 2
    rjmp    op_head                     ; Cycles: 2

jmp_op:                                     ; TOTAL: 10
    pop     TEMP0                           ; Cycles: 2
    pop     TEMP1                           ; Cycles: 2
    ldi     PC_L,       lo8(prog)           ; Cycles: 1
    ldi     PC_H,       hi8(prog)           ; Cycles: 1
    add     PC_L,       TEMP0               ; Cycles: 1
    adc     PC_H,       TEMP1               ; Cycles: 1
    rjmp    op_head                         ; Cycles: 2

br_op:
    ; This routine uses the Z register as auxiliary (needed for SER)
    ; Get the argument
    ld      YL,      PC_PTR+                ; Cycles: 2
    ldi     YH,      0x0                    ; Cycles: 1
    ; The two lines below garantie correcteness even on a negative branch
    sbrc    YL,         7                   ; Cycles: 1 | 2
    ser     YH                              ; Cycles: 1
    add     PC_L,       YL                  ; Cycles: 1
    adc     PC_H,       YH                  ; Cycles: 1
    rjmp    op_head                         ; Cycles: 2

br_true_op:                                 ; TOTAL: 8
    ; Get boolean argument from top of the stack
    pop     TEMP0                           ; Cycles: 2
    pop     TEMP1                           ; Cycles: 2
    cp      TEMP0,      __one_reg__         ; Cycles: 1
    breq    br_op
    adiw    PC_L,       0x1                 ; Cycles: 2
    rjmp    op_head                         ; Cycles: 2
    
br_false_op:
    ; Get boolean argument from top of the stack
    pop     TEMP0                           ; Cycles: 2
    pop     TEMP1                           ; Cycles: 2
    cp      TEMP0,      __zero_reg__        ; Cycles: 1
    breq    br_op
    adiw    PC_L,       0x1                 ; Cycles: 2

    rjmp    op_head                         ; Cycles: 2

return_op:                                  ; TOTAL: 10
    ; The stack is aligned at 8 bits, so there is only the need to load the LSBs
    movw    YL,         CALL_L              ; Cycles: 1
    ld      BPTR_L,     -Y                  ; Cycles: 2
    ld      PC_L,       -Y                  ; Cycles: 2
    ld      PC_H,       -Y                  ; Cycles: 2
    movw    CALL_L,     YL                  ; Cycles: 1
    rjmp    op_head                         ; Cycles: 2

return1_op:                                 ; TOTAL: 19
    ; Store the top of the stack into the return position
    pop     TEMP0                           ; Cycles: 2
    pop     TEMP1                           ; Cycles: 2
    movw    YL,         BPTR_L              ; Cycles: 1
    st      Y+,         TEMP0               ; Cycles: 2
    st      Y+,         TEMP1               ; Cycles: 2

    ; The stack is aligned at 8 bits, so there is only the need to load the LSBs
    movw    YL,         CALL_L              ; Cycles: 1
    ld      BPTR_L,     -Y                  ; Cycles: 2
    ld      PC_L,       -Y                  ; Cycles: 2
    ld      PC_H,       -Y                  ; Cycles: 2
    movw    CALL_L,     YL                  ; Cycles: 1
    rjmp    op_head                         ; Cycles: 2

; Since the stack pointer is no longer shared this operation needs
; to know how many positions the base pointer will jump for the new
; function context. For this one will use the same call convention as
; the register base approach
rcall_op:                                   ; TOTAL: 21
    ; This routine uses the Z index register as 2 separate temporary registers
    ld      TEMP0,      PC_PTR+             ; Cycles: 2
    ; Load the argc argument
    ld      TEMP1,      PC_PTR+             ; Cycles: 2
    lsl     TEMP1                           ; Cycles: 1

    ; Store current PC
    movw    YL,         CALL_L              ; Cycles: 1
    st      Y+,         PC_H                ; Cycles: 2
    st      Y+,         PC_L                ; Cycles: 2
    st      Y+,         BPTR_L              ; Cycles: 2
    movw    CALL_L,     YL                  ; Cycles: 1

    ; Move base pointer to new stack frame
    add     BPTR_L,     TEMP1               ; Cycles: 1

    ; Load new PC
    ldi     YH,         0x0                 ; Cycles: 1
    sbrc    TEMP0,      7                   ; Cycles: 1 | 2
    ser     YH                              ; Cycles: 1
    add     PC_L,       TEMP0               ; Cycles: 1
    adc     PC_H,       YH                  ; Cycles: 1
    rjmp op_head                            ; Cycles: 2

call_op:                                    ; TOTAL: 21
	pop     TEMP0                           ; Cycles: 2
	pop     TEMP1                           ; Cycles: 2
    ld      TEMP2,      PC_PTR+             ; Cycles: 2
    lsl     TEMP2                           ; Cycles: 1

    ; Store current PC
    movw    YL,         CALL_L              ; Cycles: 1
    st      Y+,         PC_H                ; Cycles: 2
    st      Y+,         PC_L                ; Cycles: 2
    st      Y+,         BPTR_L              ; Cycles: 2
    movw    CALL_L,     YL                  ; Cycles: 1

    ; Move base pointer to new stack frame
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
