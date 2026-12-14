.section .data
score:
    .long 10

.section .text
.globl update_score
update_score:
    lis 4, score@ha
    addi 4, 4, score@l
    lwz 3, 0(4)
    addi 3, 3, 15
    stw 3, 0(4)
    li 3, 40
    stw 3, 0(4)
    lwz 3, 0(4)
    blr
