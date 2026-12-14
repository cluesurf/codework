extern abs

section .text
global call_libc_abs
call_libc_abs:
    push rbx
    mov edi, -42
    call abs
    mov ebx, eax
    mov edi, 17
    call abs
    mov edx, eax
    mov eax, ebx
    pop rbx
    ret
