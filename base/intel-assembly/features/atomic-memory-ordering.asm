section .data
    align 8
    payload dq 0
    ready   dd 0

section .text
producer:
    mov qword ptr [rel payload], 42 ; write payload before flag
    mov dword ptr [rel ready], 1    ; x86-64 store has release semantics
    ret

consumer:
.spin:
    mov eax, dword ptr [rel ready]  ; x86-64 load has acquire semantics
    test eax, eax
    jnz .loaded
    pause
    jmp .spin
.loaded:
    mov rax, qword ptr [rel payload] ; guaranteed to observe 42
    ret
