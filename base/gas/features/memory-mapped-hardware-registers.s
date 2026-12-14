.equ UART_CONTROL_ADDR, 0x40001000
.equ UART_ENABLE, 1
.equ UART_BAUD_SHIFT, 1

.text
.globl configure_uart
configure_uart:
    mov $UART_CONTROL_ADDR, %rdi
    mov $(12 << UART_BAUD_SHIFT | UART_ENABLE), %eax
    movl %eax, (%rdi)
    movl (%rdi), %eax
    ret
