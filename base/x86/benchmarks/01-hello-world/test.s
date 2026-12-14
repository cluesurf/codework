.section .text
.globl _start
.type _start, @function
_start:
    subl $4, %esp
    movl %esp, %eax
    pushl %eax
    call hello_message
    addl $4, %esp
    movl %eax, %edx
    movl (%esp), %ecx
    addl $4, %esp

    movl $4, %eax
    movl $1, %ebx
    int $0x80

    movl $1, %eax
    xorl %ebx, %ebx
    int $0x80
.size _start, .-_start
