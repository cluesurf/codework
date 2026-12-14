BITS 64
DEFAULT REL

EXTERN hello_message

SECTION .text
GLOBAL _start
_start:
    call hello_message
    mov rsi, rax
    mov edi, 1
    mov eax, 1
    syscall

    mov eax, 60
    xor edi, edi
    syscall
