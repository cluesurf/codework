UART_CONTROL_ADDR equ 0x40001000

section .text
    global configure_uart

; Sets enable=1 (bit 0) and baudDivider=12 (bits 1..7) -> 0x19
configure_uart:
    mov rdi, UART_CONTROL_ADDR
    mov eax, 12
    shl eax, 1                  ; baudDivider in bits 1..7
    or  eax, 1                  ; enable in bit 0 -> 0x19
    mov dword [rdi], eax        ; volatile 32-bit MMIO write
    mov eax, dword [rdi]        ; read back raw 32-bit register
    ret
