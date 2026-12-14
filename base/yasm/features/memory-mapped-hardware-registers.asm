BITS 64
UART_CONTROL equ 0x40001000

section .text
global configure_uart
configure_uart:
    mov eax, 12
    shl eax, 1
    or  eax, 1
    mov rdx, UART_CONTROL
    mov dword [rdx], eax
    mov eax, dword [rdx]
    ret
