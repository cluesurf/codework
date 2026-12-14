.text
.globl sum_non_zero
sum_non_zero:
    xor %eax, %eax
    xor %ecx, %ecx
.Lloop:
    cmp %rsi, %rcx
    jge .Ldone
    prefetcht0 64(%rdi,%rcx,8)
    mov (%rdi,%rcx,8), %rdx
    test %rdx, %rdx
    jz .Lskip
    add %rdx, %rax
.Lskip:
    inc %rcx
    jmp .Lloop
.Ldone:
    ret
