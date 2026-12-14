format ELF64
public configure_uart

UART_CONTROL_ADDR = 0x40001000
UART_ENABLE_BIT   = 1 shl 0
UART_BAUD_SHIFT   = 1

section '.text' executable
configure_uart:
    mov rdx, UART_CONTROL_ADDR
    mov eax, (12 shl UART_BAUD_SHIFT) or UART_ENABLE_BIT
    mov dword [rdx], eax            ; write 0x19 to volatile MMIO control word
    mov eax, dword [rdx]            ; volatile read-back -> 0x19
    ret
