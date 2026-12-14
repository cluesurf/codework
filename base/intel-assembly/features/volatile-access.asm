; rdi = volatile uint32_t *statusRegister
; Assembly emits every memory store and load verbatim without coalescing
touch_status_register:
    mov dword ptr [rdi], 0x1        ; first volatile store
    mov dword ptr [rdi], 0x2        ; second volatile store
    mov eax, dword ptr [rdi]        ; first volatile read
    mov edx, dword ptr [rdi]        ; second volatile read
    ret
