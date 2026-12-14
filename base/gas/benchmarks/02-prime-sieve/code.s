.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    cmpq $2, %rsi
    jb .Lreturn_zero

    movb $0, (%rdi)
    movb $0, 1(%rdi)
    movq $2, %rcx
.Lfill_loop:
    movb $1, (%rdi,%rcx,1)
    incq %rcx
    cmpq %rsi, %rcx
    jbe .Lfill_loop

    movq $2, %rcx
.Louter_loop:
    movq %rcx, %r8
    imulq %rcx, %r8
    cmpq %rsi, %r8
    ja .Lcount_init
    cmpb $0, (%rdi,%rcx,1)
    je .Lnext_prime
.Lmark_loop:
    movb $0, (%rdi,%r8,1)
    addq %rcx, %r8
    cmpq %rsi, %r8
    jbe .Lmark_loop
.Lnext_prime:
    incq %rcx
    jmp .Louter_loop

.Lcount_init:
    xorl %eax, %eax
    movq $2, %rcx
.Lcount_loop:
    movzbl (%rdi,%rcx,1), %r8d
    addq %r8, %rax
    incq %rcx
    cmpq %rsi, %rcx
    jbe .Lcount_loop
    ret

.Lreturn_zero:
    xorl %eax, %eax
    ret
.size prime_sieve, .-prime_sieve

.section .note.GNU-stack,"",@progbits
