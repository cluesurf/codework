.section .rodata
s_pos:  .asciz "pos"
s_zero: .asciz "zero"
s_neg:  .asciz "neg"

.text
.globl record_sign
record_sign:
    cmp $0, %rdi
    jg .Lpos
    je .Lzero
    lea s_neg(%rip), %rax
    jmp .Lstore
.Lpos:
    lea s_pos(%rip), %rax
    jmp .Lstore
.Lzero:
    lea s_zero(%rip), %rax
.Lstore:
    mov %rax, (%rsi)
    ret
