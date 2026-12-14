.section .bss
.align 4
sieve_flags:
    .skip 1001
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    pushl $1000
    pushl $sieve_flags
    call prime_sieve
    addl $8, %esp
    movl %eax, %esi

    leal output_buffer+31, %edi
    movb $10, (%edi)
    movl $1, %ecx
    movl $10, %ebx
.Lformat_loop:
    xorl %edx, %edx
    divl %ebx
    decl %edi
    addb $48, %dl
    movb %dl, (%edi)
    incl %ecx
    testl %eax, %eax
    jnz .Lformat_loop

    movl $4, %eax
    movl $1, %ebx
    movl %ecx, %edx
    movl %edi, %ecx
    int $0x80

    xorl %ebx, %ebx
    cmpl $168, %esi
    je .Lexit
    movl $1, %ebx
.Lexit:
    movl $1, %eax
    int $0x80
.size _start, .-_start
