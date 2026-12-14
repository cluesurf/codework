section .bss
    align 8
    payload resq 1
    ready   resd 1

section .text
    global publish, consume

publish:
    mov qword [rel payload], 42 ; store payload before release
    mov dword [rel ready], 1    ; x86-64 TSO release store
    ret

consume:
.spin:
    mov eax, [rel ready]        ; x86-64 TSO acquire load
    test eax, eax
    jnz .loaded
    pause
    jmp .spin
.loaded:
    mov rax, [rel payload]      ; observes 42
    ret
