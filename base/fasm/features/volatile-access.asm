format ELF64
public pulse_status_register

section '.text' executable
; rdi = volatile uint32_t *status_register
pulse_status_register:
    mov dword [rdi], 0x1            ; first volatile store preserved verbatim
    mov dword [rdi], 0x2            ; second volatile store never coalesced
    mov eax, dword [rdi]            ; first volatile read
    mov edx, dword [rdi]            ; second volatile read never eliminated
    ret
