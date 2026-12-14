; Mutable 16-bit variable score updated in place
.section .data
score:
    .word 10

.section .text
.global update_score
update_score:
    add.w #15, &score          ; score = 10 + 15 = 25
    mov.w #40, &score          ; score = 40
    mov.w &score, r12          ; return 40
    ret
