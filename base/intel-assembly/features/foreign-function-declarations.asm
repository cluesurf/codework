; Foreign function declaration for libc abs(int)
extern abs

section .text
call_libc_abs:
    push rbx
    mov edi, -42
    call abs                        ; returns 42 in eax
    mov ebx, eax
    mov edi, 17
    call abs                        ; returns 17 in eax
    mov edx, eax
    mov eax, ebx                    ; eax = 42, edx = 17
    pop rbx
    ret
