.intel_syntax noprefix

.section .text
.globl _start
.type _start, @function
_start:
    call hello_message
    mov rsi, rax
    mov edi, 1
    mov eax, 1
    syscall

    mov eax, 60
    xor edi, edi
    syscall
.size _start, .-_start
