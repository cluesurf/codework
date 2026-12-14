.section .rodata
s_pos:  .asciz "pos"
s_zero: .asciz "zero"
s_neg:  .asciz "neg"

.section .text
# record_sign(r3 = n, r4 = log_slot)
.globl record_sign
record_sign:
    cmpwi 3, 0
    bgt 1f
    beq 2f
    lis 5, s_neg@ha
    addi 5, 5, s_neg@l
    b 3f
1:
    lis 5, s_pos@ha
    addi 5, 5, s_pos@l
    b 3f
2:
    lis 5, s_zero@ha
    addi 5, 5, s_zero@l
3:
    std 5, 0(4)
    blr
