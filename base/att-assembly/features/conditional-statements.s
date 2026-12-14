.section .rodata
str_pos:  .asciz "pos"
str_zero: .asciz "zero"
str_neg:  .asciz "neg"

.section .text
.globl record_sign
record_sign:
    cmpq $0, %rdi
    jg .Lpos
    je .Lzero
    leaq str_neg(%rip), %rax
    jmp .Lstore
.Lpos:
    leaq str_pos(%rip), %rax
    jmp .Lstore
.Lzero:
    leaq str_zero(%rip), %rax
.Lstore:
    movq %rax, (%rsi)
    ret
