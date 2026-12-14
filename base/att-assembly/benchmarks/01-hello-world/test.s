.att_syntax

.section .text
.globl _start
.type _start, @function
_start:
    callq hello_message
    movq %rax, %rsi
    movl $1, %edi
    movl $1, %eax
    syscall

    movl $60, %eax
    xorl %edi, %edi
    syscall
.size _start, .-_start
