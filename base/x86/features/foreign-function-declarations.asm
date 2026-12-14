extern abs

section .text
call_libc_abs:
    push -42
    call abs                ; eax = 42
    add esp, 4
    mov ebx, eax
    push 17
    call abs                ; eax = 17
    add esp, 4
    ret
