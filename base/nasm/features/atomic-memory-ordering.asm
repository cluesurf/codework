section .bss
payload: resd 1
ready:   resd 1

section .text
global publish_payload
publish_payload:
    mov dword [rel payload], 42
    mov eax, 1
    xchg [rel ready], eax
    ret

global consume_payload
consume_payload:
.spin:
    mov eax, [rel ready]
    test eax, eax
    jz .spin
    mov eax, [rel payload]
    ret
