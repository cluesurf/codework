UART_CONTROL_ADDR equ 0x40001000

configure_uart:
    mov rdi, UART_CONTROL_ADDR
    mov eax, 12
    shl eax, 1                      ; baudDivider in bits 1..7
    or  eax, 1                      ; enable in bit 0 => 0x19
    mov dword ptr [rdi], eax        ; MMIO write to 0x40001000
    mov eax, dword ptr [rdi]        ; read back raw 32-bit word
    ret
