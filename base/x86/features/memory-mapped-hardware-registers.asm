UART_CONTROL equ 0x40001000

section .text
configure_uart:
    mov edi, UART_CONTROL
    mov eax, 12             ; baudDivider = 12 (bits 1..7)
    shl eax, 1
    or  eax, 1              ; enable = 1 (bit 0) -> 0x19
    mov dword [edi], eax
    mov eax, dword [edi]    ; read back 0x19
    ret
