; AVR ASSEMBLY

; THIS IS THE RUNTIME CODE FOR THE REGISTER-BASED IMPLEMENTATION OF THE VIRTUAL MACHINE
; BE AWARE WHENEVER DEBUGGING THE VM CAUSE SOME REGISTERS MIGHT BE OVERRIDEN

; REGISTER DESCRIPTION:
; Y -> HOLDS THE OPTABLE ADDRESS
; Y -> PC
; Y -> GENERAL PURPOSE REGISTER PAIR
; R24-R25 -> BASE POINTER
; R22-R23 -> ABSOLUTE BASE POINTER
; R16-R17 -> ENTRY POINT OF PROGRAM
; R2, R3, R4 -> DEBUG PUPOSES
; R0, TEMP0-TEMP3 -> TEMP REGISTERS

#define ASSEMBLER
#include <mem_prog.h>
#include <utils.h>

#define __tmp_reg__ r0
#define __zero_reg__ r1

#define INIT_PL r14
#define INIT_PH r15

#define CALL_L  r16
#define CALL_H  r17

#define TEMP0   r18
#define TEMP1   r19
#define TEMP2   r20
#define TEMP3   r21

#define PC_L    r26
#define PC_H    r27
#define PC      X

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
;       push    r2
;       push    r3
;       push    r4

        ; Named registers' initialization
        ldi     PC_L,   lo8(prog) 
        ldi     PC_H,   hi8(prog) 
        movw    INIT_PL,PC_L
        ldi     BP_L,   lo8(registers) 
        ldi     BP_H,   hi8(registers) 
        ldi     CALL_L, lo8(frames)
        ldi     CALL_H, hi8(frames)
        movw    ABP_L,  BP_L
        ldi     ZH,     hi8(pm(op_table))

    op_head:
        ; For debug purposes print the registers
;       call    PREP_CALL
;       ldi     r25,    0x0
;       ldi     r24,    0x8
;       call    print_registers
;       call    RECUP_CALL 
;  
;       call    PREP_CALL
;       movw    r24,    PC_L
;       ldi     r23,    0x0
;       ldi     r22,    0x5 
;       call    print_program
;       call    RECUP_CALL

        ; Read the instruction (store it in the temporary register) and increments PC
        ld      ZL,     PC+                 ; Cycles: 2
        ijmp                                ; Cycles: 2

    end:
;       movw    YL,     BP_L
;       adiw    YL,     0x06
;       ld      TEMP0,    Y+
;       ld      TEMP1,    Y
;       call    PREP_CALL
;       movw    r24,    TEMP0
;       call    print_int
;       call    RECUP_CALL 
;
;       pop     r4
;       pop     r3
;       pop     r2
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
    rjmp    inc_op
    rjmp    dec_op
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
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

ldi_local_op:                       ; TOTAL: 15
    ld      r0,     PC+             ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     r0              ; Cycles: 1
    ld      r0,     PC+             ; Cycles: 2
    st      Y+,     r0              ; Cycles: 2
    ld      r0,     PC+             ; Cycles: 2
    st      Y,     r0               ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

ldi_global_op:                      ; TOTAL: 17
    ld      r0,     PC+             ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    movw    YL,     ABP_L           ; Cycles: 1
    add     YL,     r0              ; Cycles: 1
    ld      r0,     PC+             ; Cycles: 2
    st      Y+,     r0              ; Cycles: 2
    ld      r0,     PC+             ; Cycles: 2
    st      Y,      r0              ; Cycles: 2
    ; Optimizable
    adiw    BP_L,   0x2             ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

mov_op:                             ; TOTAL: 22
    ; Destination register's index stored in r0
    ld      r0,     PC+             ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    ; Source register's value stored in TEMP0-TEMP1
    ld      TEMP2,    PC+           ; Cycles: 2
    lsl     TEMP2                   ; Cycles: 2
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP2           ; Cycles: 1
    ld      TEMP0,  Y+              ; Cycles: 2
    ld      TEMP1,  Y+              ; Cycles: 2
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     r0              ; Cycles: 1
    st      Y+,     TEMP0           ; Cycles: 2
    st      Y,      TEMP1           ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

addi_op:                            ; TOTAL: 21
    ld      r0,     PC+             ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    ; Register R0 has the local virtual register to change
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     r0              ; Cycles: 1
    ; Y Register points to the correct register to alter
    ld      TEMP0,  Y               ; Cycles: 2
    ldd     TEMP1,  Y+1             ; Cycles: 2          
    ; R!8-TEMP1 hold the value of the virtual register
    ld      r0,     PC+             ; Cycles: 2
    add     TEMP0,  r0              ; Cycles: 1
    ld      r0,     PC+             ; Cycles: 2
    adc     TEMP1,  r0              ; Cycles: 1
    ; TEMP0-19 hold the final result of the sum
    st      Y+,     TEMP0           ; Cycles: 2
    st      Y,      TEMP1           ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2
    
andi_op:                            ; TOTAL: 21
    ld      r0,     PC+             ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    ; Register R0 has the local virtual register to change
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     r0              ; Cycles: 1
    ; Y Register points to the correct register to alter
    ld      TEMP0,  Y               ; Cycles: 2
    ldd     TEMP1,  Y+1             ; Cycles: 2          
    ; R!8-TEMP1 hold the value of the virtual register
    ld      r0,     PC+             ; Cycles: 2
    and     TEMP0,  r0              ; Cycles: 1
    ld      r0,     PC+             ; Cycles: 2
    and     TEMP1,  r0              ; Cycles: 1
    ; TEMP0-19 hold the final result of the sum
    st      Y+,     TEMP0           ; Cycles: 2
    st      Y,      TEMP1           ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

inc_op:                             ; TOTAL: 18
    ; Get the register as argument
    ld      TEMP0,  PC+             ; Cycles: 2
    lsl     TEMP0                   ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 2
    add     YL,     TEMP0           ; Cycles: 1
    ; Update increment the value
    ld      TEMP0,  Y               ; Cycles: 2
    ldd     TEMP1,  Y+1             ; Cycles: 2
    subi    TEMP0,  0xFF            ; Cycles: 1
    sbci    TEMP1,  0xFF            ; Cycles: 1
    ; Store the result
    st      Y+,     TEMP0           ; Cycles: 2
    st      Y,      TEMP1           ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

dec_op:                             ; TOTAL: 18
    ; Get the register as argument
    ld      TEMP0,  PC+             ; Cycles: 2
    lsl     TEMP0                   ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 2
    add     YL,     TEMP0           ; Cycles: 1
    ; Update increment the value
    ld      TEMP0,  Y               ; Cycles: 2
    ldd     TEMP1,  Y+1             ; Cycles: 2
    subi    TEMP0,  0x1             ; Cycles: 1
    sbci    TEMP1,  0x0             ; Cycles: 1
    ; Store the result
    st      Y+,     TEMP0           ; Cycles: 2
    st      Y,      TEMP1           ; Cycles: 2
    rjmp    op_head                 ; Cycles: 2

br_eq_op:                           ; Cycles: 25 | 26
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      TEMP0,  PC+             ; Cycles: 2
    lsl     TEMP0                   ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP0           ; Cycles: 1
    ld      TEMP0,    Y+            ; Cycles: 2
    ld      TEMP1,    Y             ; Cycles: 2
    ; Get second register to compare
    ld      TEMP2,    PC+           ; Cycles: 2
    lsl     TEMP2                   ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP2           ; Cycles: 1
    ld      TEMP2,    Y+            ; Cycles: 2
    ld      TEMP3,    Y             ; Cycles: 2
    ; There is no need to worry about the zero flag because it gets propagated
    ; with the CPC operation
    cp      TEMP2,    TEMP0         ; Cycles: 1
    cpc     TEMP3,    TEMP1         ; Cycles: 1
    breq    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

br_neq_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      TEMP0,    PC+             ; Cycles: 2
    lsl     TEMP0                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP0             ; Cycles: 1
    ld      TEMP0,    Y+              ; Cycles: 2
    ld      TEMP1,    Y               ; Cycles: 2
    ; Get second register to compare
    ld      TEMP2,    PC+             ; Cycles: 2
    lsl     TEMP2                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP2             ; Cycles: 1
    ld      TEMP2,    Y+              ; Cycles: 2
    ld      TEMP3,    Y               ; Cycles: 2
    cp      TEMP2,    TEMP0             ; Cycles: 1
    cpc     TEMP3,    TEMP1             ; Cycles: 1
    brne    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2
    
br_l_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      TEMP0,    PC+             ; Cycles: 2
    lsl     TEMP0                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP0             ; Cycles: 1
    ld      TEMP0,    Y+              ; Cycles: 2
    ld      TEMP1,    Y               ; Cycles: 2
    ; Get second register to compare
    ld      TEMP2,    PC+             ; Cycles: 2
    lsl     TEMP2                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP2             ; Cycles: 1
    ld      TEMP2,    Y+              ; Cycles: 2
    ld      TEMP3,    Y               ; Cycles: 2
    cp      TEMP0,    TEMP2             ; Cycles: 1
    cpc     TEMP1,    TEMP3             ; Cycles: 1
    brlt    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

br_le_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      TEMP0,    PC+             ; Cycles: 2
    lsl     TEMP0                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP0             ; Cycles: 1
    ; Optimizable
    ; adc     YH,     __zero_reg__    ; Cycles: 1
    ld      TEMP0,    Y+              ; Cycles: 2
    ld      TEMP1,    Y               ; Cycles: 2
    ; Get second register to compare
    ld      TEMP2,    PC+             ; Cycles: 2
    lsl     TEMP2                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP2             ; Cycles: 1
    ; Optimizable
    ; adc     YH,     __zero_reg__    ; Cycles: 1
    ld      TEMP2,    Y+              ; Cycles: 2
    ld      TEMP3,    Y               ; Cycles: 2
    cp      TEMP2,    TEMP0             ; Cycles: 1
    cpc     TEMP3,    TEMP1             ; Cycles: 1
    brge    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

br_op:                              ; TOTAL: 8
    ld      r0,     PC+             ; Cycles 2
br_phase_2:
    ldi     YL,     0x0             ; Cycles: 1
    sbrc    r0,     7               ; Cycles: 1 | 2
    ser     YL                      ; Cycles: 1
    add     PC_L,   r0              ; Cycles: 1
    adc     PC_H,   YL              ; Cycles: 1
    rjmp    op_head                 ; Cycles: 2

br_g_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      TEMP0,    PC+             ; Cycles: 2
    lsl     TEMP0                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP0             ; Cycles: 1
    ld      TEMP0,    Y+              ; Cycles: 2
    ld      TEMP1,    Y               ; Cycles: 2
    ; Get second register to compare
    ld      TEMP2,    PC+             ; Cycles: 2
    lsl     TEMP2                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP2             ; Cycles: 1
    ld      TEMP2,    Y+              ; Cycles: 2
    ld      TEMP3,    Y               ; Cycles: 2
    cp      TEMP2,    TEMP0             ; Cycles: 1
    cpc     TEMP3,    TEMP1             ; Cycles: 1
    brlt    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

br_ge_op:
    ; Get the offset as the first argument of the operation
    ld      r0,     PC+             ; Cycles: 2
    ; Get first arguments of comparison 
    ld      TEMP0,    PC+             ; Cycles: 2
    lsl     TEMP0                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP0             ; Cycles: 1
    ld      TEMP0,    Y+              ; Cycles: 2
    ld      TEMP1,    Y               ; Cycles: 2
    ; Get second register to compare
    ld      TEMP2,    PC+             ; Cycles: 2
    lsl     TEMP2                     ; Cycles: 1
    movw    YL,     BP_L            ; Cycles: 1
    add     YL,     TEMP2             ; Cycles: 1
    ld      TEMP2,    Y+              ; Cycles: 2
    ld      TEMP3,    Y               ; Cycles: 2
    cp      TEMP0,    TEMP2             ; Cycles: 1
    cpc     TEMP1,    TEMP3             ; Cycles: 1
    brge    br_phase_2              ; Cycles: 1 | 2
    rjmp    op_head                 ; Cycles: 2

call_op:                            ; TOTAL: 23
    ; First recovering the arguments and increasing the PC is needed
    ; Arg1 is the offset of the new base pointer
    ld      r0,         PC+         ; Cycles: 2
    ; This line can be removed if the compiler already has knowledge of the architecture size
    lsl     r0                      ; Cycles: 1
    ; Arg2 is the final destination address
    ld      TEMP0,        PC+       ; Cycles: 2
    ld      TEMP1,        PC+       ; Cycles: 2
    ; Store the context of the current function execution
    movw    YL,         CALL_L      ; Cycles: 1
    st      Y+,         PC_L        ; Cycles: 2
    st      Y+,         PC_H        ; Cycles: 2
    st      Y+,         BP_L        ; Cycles: 2
    st      Y+,         BP_H        ; Cycles: 2
    movw    CALL_L,     Y           ; Cycles: 1
    ; Update base pointer and PC
    add     BP_L,       r0          ; Cycles: 1
    movw    PC_L,       INIT_PL     ; Cycles: 1
    add     PC_L,       TEMP0       ; Cycles: 1
    ; May be optimizable depending on the max size of the code
    adc     PC_H,       TEMP1       ; Cycles: 1
    rjmp    op_head                 ; Cycles: 2

return_op:                          ; TOTAL: 25
    ; Get the register to copy
    ld      r0,         PC+         ; Cycles: 2
    lsl     r0                      ; Cycles: 1
    movw    YL,         BP_L        ; Cycles: 1
    add     YL,         r0          ; Cycles: 1
    ld      TEMP0,        Y+        ; Cycles: 2
    ld      TEMP1,        Y         ; Cycles: 2
    movw    Y,          BP_L        ; Cycles: 1
    st      Y+,         TEMP0       ; Cycles: 2
    st      Y,          TEMP1       ; Cycles: 2
    ; Recover old base pointer and old PC
    movw    YL,         CALL_L      ; Cycles: 1
    ld      BP_H,       -Y          ; Cycles: 2
    ld      BP_L,       -Y          ; Cycles: 2
    ld      PC_H,       -Y          ; Cycles: 2
    ld      PC_L,       -Y          ; Cycles: 2
    movw    CALL_L,     Y           ; Cycles: 1
    rjmp    op_head                 ; Cycles: 2


PREP_CALL:
    ; Unfortunatly I have to sacrifice some registers to store the return address (they are not used either way)
    pop     r2
    pop     r3
    pop     r4
    push    r31
    push    r30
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
    pop     r30
    pop     r31
    push    r4
    push    r3
    push    r2
    ret
