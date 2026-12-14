BITS 64
section .text
global add_registers
add_registers:
    mov rax, rdi
    add rax, rsi
    ret
