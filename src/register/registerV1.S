; AVR ASSEMBLY
; RUNTIME REGISTER PROGRAM
; REGISTER DESCRIPTION:
; Z -> GENERAL PURPOSE REGISTER PAIR
; Y -> PC
; X -> CALL STACK
; R24-R25 -> BASE POINTER
; R22-R23 -> ABSOLUTE BASE POINTER
; R16-R17 -> ENTRY POINT OF PROGRAM
; R2, R3, R4 -> DEBUG PUPOSES
; R0, R18-R21 -> TEMP REGISTERS

#define ASSEMBLER
#include <mem_prog.h>
#include <utils.h>

#define __tmp_reg__ r0
#define __zero_reg__ r1

#define INIT_PL r14
#define INIT_PH r15

#define OP_ADL  r16
#define OP_ADH  r17

#define PC_L    r28
#define PC_H    r29
#define PC      Y

#define CALL_L  r26
#define CALL_H  r27
#define CALL    X

#define BP_L    r24
#define BP_H    r25

#define ABP_L   r22
#define ABP_H   r23


    .section .text
    .global exec
exec:
    init:
        ; Save all the callee save registers
        push    r1
        push    r14
        push    r15
        push    r16
        push    r17
        push    r28
        push    r29
;        push    r2
;        push    r3
;        push    r4

        ; Named registers' initialization
        ldi     PC_L,   lo8(prog) 
        ldi     PC_H,   hi8(prog) 
        movw    INIT_PL,PC_L
        ldi     BP_L,   lo8(registers) 
        ldi     BP_H,   hi8(registers) 
        ldi     CALL_L, lo8(frames)
        ldi     CALL_H, hi8(frames)
        movw    ABP_L,  BP_L
        ldi     OP_ADL, lo8(pm(op_table))
        ldi     OP_ADH, hi8(pm(op_table))

    op_head:
        ; For debug purposes print the registers
;        call    PREP_CALL
;        ldi     r25,    0x0
;        ldi     r24,    0x8
;        call    print_registers
;        call    RECUP_CALL 
;
;        call    PREP_CALL
;        movw    r24,    PC_L
;        ldi     r23,    0x0
;        ldi     r22,    0x5 
;        call    print_program
;        call    RECUP_CALL

        ; Read the instruction (store it in the temporary register) and increments PC
        ld      r0,     PC+
        movw    ZL,     OP_ADL
        add     ZL,     r0
        ijmp

    end:
;        movw    ZL,     BP_L
;        adiw    ZL,     0x06
;        ld      r18,    Z+
;        ld      r19,    Z
;        call    PREP_CALL
;        movw    r24,    r18
;        call    print_int
;        call    RECUP_CALL 
;        pop     r4
;        pop     r3
;        pop     r2
        pop     r29
        pop     r28
        pop     r17
        pop     r16
        pop     r15
        pop     r14
        pop     r1
        ret

.align 9
op_table:
    rjmp    ldi_local_op
    rjmp    ldi_global_op
    rjmp    mov_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    addi_op 
    nop
    nop
    nop
    rjmp    andi_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    br_eq_op
    rjmp    br_neq_op
    rjmp    br_l_op
    rjmp    br_le_op
    rjmp    br_g_op
    rjmp    br_ge_op
    rjmp    br_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    rjmp    call_op
    rjmp    return_op
    rjmp    end

ldi_local_op:
    ld      r0,     PC+
    lsl     r0
    movw    ZL,     BP_L
    add     ZL,     r0
    ; Optimizable
    ; adc     ZH,     __zero_reg__
    ld      r0,     PC+
    st      Z+,     r0
    ld      r0,     PC+
    st      Z,     r0
    rjmp    op_head

ldi_global_op:
    ld      r0,     PC+
    lsl     r0
    movw    ZL,     ABP_L
    add     ZL,     r0
    ; Optimizable
    ; adc     ZH,     __zero_reg__
    ld      r0,     PC+
    st      Z+,     r0
    ld      r0,     PC+
    st      Z,      r0
    ; Optimizable
    adiw    BP_L,   0x2
    rjmp    op_head

mov_op:
    ; Destination register's index stored in r0
    ld      r0,     PC+             ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    ; Source register's value stored in r18-r19
    ld      r20,    PC+             ; Cycles: 2
    lsl     r20                     ; Cycles: 2
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r20             ; Cycles: 1
    ; Optimizable (alignment to 8 bits of registers)
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r18,    Z+              ; Cycles: 2
    ld      r19,    Z+              ; Cycles: 2
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r0              ; Cycles: 1
    ; Optimizable (alignment)
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    st      Z+,     r18             ; Cycles: 2
    st      Z,      r19             ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

addi_op:                            ; TOTAL: 22
    ld      r0,     PC+             ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    ; Register R0 has the local virtual register to change
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r0              ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ; Z Register points to the correct register to alter
    ld      r18,    Z               ; Cycles: 2
    ldd     r19,    Z+1             ; Cycles: 2          
    ; R!8-R19 hold the value of the virtual register
    ld      r0,     PC+             ; Cycles: 2
    add     r18,    r0              ; Cycles: 1
    ld      r0,     PC+             ; Cycles: 2
    adc     r19,    r0              ; Cycles: 1
    ; R18-19 hold the final result of the sum
    st      Z+,     r18             ; Cycles: 2
    st      Z,      r19             ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2
    
andi_op:                            ; TOTAL: 22
    ld      r0,     PC+             ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    ; Register R0 has the local virtual register to change
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r0              ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ; Z Register points to the correct register to alter
    ld      r18,    Z               ; Cycles: 2
    ldd     r19,    Z+1             ; Cycles: 2          
    ; R!8-R19 hold the value of the virtual register
    ld      r0,     PC+             ; Cycles: 2
    and     r18,    r0              ; Cycles: 1
    ld      r0,     PC+             ; Cycles: 2
    and     r19,    r0              ; Cycles: 1
    ; R18-19 hold the final result of the sum
    st      Z+,     r18             ; Cycles: 2
    st      Z,      r19             ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

br_eq_op:                  
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      r18,    PC+             ; Cycles: 2
    lsl     r18                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r18             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r18,    Z+              ; Cycles: 2
    ld      r19,    Z               ; Cycles: 2
    ; Get second register to compare
    ld      r20,    PC+             ; Cycles: 2
    lsl     r20                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r20             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r20,    Z+              ; Cycles: 2
    ld      r21,    Z               ; Cycles: 2
    ; There is no need to worry about the zero flag because it gets propagated
    ; with the CPC operation
    cp      r20,    r18             ; Cycles: 1
    cpc     r21,    r19             ; Cycles: 1
    breq    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

br_neq_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      r18,    PC+             ; Cycles: 2
    lsl     r18                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r18             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r18,    Z+              ; Cycles: 2
    ld      r19,    Z               ; Cycles: 2
    ; Get second register to compare
    ld      r20,    PC+             ; Cycles: 2
    lsl     r20                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r20             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r20,    Z+              ; Cycles: 2
    ld      r21,    Z               ; Cycles: 2
    cp      r20,    r18             ; Cycles: 1
    cpc     r21,    r19             ; Cycles: 1
    brne    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2
    
br_l_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      r18,    PC+             ; Cycles: 2
    lsl     r18                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r18             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r18,    Z+              ; Cycles: 2
    ld      r19,    Z               ; Cycles: 2
    ; Get second register to compare
    ld      r20,    PC+             ; Cycles: 2
    lsl     r20                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r20             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r20,    Z+              ; Cycles: 2
    ld      r21,    Z               ; Cycles: 2
    cp      r18,    r20             ; Cycles: 1
    cpc     r19,    r21             ; Cycles: 1
    brlt    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

br_le_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      r18,    PC+             ; Cycles: 2
    lsl     r18                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r18             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r18,    Z+              ; Cycles: 2
    ld      r19,    Z               ; Cycles: 2
    ; Get second register to compare
    ld      r20,    PC+             ; Cycles: 2
    lsl     r20                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r20             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r20,    Z+              ; Cycles: 2
    ld      r21,    Z               ; Cycles: 2
    cp      r20,    r18             ; Cycles: 1
    cpc     r21,    r19             ; Cycles: 1
    brge    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

br_op:                                 ; TOTAL: 8 | 9
    ld      r0,     PC+             ; Cycles 2
    ; During phase 2 of branch is expected for the offset to be present in r0
    br_phase_2:
        cp      r0,     __zero_reg__    ; Cycles: 1
        brmi    br_sub                  ; Cycles: 1 | 2
        add     PC_L,   r0              ; Cycles: 1
        adc     PC_H,   __zero_reg__    ; Cycles: 1
        rjmp    op_head                 ; Cycles: 2
        
        br_sub:
            neg     r0                  ; Cycles: 1
            sub     PC_L,   r0          ; Cycles: 1
            sbc     PC_H,   __zero_reg__; Cycles: 1
            rjmp    op_head             ; Cycles: 2

br_g_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      r18,    PC+             ; Cycles: 2
    lsl     r18                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r18             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r18,    Z+              ; Cycles: 2
    ld      r19,    Z               ; Cycles: 2
    ; Get second register to compare
    ld      r20,    PC+             ; Cycles: 2
    lsl     r20                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r20             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r20,    Z+              ; Cycles: 2
    ld      r21,    Z               ; Cycles: 2
    cp      r20,    r18             ; Cycles: 1
    cpc     r21,    r19             ; Cycles: 1
    brlt    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

br_ge_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      r18,    PC+             ; Cycles: 2
    lsl     r18                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r18             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r18,    Z+              ; Cycles: 2
    ld      r19,    Z               ; Cycles: 2
    ; Get second register to compare
    ld      r20,    PC+             ; Cycles: 2
    lsl     r20                     ; Cycles: 1
    movw    ZL,     BP_L            ; Cycles: 1
    add     ZL,     r20             ; Cycles: 1
    ; Optimizable
    ; adc     ZH,     __zero_reg__    ; Cycles: 1
    ld      r20,    Z+              ; Cycles: 2
    ld      r21,    Z               ; Cycles: 2
    cp      r18,    r20             ; Cycles: 1
    cpc     r19,    r21             ; Cycles: 1
    brge    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

call_op:
    ; First recovering the arguments and increasing the PC is needed
    ; Arg1 is the offset of the new base pointer
    ld      r0,         PC+         ; Cycles: 2
    ; This line can be removed if the compiler already has knowledge of the architecture size
    lsl     r0                      ; Cycles: 1
    ; Arg2 is the final destination address
    ld      r18,        PC+         ; Cycles: 2
    ld      r19,        PC+         ; Cycles: 2
    ; Store the context of the current function execution
    st      CALL+,      PC_L        ; Cycles: 2
    st      CALL+,      PC_H        ; Cycles: 2
    st      CALL+,      BP_L        ; Cycles: 2
    st      CALL+,      BP_H        ; Cycles: 2
    ; Update base pointer and PC
    add     BP_L,       r0          ; Cycles: 1
    movw    PC_L,       INIT_PL     ; Cycles: 1
    add     PC_L,       r18         ; Cycles: 1
    ; May be optimizable depending on the max size of the code
    adc     PC_H,       r19         ; Cycles: 1
    rjmp    op_head                 ; Cycles: 2

return_op:
    ; Get the register to copy
    ld      r0,         PC+         ; Cycles: 2
    lsl     r0
    movw    ZL,         BP_L        ; Cycles: 1
    add     ZL,         r0          ; Cycles: 1
    ; Optimizable by alignment of the registers to 8 bit
    ; adc     ZH,         __zero_reg__; Cycles: 1
    ld      r18,        Z+          ; Cycles: 2
    ld      r19,        Z           ; Cycles: 2
    movw    Z,          BP_L        ; Cycles: 1
    st      Z+,         r18         ; Cycles: 2
    st      Z,          r19         ; Cycles: 2
    ; Recover old base pointer and old PC
    ld      BP_H,       -CALL       ; Cycles: 2
    ld      BP_L,       -CALL       ; Cycles: 2
    ld      PC_H,       -CALL       ; Cycles: 2
    ld      PC_L,       -CALL       ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2


PREP_CALL:
    ; Unfortunatly I have to sacrifice some registers to store the return address (they are not used either way)
    pop     r2
    pop     r3
    pop     r4
    push    r25
    push    r24
    push    r23
    push    r22
    push    r27
    push    r26
    push    r4
    push    r3
    push    r2
    ret

RECUP_CALL:
    pop     r2
    pop     r3
    pop     r4
    pop     r26
    pop     r27
    pop     r22
    pop     r23
    pop     r24
    pop     r25
    push    r4
    push    r3
    push    r2
    ret
