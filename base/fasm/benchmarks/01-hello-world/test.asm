format ELF64 executable 3
entry _start

segment readable executable
include 'code.asm'

_start:
    call hello_message
    mov rsi, rax
    mov edi, 1
    mov eax, 1
    syscall

    mov eax, 60
    xor edi, edi
    syscall
