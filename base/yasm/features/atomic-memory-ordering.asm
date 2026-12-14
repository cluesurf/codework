BITS 64
section .bss
payload: resd 1
ready:   resd 1

section .text
global producer_publish
producer_publish:
    mov dword [rel payload], 42
    mov eax, 1
    xchg dword [rel ready], eax
    ret

global consumer_read
consumer_read:
.spin:
    mov eax, dword [rel ready]
    test eax, eax
    jnz .done
    pause
    jmp .spin
.done:
    mov eax, dword [rel payload]
    ret
