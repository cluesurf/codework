section .text
    global pulse_status_register

; rdi = volatile uint32_t *statusRegister
; Every store and load is emitted verbatim without coalescing
pulse_status_register:
    mov dword [rdi], 0x1
    mov dword [rdi], 0x2
    mov eax, [rdi]
    mov edx, [rdi]
    ret
