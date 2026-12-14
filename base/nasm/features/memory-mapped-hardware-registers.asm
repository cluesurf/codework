UART_CONTROL equ 0x40001000

section .text
global configure_uart
configure_uart:
    mov rdx, UART_CONTROL
    mov eax, (12 << 1) | 1
    mov dword [rdx], eax
    mov eax, dword [rdx]
    ret
