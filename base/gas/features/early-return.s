.text
.globl first_even
first_even:
    xor %rcx, %rcx
.Lloop:
    cmp %rsi, %rcx
    jge .Lnot_found
    mov (%rdi,%rcx,8), %rax
    test $1, %rax
    jz .Lfound
    inc %rcx
    jmp .Lloop
.Lfound:
    ret
.Lnot_found:
    mov $-1, %rax
    ret
