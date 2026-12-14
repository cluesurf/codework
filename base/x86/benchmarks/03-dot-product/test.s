.section .rodata
.align 4
vector_a:
    .long 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    .long 10, 20, 30, 40, 50, 60, 70, 80

.section .bss
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    pushl $8
    pushl $vector_b
    pushl $vector_a
    call dot_product
    addl $12, %esp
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
    cmpl $2040, %esi
    je .Lexit
    movl $1, %ebx
.Lexit:
    movl $1, %eax
    int $0x80
.size _start, .-_start
