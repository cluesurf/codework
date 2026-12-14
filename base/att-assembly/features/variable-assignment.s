.section .data
score:
    .quad 10

.section .text
.globl update_score
update_score:
    addq $15, score(%rip)       # score = score + 15 (25)
    movq $40, score(%rip)       # score = 40
    movq score(%rip), %rax
    ret
