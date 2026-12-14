extern abs

section .text
    global call_libc_abs

; Calls libc abs(-42) -> 42 and abs(17) -> 17
call_libc_abs:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    mov edi, -42
    call abs wrt ..plt
    mov [rbx], eax
    mov edi, 17
    call abs wrt ..plt
    mov [r12], eax
    pop r12
    pop rbx
    ret
