format ELF64
extrn abs
public call_libc_abs

section '.text' executable
call_libc_abs:
    push rbx
    mov edi, -42
    call abs
    mov ebx, eax                    ; 42
    mov edi, 17
    call abs
    mov edx, eax                    ; 17
    mov eax, ebx                    ; 42
    pop rbx
    ret
