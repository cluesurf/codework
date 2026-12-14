.att_syntax

.section .bss
.balign 8
sieve_flags:
    .skip 1001
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    leaq sieve_flags(%rip), %rdi
    movl $1000, %esi
    callq prime_sieve
    movq %rax, %r12

    leaq output_buffer+31(%rip), %r8
    movb $10, (%r8)
    movl $1, %r9d
    movl $10, %r10d
.Lformat_loop:
    xorl %edx, %edx
    divq %r10
    decq %r8
    addb $48, %dl
    movb %dl, (%r8)
    incq %r9
    testq %rax, %rax
    jnz .Lformat_loop

    movl $1, %eax
    movl $1, %edi
    movq %r8, %rsi
    movq %r9, %rdx
    syscall

    xorl %edi, %edi
    cmpq $168, %r12
    je .Lexit
    movl $1, %edi
.Lexit:
    movl $60, %eax
    syscall
.size _start, .-_start
