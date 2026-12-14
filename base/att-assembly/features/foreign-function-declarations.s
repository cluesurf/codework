.section .text
.extern abs
.globl call_libc_abs
call_libc_abs:
    pushq %rbx
    movl $-42, %edi
    call abs@PLT                # returns 42
    movl %eax, %ebx
    movl $17, %edi
    call abs@PLT                # returns 17
    movl %eax, %edx
    movl %ebx, %eax
    popq %rbx
    ret
