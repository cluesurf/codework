section .data
    payload dd 0
    ready   dd 0

section .text
producer:
    mov dword [payload], 42
    mov eax, 1
    xchg dword [ready], eax ; locked release store
    ret

consumer:
.spin:
    mov eax, [ready]        ; x86 TSO acquire load
    test eax, eax
    jnz .loaded
    pause
    jmp .spin
.loaded:
    mov eax, [payload]      ; guaranteed 42
    ret
