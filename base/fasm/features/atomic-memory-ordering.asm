format ELF64
public publish_payload
public consume_payload

section '.data' writeable align 4
payload dd 0
ready   dd 0

section '.text' executable
publish_payload:
    mov dword [payload], 42
    mov eax, 1
    xchg dword [ready], eax         ; atomic release store of ready = true
    ret

consume_payload:
.spin:
    mov eax, dword [ready]          ; x86-64 TSO acquire load
    test eax, eax
    jnz .loaded
    pause
    jmp .spin
.loaded:
    mov eax, dword [payload]        ; guaranteed to observe 42
    ret
