.macro sys_write fd, buf, len
    movq \buf, %rsi
    movq \len, %rdx
    movq \fd, %rdi
    movq $1, %rax
    syscall
.endm

.macro sys_exit code
    movq $60, %rax
    movq \code, %rdi
    syscall
.endm

.section .rodata
.balign 8
vector_a:
    .quad 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    .quad 10, 20, 30, 40, 50, 60, 70, 80

.section .bss
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    leaq vector_a(%rip), %rdi
    leaq vector_b(%rip), %rsi
    movl $8, %edx
    call dot_product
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

    sys_write $1, %r8, %r9

    xorl %ebx, %ebx
    cmpq $2040, %r12
    je .Lexit
    movl $1, %ebx
.Lexit:
    sys_exit %rbx
.size _start, .-_start

.section .note.GNU-stack,"",@progbits
