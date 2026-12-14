; Uninitialized 4-byte stack scratch buffer written before read
.section .text
.global scratch_sum
scratch_sum:
    sub.w #4, sp               ; uninitialized 4-byte buffer
    mov.b #1, 0(sp)
    mov.b #2, 1(sp)
    mov.b #3, 2(sp)
    mov.b #4, 3(sp)
    clr.w r12
    mov.b 0(sp), r13
    add.w r13, r12
    mov.b 1(sp), r13
    add.w r13, r12
    mov.b 2(sp), r13
    add.w r13, r12
    mov.b 3(sp), r13
    add.w r13, r12             ; sum = 10
    add.w #4, sp
    ret
