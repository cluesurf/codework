.data
score:
    .quad 10

.text
.globl update_score
update_score:
    movq $10, score(%rip)
    addq $15, score(%rip)
    movq $40, score(%rip)
    movq score(%rip), %rax
    ret
