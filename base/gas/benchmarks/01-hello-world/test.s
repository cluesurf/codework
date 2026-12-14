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

.section .text
.globl _start
.type _start, @function
_start:
    call hello_message
    sys_write $1, %rax, %rdx
    sys_exit $0
.size _start, .-_start

.section .note.GNU-stack,"",@progbits
