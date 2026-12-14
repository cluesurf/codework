.section .rodata
.balign 2
vector_a:
    .word 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    .word 10, 20, 30, 40, 50, 60, 70, 80

.section .text
.globl main
.type main, @function
main:
    mov.w #vector_a, r12
    mov.w #vector_b, r13
    mov.w #8, r14
    call #dot_product

    cmp.w #2040, r12
    jne .Lfail
    clr.w r12
    ret

.Lfail:
    mov.w #1, r12
    ret
.size main, .-main
