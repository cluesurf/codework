@ r0 = signed integer n; r1 = output char** log slot
.syntax unified
.global record_sign
record_sign:
    cmp r0, #0
    bgt .is_pos
    beq .is_zero
    ldr r2, =lbl_neg
    b .store
.is_pos:
    ldr r2, =lbl_pos
    b .store
.is_zero:
    ldr r2, =lbl_zero
.store:
    str r2, [r1]
    bx lr
.section .rodata
lbl_pos:  .asciz "pos"
lbl_zero: .asciz "zero"
lbl_neg:  .asciz "neg"
