; AVR ASSEMBLY
; RUNTIME STACK PROGRAM
; REGISTER DESCRIPTION:
; R19-R22 -> TEMP REGISTERS FOR THE OPERATIONS
; Z -> GENERAL PURPOSE REGISTER PAIR
; Y -> PC
; X -> STACK
; R14-R17 -> HOLD CONST ADDRESSES
; R24-R25 -> CALL STACK
; R2-R4 -> TEMP REGISTERS FOR DEBUG PURPOSES

#define ASSEMBLER
#include <mem_prog.h>
#include <utils.h>

#define __tmp_reg__ r0
#define __zero_reg__ r1

#define PC_PTR Y
#define PC_L r28
#define PC_H r29

#define STACK_PTR X
#define STACK_L r26
#define STACK_H r27

#define CALL_L r24
#define CALL_H r25

#define INI_PL r14
#define INI_PH r15

#define NAME_L r16
#define NAME_H r17

#define OP_ADL r12
#define OP_ADH r13

    .section .text
    .global exec
exec:
    init:
        ; Save all the callee save registers
        push r0
        push PC_L
        push PC_H
        push r12
        push r13
        push r14
        push r15
        push r16
        push r17
;       push r2
;       push r3
;       push r4


        ldi PC_L, lo8(prog)
        ldi PC_H, hi8(prog)
        ldi STACK_L, lo8(stack)
        ldi STACK_H, hi8(stack)
        ldi CALL_L, lo8(frames)
        ldi CALL_H, hi8(frames)
        movw INI_PL, PC_L
        ldi NAME_L, lo8(pm(op_table))
        ldi NAME_H, hi8(pm(op_table))
        movw OP_ADL, NAME_L
        ldi NAME_L, lo8(names)
        ldi NAME_H, hi8(names)

    op_head:
        ; Read the instruction (store it in the temporary register) and increments PC
        movw ZL, OP_ADL
        ld ZL, PC_PTR+
        ijmp

    end:
;       call PREP_CALL
;       ldi r25, 0x0
;       ldi r24, 0xA
;       call print_names
;       call RECUP_CALL
;       pop r4
;       pop r3
;       pop r2
        pop r17
        pop r16
        pop r15
        pop r14
        pop r13
        pop r12
        pop CALL_H
        pop CALL_L
        pop r0
        ret

.align 9
op_table:
    rjmp ld_const
    rjmp add_2
    rjmp st_local
    rjmp ld_local
    rjmp cmp_op
    rjmp jump_if_true
    rjmp jump_if_false
    rjmp jump
    rjmp and_2
    rjmp ld_wconst
    rjmp return
    rjmp call

ld_const:
    ld r0, PC_PTR+
    st STACK_PTR+, __zero_reg__
    st STACK_PTR+, r0
    rjmp op_head

add_2:
    ld r19, -STACK_PTR
    ld r20, -STACK_PTR
    ld r21, -STACK_PTR
    ld r22, -STACK_PTR
    add r19, r21
    adc r20, r22
    st STACK_PTR+, r20
    st STACK_PTR+, r19
    rjmp op_head

st_local:
    ld r0, PC_PTR+
    lsl r0
    movw ZL, NAME_L
    add ZL, r0
    ld r0, -STACK_PTR
    st Z+, r0
    ld r0, -STACK_PTR
    st Z, r0
    rjmp op_head

ld_local:
    ld r0, PC_PTR+
    lsl r0
    movw ZL, NAME_L
    add ZL, r0
    ldd r0, Z+1
    st STACK_PTR+, r0
    ld r0, Z
    st STACK_PTR+, r0
    rjmp op_head

cmp_op:
    eor r0, r0
    ld r19, PC_PTR+
    cpi r19, 0x1
    ld r19, -STACK_PTR
    ld r20, -STACK_PTR
    ld r21, -STACK_PTR
    ld r22, -STACK_PTR
    breq case_greater
    case_lesser:
        cp r21, r19
        cpc r22, r20
        rjmp cmp_end
    case_greater:
        cp r19, r21
        cpc r20, r22
    cmp_end:
        adc r0, __zero_reg__
        st STACK_PTR+, __zero_reg__
        st STACK_PTR+, r0
        rjmp op_head

jump_if_true:
    ld r19, -STACK_PTR
	ld r20, -STACK_PTR
    cp r19, __zero_reg__
	cpc r20, __zero_reg__
    brne jump
	adiw PC_L, 0x1
    rjmp op_head

jump_if_false:
    ld r19, -STACK_PTR
	ld r20, -STACK_PTR
    cp r19, __zero_reg__
	cpc r20, __zero_reg__
    breq jump
	adiw PC_L, 0x1
    rjmp op_head

jump:
    ld r0, PC_PTR+
    ldi PC_L, lo8(prog)
    ldi PC_H, hi8(prog)
    add PC_L, r0
    adc PC_H, __zero_reg__
    rjmp op_head

and_2:
    ld r19, -STACK_PTR
    ld r20, -STACK_PTR
    ld r21, -STACK_PTR
    ld r22, -STACK_PTR
    and r19, r21
    and r20, r22
    st STACK_PTR+, r20
    st STACK_PTR+, r19
    rjmp op_head

ld_wconst:
    ld r0, PC_PTR+
    st STACK_PTR+, r0
    ld r0, PC_PTR+
    st STACK_PTR+, r0
    rjmp op_head

return:
; Only compare the 8 LSB cause program has 256 instructions max
    cpi CALL_L, lo8(frames)
    brne return_body
    rjmp end
    return_body:
    	movw ZL, CALL_L
        ld r0, -Z
        ldi PC_L, lo8(prog)
        ldi PC_H, hi8(prog)
        add PC_L, r0
        adc PC_H, __zero_reg__
		movw CALL_L, ZL
        rjmp op_head

call:
	ld r19, -STACK_PTR
	ld r20, -STACK_PTR
    ; Only an 8 bit subtraction since I only support programs with 256 instructions max
    subi PC_L, lo8(prog)
    movw ZL, CALL_L
    st Z+, PC_L
    movw CALL_L, ZL
    movw PC_L, INI_PL
    add PC_L, r19
    adc PC_H, __zero_reg__
    rjmp op_head


PREP_CALL:
; Unfortunatly I have to sacrifice some registers to store the return address (they are not used either way)
    pop r2
    pop r3
    pop r4
    push r25
    push r24
    push PC_H
    push PC_L
    push STACK_H
    push STACK_L
    push r4
    push r3
    push r2
    ret

RECUP_CALL:
    pop r2
    pop r3
    pop r4
    pop STACK_L
    pop STACK_H
    pop PC_L
    pop PC_H
    pop r24
    pop r25
    push r4
    push r3
    push r2
    ret
